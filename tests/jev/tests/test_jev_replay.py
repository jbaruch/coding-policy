"""Tests for skills/jev/jev-replay.py. Jev is never called: a scripted transport answers."""

from __future__ import annotations

import importlib.util
import json
import os
import subprocess
import sys
import tempfile
import unittest
from pathlib import Path

SCRIPT = Path(__file__).resolve().parents[3] / "skills" / "jev" / "jev-replay.py"
OPTIONS = {"haiku": "Mechanical, single-step work.", "opus": "Open-ended design.", "unsure": "Not enough evidence."}


def load():
    spec = importlib.util.spec_from_file_location("jev_replay_under_test", SCRIPT)
    if spec is None or spec.loader is None:
        raise ImportError(f"cannot load {SCRIPT}")
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    return module


replay_mod = load()

PROXY_VARS = ("HTTPS_PROXY", "https_proxy", "HTTP_PROXY", "http_proxy", "ALL_PROXY", "all_proxy", "NO_PROXY", "no_proxy")


def offline_env():
    """An environment whose every proxy variable points at a refusing local port, so a CLI test can never reach TypeSafe."""
    env = {k: v for k, v in os.environ.items() if k not in PROXY_VARS and k != "TYPESAFE_API_KEY"}
    for name in ("HTTPS_PROXY", "https_proxy", "HTTP_PROXY", "http_proxy", "ALL_PROXY", "all_proxy"):
        env[name] = "http://127.0.0.1:9"
    return env


def version(model="m-old", qtype="choice", cutoff=None, min_confidence=None, **extra):
    q: dict = {"type": qtype, "instructions": "Which model?"}
    if qtype == "choice":
        q["criteria"] = OPTIONS
    doc = {"model": model, "question": q}
    if cutoff is not None:
        doc["cutoff"] = cutoff
    if min_confidence is not None:
        doc["min_confidence"] = min_confidence
    doc.update(extra)
    return doc


def cases_of(*ids):
    return [{"id": c, "old": {"case": c}, "new": {"case": c}} for c in ids]


class Scripted:
    """Answers by (model, case marker in state): a choice pick, a noul p, or an outage."""

    def __init__(self, answers):
        self.answers = answers

    def __call__(self, url, body, headers, timeout):
        req = json.loads(body)
        value = self.answers[(req["model"], req["state"]["case"])]
        if value is None:
            return 503, b""
        if isinstance(value, float):
            answer = {"type": "noul", "noul": value}
        else:
            pick, confidence = value if isinstance(value, tuple) else (value, 0.9)
            answer = {"type": "choice", "choice": pick, "confidence": confidence,
                      "probabilities": {o: (0.9 if o == pick else 0.05) for o in OPTIONS}}
        return 200, json.dumps({"model": req["model"], "answers": {"q": answer}}).encode()


