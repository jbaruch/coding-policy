"""Tests for skills/jev/jev-client.py.

Jev is never called: every test replaces the HTTP layer through the
`transport` argument (or the urllib opener) and replays a recorded-shape answer.
"""

from __future__ import annotations

import importlib.util
import io
import json
import os
import subprocess
import sys
import unittest
import urllib.error
from email.message import Message
from pathlib import Path
from unittest import mock

SCRIPT = Path(__file__).resolve().parents[3] / "skills" / "jev" / "jev-client.py"
MODEL = "jev-1.14.0"
ROUTE = {"small": "Short, single-file edits.", "large": "Multi-file refactors.", "unsure": "Not enough evidence."}


def load():
    spec = importlib.util.spec_from_file_location("jev_client_under_test", SCRIPT)
    if spec is None or spec.loader is None:
        raise ImportError(f"cannot load {SCRIPT}")
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    return module


jev = load()

PROXY_VARS = ("HTTPS_PROXY", "https_proxy", "HTTP_PROXY", "http_proxy", "ALL_PROXY", "all_proxy", "NO_PROXY", "no_proxy")


def offline_env():
    """An environment whose every proxy variable points at a refusing local port, so a CLI test can never reach TypeSafe."""
    env = {k: v for k, v in os.environ.items() if k not in PROXY_VARS and k not in ("TYPESAFE_API_KEY", "JEV_ENDPOINT")}
    for name in ("HTTPS_PROXY", "https_proxy", "HTTP_PROXY", "http_proxy", "ALL_PROXY", "all_proxy"):
        env[name] = "http://127.0.0.1:9"
    return env


class Transport:
    """Replays `(status, body)` replies in order and records each request."""

    def __init__(self, *replies):
        self.replies = list(replies)
        self.requests = []

    def __call__(self, url, body, headers, timeout):
        self.requests.append((url, json.loads(body), dict(headers), timeout))
        reply = self.replies.pop(0)
        if isinstance(reply, Exception):
            raise reply
        return reply


def reply(answers, model=MODEL) -> bytes:
    return json.dumps({"model": model, "answers": answers}).encode()


def choice_answer(picked="large", confidence=0.8, probabilities=None):
    return {
        "type": "choice",
        "choice": picked,
        "confidence": confidence,
        "probabilities": probabilities if probabilities is not None else {"small": 0.1, "large": 0.8, "unsure": 0.1},
    }


class Base(unittest.TestCase):
    def setUp(self):
        patcher = mock.patch.dict(os.environ, {}, clear=False)
        patcher.start()
        self.addCleanup(patcher.stop)
        os.environ.pop(jev.KEY_ENV, None)
        os.environ.pop(jev.ENDPOINT_ENV, None)