class ReplayTest(unittest.TestCase):
    def test_flips_and_outages_are_reported_not_dropped(self):
        old, new = version("m-old"), version("m-new")
        cases = cases_of("same", "flip", "down")
        transport = Scripted({
            ("m-old", "same"): "haiku", ("m-new", "same"): "haiku",
            ("m-old", "flip"): "haiku", ("m-new", "flip"): "opus",
            ("m-old", "down"): "haiku", ("m-new", "down"): None,
        })
        out = replay_mod.replay(old, new, cases, transport)
        self.assertEqual((out["cases"], out["compared"]), (3, 2))
        self.assertEqual([f["case"] for f in out["flips"]], ["flip"])
        self.assertEqual(out["flips"][0]["new"]["choice"], "opus")
        self.assertEqual(out["unavailable"], [{"case": "down", "side": "new", "error": "TypeSafe answered HTTP 503"}])

    def test_noul_flip_uses_each_sides_cutoff(self):
        old, new = version("m-old", "noul", 0.5), version("m-new", "noul", 0.7)
        out = replay_mod.replay(old, new, cases_of("c"), Scripted({("m-old", "c"): 0.6, ("m-new", "c"): 0.6}))
        self.assertEqual(out["flips"][0]["old"], {"p": 0.6, "routed": "yes"})
        self.assertEqual(out["flips"][0]["new"], {"p": 0.6, "routed": "no"})

    def test_mixed_question_types_compare_routed_actions_in_either_order(self):
        noul = version("noul", "noul", 0.5)
        choice = version("choice", actions={"haiku": "yes", "opus": "no"})
        transport = Scripted({
            ("noul", "same"): 0.6, ("choice", "same"): "haiku",
            ("noul", "flip"): 0.6, ("choice", "flip"): "opus",
        })
        for old, new, routes in ((noul, choice, ("yes", "no")), (choice, noul, ("no", "yes"))):
            with self.subTest(old=old["model"]):
                out = replay_mod.replay(old, new, cases_of("same", "flip"), transport)
                self.assertEqual(out["compared"], 2)
                self.assertEqual([f["case"] for f in out["flips"]], ["flip"])
                flip = out["flips"][0]
                self.assertEqual((flip["old"]["routed"], flip["new"]["routed"]), routes)

    def test_long_context_header_follows_each_version(self):
        send = Scripted({("m", "c"): "haiku"})
        headers_seen = []

        def transport(url, body, headers, timeout):
            headers_seen.append(headers.get("TypeSafe-Danger-Zone-Long-Context"))
            return send(url, body, headers, timeout)

        enabled = version("m", long_context=True)
        replay_mod.replay(version("m"), enabled, cases_of("c"), transport)
        replay_mod.replay(enabled, version("m", long_context=False), cases_of("c"), transport)
        self.assertEqual(headers_seen, [None, "true", "true", None])

    def test_a_new_confidence_floor_flips_the_routed_outcome(self):
        old, new = version("m", min_confidence=0.5), version("m", min_confidence=0.8)
        out = replay_mod.replay(old, new, cases_of("c"), Scripted({("m", "c"): ("opus", 0.7)}))
        self.assertEqual([f["new"]["routed"] for f in out["flips"]], ["low_confidence"])
        self.assertEqual(out["flips"][0]["old"]["routed"], "opus")

    def test_a_new_probability_threshold_flips_the_routed_outcome(self):
        old = version("m", min_probability={"opus": 0.8})
        new = version("m", min_probability={"opus": 0.6})
        out = replay_mod.replay(old, new, cases_of("c"), Scripted({("m", "c"): ("opus", 0.95)}))
        self.assertEqual(out["flips"], [])  # P(opus) is 0.9 in the scripted answer: both route to opus
        lowered = version("m", min_probability={"opus": 0.95})
        out = replay_mod.replay(lowered, new, cases_of("c"), Scripted({("m", "c"): ("opus", 0.95)}))
        self.assertEqual([(f["old"]["routed"], f["new"]["routed"]) for f in out["flips"]], [("low_confidence", "opus")])

    def test_a_declared_unsure_route_replays_as_the_live_route(self):
        old = version("m")
        new = version("m", unsure="unsure", reasoning="operator", actions={"unsure": "cheap"})
        out = replay_mod.replay(old, new, cases_of("c"), Scripted({("m", "c"): "unsure"}))
        self.assertEqual([(f["old"]["routed"], f["new"]["routed"]) for f in out["flips"]], [("unsure", "operator")])

    def test_flips_compare_mapped_actions(self):
        old = version("m", actions={"haiku": "cheap", "opus": "deep"})
        new = version("m", actions={"haiku": "cheap", "opus": "cheap"})
        out = replay_mod.replay(old, new, cases_of("c"), Scripted({("m", "c"): "opus"}))
        self.assertEqual([(f["old"]["routed"], f["new"]["routed"]) for f in out["flips"]], [("deep", "cheap")])

    def test_a_changed_answer_is_a_flip_even_with_the_same_action(self):
        old = version("m-old", actions={"haiku": "same", "opus": "same"})
        new = version("m-new", actions={"haiku": "same", "opus": "same"})
        out = replay_mod.replay(old, new, cases_of("c"), Scripted({("m-old", "c"): "haiku", ("m-new", "c"): "opus"}))
        self.assertEqual([(f["old"]["choice"], f["new"]["choice"]) for f in out["flips"]], [("haiku", "opus")])

    def test_each_version_gets_its_own_input(self):
        old, new = version("m"), version("m")
        cases = [{"id": "c", "old": {"case": "thin"}, "new": {"case": "rich"}}]
        out = replay_mod.replay(old, new, cases, Scripted({("m", "thin"): "haiku", ("m", "rich"): "opus"}))
        self.assertEqual([(f["old"]["routed"], f["new"]["routed"]) for f in out["flips"]], [("haiku", "opus")])