class AnswersTest(Base):
    def test_mixed_request_returns_each_validated_answer(self):
        t = Transport((200, reply({"urgent": {"type": "noul", "noul": 0.25}, "route": choice_answer()})))
        out = jev.ask(
            {"x": 1},
            {"urgent": {"type": "noul", "instructions": "Urgent?"},
             "route": {"type": "choice", "instructions": "Which size?", "criteria": ROUTE}},
            model=MODEL,
            transport=t,
        )
        self.assertEqual(out["urgent"], 0.25)
        self.assertEqual(out["route"]["choice"], "large")
        ((url, body, headers, timeout),) = t.requests
        self.assertEqual((url, timeout), (jev.ENDPOINT, jev.TIMEOUT_SECONDS))
        self.assertEqual(body["model"], MODEL)
        self.assertEqual(headers, {"Content-Type": "application/json"})

    def test_object_descriptions_are_sent_unchanged(self):
        routes = {"fast": {"model": "m1", "fit": "short edits"}, "deep": {"model": "m2", "fit": "design"}}
        t = Transport((200, reply({"r": {"type": "choice", "choice": "deep", "confidence": 0.7,
                                         "probabilities": {"fast": 0.3, "deep": 0.7}}})))
        self.assertEqual(jev.choice({}, "r", "Which route?", routes, model=MODEL, transport=t)["choice"], "deep")
        self.assertEqual(t.requests[0][1]["questions"]["r"]["criteria"], routes)

    def test_nouls_and_choice_shortcuts(self):
        t = Transport((200, reply({"a": {"type": "noul", "noul": 1}})), (200, reply({"r": choice_answer("small")})))
        self.assertEqual(jev.nouls({}, {"a": "A?"}, model=MODEL, transport=t), {"a": 1.0})
        self.assertEqual(jev.choice({}, "r", "Size?", ROUTE, model=MODEL, transport=t)["choice"], "small")

    def test_off_contract_answers_raise_unavailable(self):
        noul = {"a": {"type": "noul", "instructions": "A?"}}
        cases = {
            "wrong model": reply({"a": {"type": "noul", "noul": 0.5}}, model="other"),
            "missing answer": reply({}),
            "extra answer": reply({"a": {"type": "noul", "noul": 0.5}, "b": {"type": "noul", "noul": 0.5}}),
            "wrong type": reply({"a": {"type": "choice", "noul": 0.5}}),
            "out of range": reply({"a": {"type": "noul", "noul": 1.5}}),
            "boolean": reply({"a": {"type": "noul", "noul": True}}),
            "not JSON": b"<html>",
        }
        for name, body in cases.items():
            with self.subTest(name), self.assertRaises(jev.JevUnavailable) as caught:
                jev.ask({}, noul, model=MODEL, transport=Transport((200, body)))
            self.assertEqual(str(caught.exception), jev.OFF_CONTRACT)

    def test_off_contract_choices_raise_unavailable(self):
        q = {"r": {"type": "choice", "instructions": "Size?", "criteria": ROUTE}}
        cases = {
            "unknown pick": choice_answer("huge"),
            "missing probability": choice_answer(probabilities={"small": 0.5, "large": 0.5}),
            "extra probability": choice_answer(probabilities={"small": 0.1, "large": 0.8, "unsure": 0.1, "x": 0}),
            "bad confidence": choice_answer(confidence=2),
        }
        for name, answer in cases.items():
            with self.subTest(name), self.assertRaises(jev.JevUnavailable):
                jev.ask({}, q, model=MODEL, transport=Transport((200, reply({"r": answer}))))


class FailureTest(Base):
    def test_status_errors_are_never_retried_and_never_echo_the_body(self):
        for status in (400, 403, 413, 429, 503):
            t = Transport((status, b"PRIVATE_RESPONSE_BODY"))
            with self.subTest(status), self.assertRaises(jev.JevUnavailable) as caught:
                jev.nouls({}, {"a": "A?"}, model=MODEL, transport=t)
            self.assertEqual(caught.exception.http_status, status)
            self.assertNotIn("PRIVATE", str(caught.exception))
            self.assertEqual(len(t.requests), 1)

    def test_request_limit_names_only_the_known_code(self):
        t = Transport((400, b'{"detail":{"error_type":"max_tokens_exceeded","echo":"private state"}}'))
        with self.assertRaises(jev.JevUnavailable) as caught:
            jev.nouls({"text": "!" * 262_001}, {"a": "A?"}, model=MODEL, transport=t)
        self.assertEqual(len(t.requests), 1)
        self.assertEqual(t.requests[0][2][jev.LONG_CONTEXT_HEADER], "true")
        self.assertEqual(caught.exception.http_status, 400)
        self.assertFalse(caught.exception.outage)
        self.assertIn("max_tokens_exceeded", str(caught.exception))
        self.assertNotIn("private", str(caught.exception))

    def test_network_failure_and_oversized_answer(self):
        with self.assertRaises(jev.JevUnavailable) as caught:
            jev.nouls({}, {"a": "A?"}, model=MODEL, transport=Transport(OSError("boom")))
        self.assertIn("gateway", str(caught.exception))
        big = Transport((200, b" " * (jev.MAX_RESPONSE_BYTES + 1)))
        with self.assertRaises(jev.JevUnavailable):
            jev.nouls({}, {"a": "A?"}, model=MODEL, transport=big)

    def test_outage_flag_marks_only_no_answer_failures(self):
        cases = {
            "network": (Transport(OSError("down")), True),
            "timeout": (Transport(TimeoutError("slow")), True),
            "rate limit": (Transport((429, b"")), True),
            "server error": (Transport((503, b"")), True),
            "transport ValueError": (Transport(ValueError("bad url")), False),
            "malformed reply": (Transport(jev.http.client.BadStatusLine("x")), False),
            "non-HTTP status": (Transport((600, b"")), False),
            "bad request": (Transport((400, b"")), False),
            "refused": (Transport((401, b"")), False),
            "redirect": (Transport((302, b"")), False),
            "oversized": (Transport((200, b" " * (jev.MAX_RESPONSE_BYTES + 1))), False),
            "off contract": (Transport((200, reply({}))), False),
        }
        for name, (t, outage) in cases.items():
            with self.subTest(name), self.assertRaises(jev.JevUnavailable) as caught:
                jev.nouls({}, {"a": "A?"}, model=MODEL, transport=t)
            self.assertIs(caught.exception.outage, outage)

    def test_native_redirect_is_not_followed(self):
        class Opener:
            def open(self, request, *, timeout):
                raise urllib.error.HTTPError(request.full_url, 302, "Found", Message(), io.BytesIO(b"secret"))

        with mock.patch.object(jev.urllib.request, "build_opener", lambda *_: Opener()):
            with self.assertRaises(jev.JevUnavailable) as caught:
                jev.nouls({}, {"a": "A?"}, model=MODEL)
        self.assertEqual(caught.exception.http_status, 302)


class AuthTest(Base):
    def test_gateway_mode_sends_no_authorization(self):
        t = Transport((401, b""))
        with self.assertRaises(jev.JevUnavailable) as caught:
            jev.nouls({}, {"a": "A?"}, model=MODEL, transport=t)
        self.assertNotIn("Authorization", t.requests[0][2])
        self.assertIn("no key was injected", str(caught.exception))

    def test_endpoint_from_environment_else_public(self):
        t = Transport((200, reply({"a": {"type": "noul", "noul": 0.5}})), (200, reply({"a": {"type": "noul", "noul": 0.5}})))
        os.environ[jev.ENDPOINT_ENV] = "http://jev.local:8080/v1/systemone"
        jev.nouls({}, {"a": "A?"}, model=MODEL, transport=t)
        os.environ[jev.ENDPOINT_ENV] = ""
        jev.nouls({}, {"a": "A?"}, model=MODEL, transport=t)
        self.assertEqual([r[0] for r in t.requests], ["http://jev.local:8080/v1/systemone", jev.ENDPOINT])

    def test_key_goes_only_to_the_public_endpoint(self):
        os.environ[jev.KEY_ENV] = "sk-SECRET-123"
        os.environ[jev.ENDPOINT_ENV] = "http://jev.local:8080/v1/systemone"
        t = Transport((200, reply({"a": {"type": "noul", "noul": 0.5}})))
        jev.nouls({}, {"a": "A?"}, model=MODEL, transport=t)
        self.assertNotIn("Authorization", t.requests[0][2])

    def test_gateway_refusal_points_at_the_gateway(self):
        os.environ[jev.ENDPOINT_ENV] = "http://jev.local:8080/v1/systemone"
        with self.assertRaises(jev.JevUnavailable) as caught:
            jev.nouls({}, {"a": "A?"}, model=MODEL, transport=Transport((401, b"")))
        self.assertIn("the gateway at JEV_ENDPOINT refused it", str(caught.exception))
        self.assertNotIn(jev.KEY_ENV, str(caught.exception))

    def test_key_mode_sends_bearer_and_never_logs_the_key(self):
        os.environ[jev.KEY_ENV] = "sk-SECRET-123"
        t = Transport((401, b""), OSError("down"))
        with self.assertRaises(jev.JevUnavailable) as refused:
            jev.nouls({}, {"a": "A?"}, model=MODEL, transport=t)
        with self.assertRaises(jev.JevUnavailable) as down:
            jev.nouls({}, {"a": "A?"}, model=MODEL, transport=t)
        self.assertEqual(t.requests[0][2]["Authorization"], "Bearer sk-SECRET-123")
        for exc in (refused.exception, down.exception):
            self.assertNotIn("SECRET", str(exc))
        self.assertIn(jev.KEY_ENV, str(refused.exception))