class CliTest(unittest.TestCase):
    def setUp(self):
        self.dir = tempfile.TemporaryDirectory()
        self.addCleanup(self.dir.cleanup)
        self.path = Path(self.dir.name)

    def write(self, name, text):
        p = self.path / name
        p.write_text(text, encoding="utf-8")
        return str(p)

    def run_cli(self, *args):
        return subprocess.run([sys.executable, str(SCRIPT), *args], capture_output=True, text=True, env=offline_env(), timeout=120)

    def test_input_errors_exit_2(self):
        good = self.write("good.json", json.dumps(version()))
        no_cutoff = self.write("nocut.json", json.dumps(version(qtype="noul")))
        cases = self.write("cases.jsonl", json.dumps({"id": "a", "state": {}}) + "\n")
        bad_cases = self.write("bad.jsonl", '{"id": 1}\n')
        blank_model = self.write("blank.json", json.dumps(version(model=" ")))
        bad_threshold = self.write("badthr.json", json.dumps(version(min_probability={"nope": 0.5})))
        list_unsure = self.write("listunsure.json", json.dumps(version(unsure=[])))
        for args in ((no_cutoff, no_cutoff, cases), (good, good, bad_cases), (good, blank_model, cases),
                     (good, bad_threshold, cases), (good, list_unsure, cases)):
            with self.subTest(args):
                result = self.run_cli("--old", args[0], "--new", args[1], "--cases", args[2])
                self.assertEqual(result.returncode, 2)
                self.assertIn("jev-replay:", result.stderr)

    def test_version_file_window_modes(self):
        send = Scripted({("m", "c"): "haiku"})

        def transport(url, body, headers, timeout):
            headers_seen.append(headers.get("TypeSafe-Danger-Zone-Long-Context"))
            return send(url, body, headers, timeout)

        for fields, expected in (
            ({}, [None, None]),
            ({"long_context": False}, [None, None]),
            ({"long_context": True}, ["true", "true"]),
            ({"long_context": "auto"}, [None, "true"]),
        ):
            with self.subTest(fields=fields):
                headers_seen = []
                path = self.write("version.json", json.dumps(version("m") | fields))
                loaded = replay_mod.load_version(path)
                replay_mod.answer(loaded, {"case": "c"}, transport)
                replay_mod.answer(loaded, {"case": "c", "text": "x" * 65_000}, transport)
                self.assertEqual(headers_seen, expected)

    def test_invalid_long_context_exits_2(self):
        good = self.write("good.json", json.dumps(version()))
        cases = self.write("cases.jsonl", '{"id": "a", "state": {}}\n')
        for value in (None, "true", 1):
            with self.subTest(value=value):
                bad = self.write("bad.json", json.dumps(version(long_context=value)))
                result = self.run_cli("--old", good, "--new", bad, "--cases", cases)
                self.assertEqual(result.returncode, 2)
                self.assertIn('"long_context" must be a boolean or "auto"', result.stderr)

    def test_unreachable_jev_lists_every_case_as_unavailable(self):
        good = self.write("good.json", json.dumps(version()))
        noul = self.write("noul.json", json.dumps(version(qtype="noul", cutoff=0.5, long_context=True)))
        cases = self.write("cases.jsonl", "\n".join(json.dumps({"id": c, "state": {}}) for c in "ab") + "\n")
        result = self.run_cli("--old", good, "--new", noul, "--cases", cases)
        self.assertEqual(result.returncode, 1, result.stderr)
        self.assertIn("incomplete", result.stderr)
        out = json.loads(result.stdout)
        self.assertEqual((out["cases"], out["compared"], out["flips"]), (2, 0, []))
        self.assertEqual({u["side"] for u in out["unavailable"]}, {"old", "new"})


if __name__ == "__main__":
    unittest.main()