class RequestShapeTest(Base):
    def test_malformed_calls_raise_before_sending(self):
        t = Transport()
        bad = {
            "invalid context mode": lambda: jev.nouls({}, {"a": "A?"}, model=MODEL, transport=t, long_context="false"),
            "no model": lambda: jev.nouls({}, {"a": "A?"}, model=" ", transport=t),
            "no questions": lambda: jev.ask({}, {}, model=MODEL, transport=t),
            "state not object": lambda: jev.nouls([], {"a": "A?"}, model=MODEL, transport=t),
            "empty criteria": lambda: jev.choice({}, "r", "Size?", {}, model=MODEL, transport=t),
            "blank instructions": lambda: jev.nouls({}, {"a": " "}, model=MODEL, transport=t),
            "images without choice": lambda: jev.nouls({}, {"a": "A?"}, model=MODEL, transport=t, images={"i": ("png", b"x")}),
            "bad image format": lambda: jev.choice({}, "r", "?", ROUTE, model=MODEL, transport=t, images={"i": ("gif", b"x")}),
            "image entry not a pair": lambda: jev.choice({}, "r", "?", ROUTE, model=MODEL, transport=t, images={"i": None}),
            "images not a mapping": lambda: jev.choice({}, "r", "?", ROUTE, model=MODEL, transport=t, images=[("png", b"x")]),
            "bytes in state": lambda: jev.nouls({"blob": b"x"}, {"a": "A?"}, model=MODEL, transport=t),
            "non-JSON object description": lambda: jev.choice({}, "r", "?", {"a": {"x": float("inf")}}, model=MODEL, transport=t),
            "list description": lambda: jev.choice({}, "r", "?", {"a": ["x"]}, model=MODEL, transport=t),
            "colliding nested keys": lambda: jev.choice({}, "r", "?", {"a": {"pool": {1: "cpu", "1": "gpu"}}}, model=MODEL, transport=t),
            "tuple in description": lambda: jev.choice({}, "r", "?", {"a": {"x": (1, 2)}}, model=MODEL, transport=t),
            "non-string key in state": lambda: jev.nouls({1: "x"}, {"a": "A?"}, model=MODEL, transport=t),
            "NaN in state": lambda: jev.nouls({"x": float("nan")}, {"a": "A?"}, model=MODEL, transport=t),
        }
        for name, call in bad.items():
            with self.subTest(name), self.assertRaises(ValueError):
                call()
        self.assertEqual(t.requests, [])

    def test_self_referential_state_is_refused_before_sending(self):
        state: dict = {}
        state["self"] = state
        t = Transport()
        with self.assertRaises(ValueError):
            jev.nouls(state, {"a": "A?"}, model=MODEL, transport=t)
        self.assertEqual(t.requests, [])

    def test_state_plus_one_question_utf8_boundary(self):
        questions = {"a": {"type": "noul", "instructions": "A?"}}
        overhead = len(json.dumps({"text": ""})) + len(json.dumps(questions))
        for size in (31_999, 32_000, 32_001):
            with self.subTest(size=size):
                state = {"text": "é" * 10_000 + "x" * (size - overhead - 20_000)}
                t = Transport((200, reply({"a": {"type": "noul", "noul": 0}})))
                jev.ask(state, questions, model=MODEL, transport=t)
                self.assertEqual(t.requests[0][2].get(jev.LONG_CONTEXT_HEADER), "true" if size > 32_000 else None)

    def test_request_boundary_with_individually_small_questions(self):
        questions = {qid: {"type": "noul", "instructions": "x" * 21_000} for qid in "abc"}
        initial = len(json.dumps({"state": {}, "model": MODEL, "questions": questions}))
        for size in (63_999, 64_000, 64_001):
            with self.subTest(size=size):
                questions["c"]["instructions"] = "x" * (21_000 + size - initial)
                t = Transport((200, reply({qid: {"type": "noul", "noul": 0} for qid in questions})))
                jev.ask({}, questions, model=MODEL, transport=t)
                self.assertEqual(t.requests[0][2].get(jev.LONG_CONTEXT_HEADER), "true" if size > 64_000 else None)

    def test_large_text_can_force_the_standard_window(self):
        for mode, expected in ((None, "true"), (False, None)):
            with self.subTest(mode=mode):
                t = Transport((200, reply({"a": {"type": "noul", "noul": 0}})))
                jev.nouls({"text": "x" * 65_000}, {"a": "A?"}, model=MODEL, transport=t, long_context=mode)
                self.assertEqual(t.requests[0][2].get(jev.LONG_CONTEXT_HEADER), expected)

    def test_images_and_long_context_headers(self):
        t = Transport((200, reply({"r": choice_answer()})), (200, reply({"a": {"type": "noul", "noul": 0}})))
        jev.choice({"img": "photo"}, "r", "Size?", ROUTE, model=MODEL, transport=t, images={"photo": ("png", b"\x89PNG")})
        jev.nouls({}, {"a": "A?"}, model=MODEL, transport=t, long_context=True)
        (_, img_body, img_headers, _), (_, _, lc_headers, _) = t.requests
        self.assertEqual(img_headers[jev.IMAGES_HEADER], "true")
        self.assertEqual(img_body["assets"]["photo"]["format"], "png")
        self.assertEqual(lc_headers[jev.LONG_CONTEXT_HEADER], "true")


def version(**overrides):
    doc = {
        "model": MODEL,
        "question": {"type": "choice", "instructions": "Which size?", "criteria": ROUTE},
        "actions": {"small": "fast_path", "large": "full_review", "unsure": "fast_path"},
        "unsure": "unsure",
        "reasoning": "reasoning_model",
        "min_confidence": 0.6,
        "min_probability": {"large": 0.7},
        "rationale": "Replayed on 23 recorded tasks.",
        "approval": "jbaruch/example#1 v2",
    }
    doc.update(overrides)
    return {k: v for k, v in doc.items() if v is not None}


class RouteTest(Base):
    def route(self, *replies, **kwargs):
        t = Transport(*replies)
        out = jev.route(kwargs.pop("v", None) or version(), {"x": 1}, transport=t, **kwargs)
        return out, t

    def test_an_answer_within_bounds_takes_its_mapped_action(self):
        out, t = self.route((200, reply({"q": choice_answer("large", 0.9)})))
        self.assertEqual((out["action"], out["reason"]), ("full_review", "answered"))
        self.assertEqual(out["answer"]["choice"], "large")
        self.assertEqual(len(t.requests), 1)

    def test_unsure_takes_the_reasoning_route_even_when_mapped_and_confident(self):
        probabilities = {"small": 0.05, "large": 0.05, "unsure": 0.9}
        out, _ = self.route((200, reply({"q": choice_answer("unsure", 0.95, probabilities)})))
        self.assertEqual((out["action"], out["reason"]), ("reasoning_model", "unsure"))

    def test_a_zero_confidence_answer_never_routes_directly(self):
        probabilities = {"small": 0.0, "large": 1.0, "unsure": 0.0}
        out, _ = self.route((200, reply({"q": choice_answer("small", 0.0, probabilities)})), v=version(min_probability=None))
        self.assertEqual((out["action"], out["reason"]), ("reasoning_model", "low_confidence"))

    def test_low_confidence_and_low_probability_take_the_reasoning_route(self):
        low_confidence, _ = self.route((200, reply({"q": choice_answer("small", 0.5)})))
        self.assertEqual((low_confidence["action"], low_confidence["reason"]), ("reasoning_model", "low_confidence"))
        probabilities = {"small": 0.2, "large": 0.65, "unsure": 0.15}
        low_probability, _ = self.route((200, reply({"q": choice_answer("large", 0.9, probabilities)})))
        self.assertEqual((low_probability["action"], low_probability["reason"]), ("reasoning_model", "low_confidence"))

    def test_an_unusable_answer_takes_the_reasoning_route_once_even_with_an_outage_fallback(self):
        fallback = {"action": "tier_default", "reason": "tier_default_jev_unavailable"}
        out, t = self.route((200, reply({})), v=version(outage_fallback=fallback))
        self.assertEqual((out["action"], out["reason"]), ("reasoning_model", "unavailable"))
        self.assertIsNone(out["answer"])
        self.assertIn("contract", out["error"])
        self.assertEqual((len(t.requests), t.replies), (1, []))

    def test_an_outage_takes_the_reasoning_route_unless_a_fallback_is_declared(self):
        out, _ = self.route((503, b""))
        self.assertEqual((out["action"], out["reason"]), ("reasoning_model", "outage"))
        fallback = {"action": "tier_default", "reason": "tier_default_jev_unavailable"}
        out, _ = self.route(OSError("down"), v=version(outage_fallback=fallback))
        self.assertEqual((out["action"], out["reason"]), ("tier_default", "tier_default_jev_unavailable"))

    def test_incomplete_inputs_take_the_reasoning_route_without_asking(self):
        out, t = self.route(incomplete=True)
        self.assertEqual((out["action"], out["reason"], out["answer"]), ("reasoning_model", "incomplete_inputs", None))
        self.assertEqual(t.requests, [])

    def test_a_noul_routes_by_its_cutoff(self):
        noul = {"model": MODEL, "question": {"type": "noul", "instructions": "Urgent?"}, "cutoff": 0.7,
                "rationale": "Replayed.", "approval": "jbaruch/example#2", "reasoning": "operator"}
        yes, _ = self.route((200, reply({"q": {"type": "noul", "noul": 0.7}})), v=noul)
        no, _ = self.route((200, reply({"q": {"type": "noul", "noul": 0.69}})), v=noul)
        self.assertEqual((yes["action"], no["action"]), ("yes", "no"))

    def test_an_unready_version_is_refused_before_sending(self):
        unready = {
            "no approval": version(approval=None),
            "no reasoning route": version(reasoning=None),
            "no unsure option": version(unsure=None),
            "no confidence floor": version(min_confidence=None),
            "zero confidence floor": version(min_confidence=0.0),
            "unsure not a string": version(unsure=["unsure"]),
            "unsure not offered": version(unsure="maybe"),
            "cutoffs without rationale": version(rationale=None),
            "malformed outage fallback": version(outage_fallback={"action": "tier_default"}),
            "empty approval": version(approval=" "),
        }
        for name, doc in unready.items():
            t = Transport()
            with self.subTest(name), self.assertRaises(ValueError):
                jev.route(doc, {"x": 1}, transport=t)
            self.assertEqual(t.requests, [])


class CliTest(unittest.TestCase):
    def run_cli(self, *args):
        return subprocess.run([sys.executable, str(SCRIPT), *args], capture_output=True, text=True, env=offline_env(), timeout=60)

    def test_usage_errors_exit_2(self):
        for args in (["--model", MODEL, "--state", "[", "--question", "a=A?"],
                     ["--model", MODEL, "--state", "{}", "--question", "noequals"],
                     ["--model", MODEL, "--state", "{}", "--question", "a=A?", "--question", "b=B?", "--criteria", "{}"],
                     ["--model", MODEL, "--state", "{}", "--question", "a=A?", "--criteria", "null"],
                     ["--model", " ", "--state", "{}", "--question", "a=A?"],
                     ["--model", MODEL, "--state", "{}", "--question", "a=A?", "--question", "a=Again?"]):
            with self.subTest(args):
                self.assertEqual(self.run_cli(*args).returncode, 2)

    def test_unreachable_jev_exits_1_with_cause(self):
        result = self.run_cli("--model", MODEL, "--state", "{}", "--question", "a=A?")
        self.assertEqual(result.returncode, 1)
        self.assertIn("jev-client:", result.stderr)
        self.assertEqual(result.stdout, "")


if __name__ == "__main__":
    unittest.main()
