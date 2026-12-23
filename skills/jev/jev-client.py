#!/usr/bin/env python3
"""The standard TypeSafe System One (Jev) client for bounded classifications.

Standard library only. One request per call, never retried. `ask` sends one
System One request with any mix of `noul` and `choice` questions and returns
each question's validated answer. `nouls` and `choice` are shortcuts for the
common single-type requests. `route` asks one approved question version and
returns the action its routing maps the answer to, including the unsure,
low-confidence, unavailable and outage routes.

Answers are checked against the documented contract before they are returned:
the response names the requested model, answers exactly the questions asked
with the type asked, every probability and confidence lies in [0, 1], a
choice picks one of the offered options, and its probabilities name every
option and no other.

Endpoint, picked from the environment on every request: `JEV_ENDPOINT` when
set and non-empty, such as a host's local Jev gateway; otherwise the public
TypeSafe endpoint, `ENDPOINT`. The host or launcher sets it, never task input.
`TYPESAFE_API_KEY` is sent only to the public endpoint, never to an override.

Auth, picked from the environment on every request:
  - `TYPESAFE_API_KEY` set and non-empty: sent as `Authorization: Bearer`.
  - otherwise: no Authorization header, for a gateway that injects the key on
    the wire (e.g. OneCLI through `HTTPS_PROXY` and its mounted CA).
The key never appears in an error message.

Every failure raises `JevUnavailable`: a network failure, an HTTP status other
than 200 (a rate limit included), an oversized body, a redirect, or an answer
outside the contract. Its message names the cause and never carries the
request, the response body or the key, any of which can echo private state.
A caller routes `JevUnavailable` to its recorded fallback, never to a retry or
a silent default answer (skills/jev/references/question-quality.md).
`outage` is true only when Jev could not answer at all: a network failure or
timeout, a rate limit (429) or a server error (5xx). Every other failure,
including any answer that came back unusable, has `outage` false.

Images (`choice` only, TypeSafe's beta image input) go as base64 PNG or JPEG
`assets` keyed by the reference string the state uses, behind the
`TypeSafe-Danger-Zone-Images: true` header (https://docs.typesafe.ai/images).
For text requests, omitted or None selects the window by serialized size.
Set long_context=True to force long context or False to force standard.

Every caller supplies its model; there is no default.

Library use (load by path; the file name has a hyphen):
    spec = importlib.util.spec_from_file_location("jev_client", PATH)

CLI (a live probe; the state is a JSON object):
    jev-client.py --model MODEL --state JSON --question ID=INSTRUCTIONS [--question ...]
    jev-client.py --model MODEL --state JSON --question ID=INSTRUCTIONS --criteria JSON

Stdout: `{"model", "nouls": {id: p}}`, or with `--criteria` (one question, a
JSON object of option -> description) `{"model", "choice": {"choice",
"probabilities", "confidence"}}`. Exit 0 on an answer; 1 when Jev is
unavailable, with the cause on stderr; 2 on a usage error.
"""

from __future__ import annotations

import argparse
import base64
import http.client
import json
import math
import os
import sys
import urllib.error
import urllib.request
from collections.abc import Callable

ENDPOINT = "https://api.typesafe.ai/v1/systemone"
ENDPOINT_ENV = "JEV_ENDPOINT"
TIMEOUT_SECONDS = 20
MAX_RESPONSE_BYTES = 65_536
MAX_ERROR_BYTES = 4096
KEY_ENV = "TYPESAFE_API_KEY"
IMAGES_HEADER = "TypeSafe-Danger-Zone-Images"
LONG_CONTEXT_HEADER = "TypeSafe-Danger-Zone-Long-Context"
# Byte fallback can use one token per UTF-8 byte. An average would undercount
# some inputs. Only TypeSafe knows whether the actual tokens exceed 262k.
MIN_BYTES_PER_TOKEN = 1
STANDARD_REQUEST_BYTES = 64_000 * MIN_BYTES_PER_TOKEN
STANDARD_QUESTION_BYTES = 32_000 * MIN_BYTES_PER_TOKEN
IMAGE_FORMATS = ("png", "jpg")
OFF_CONTRACT = "TypeSafe answered outside its documented contract"

# (url, body, headers, timeout) -> (status, body bytes)
Transport = Callable[[str, bytes, dict, float], "tuple[int, bytes]"]


class JevUnavailable(Exception):
    """Jev gave no usable answer. The message, HTTP status and outage flag are safe to log.

    `outage` is true only for a network failure or timeout, a 429 or a 5xx.
    """

    def __init__(self, message: str, *, http_status: int | None = None, outage: bool = False):
        super().__init__(message)
        self.http_status = http_status
        self.outage = outage


class _NoRedirect(urllib.request.HTTPRedirectHandler):
    """A redirect is an off-contract answer, never followed."""

    def redirect_request(self, req, fp, code, msg, headers, newurl):
        return None


def urllib_transport(url: str, body: bytes, headers: dict, timeout: float) -> tuple[int, bytes]:
    """POST through the environment's proxy. Raises OSError on a network failure."""
    request = urllib.request.Request(url, data=body, method="POST", headers=headers)
    opener = urllib.request.build_opener(_NoRedirect())
    try:
        with opener.open(request, timeout=timeout) as response:
            return response.status, response.read(MAX_RESPONSE_BYTES + 1)
    except urllib.error.HTTPError as exc:
        # Only a 400 body is read, bounded, to recognise a request-size limit.
        with exc:
            if exc.code != 400:
                return exc.code, b""
            try:
                return exc.code, exc.read(MAX_ERROR_BYTES + 1)
            except (OSError, http.client.HTTPException):
                return exc.code, b""


def _unit(p) -> float | None:
    """`p` as a float in [0, 1], else None."""
    if not isinstance(p, (int, float)) or isinstance(p, bool):
        return None
    # Range first: an integer too large for a float makes isfinite raise.
    if not 0 <= p <= 1 or not math.isfinite(p):
        return None
    return float(p)


def _strict_json(value, where: str) -> None:
    """Refuse anything json.dumps would coerce or reject: only string object
    keys, lists (never tuples), strings, booleans, None, ints and finite floats."""
    if isinstance(value, dict):
        for key, item in value.items():
            if not isinstance(key, str):
                raise ValueError(f"{where} has a non-string object key {key!r}")
            _strict_json(item, where)
    elif isinstance(value, list):
        for item in value:
            _strict_json(item, where)
    elif isinstance(value, float):
        if not math.isfinite(value):
            raise ValueError(f"{where} holds a non-finite number")
    elif value is not None and not isinstance(value, (str, bool, int)):
        raise ValueError(f"{where} holds a non-JSON value of type {type(value).__name__}")


def _check_questions(questions: dict) -> None:
    """Refuse a malformed question set before anything is sent."""
    if not isinstance(questions, dict) or not questions:
        raise ValueError("ask at least one question")
    for qid, question in questions.items():
        if not isinstance(qid, str) or not qid:
            raise ValueError("each question id must be a nonempty string")
        if not isinstance(question, dict) or question.get("type") not in ("noul", "choice"):
            raise ValueError(f"question {qid!r} must be a noul or choice question object")
        text = question.get("instructions")
        if not isinstance(text, str) or not text.strip():
            raise ValueError(f"question {qid!r} needs nonempty instructions")
        if question["type"] == "choice":
            criteria = question.get("criteria")
            if not isinstance(criteria, dict) or not criteria:
                raise ValueError(f"choice question {qid!r} needs at least one option")
            for option, description in criteria.items():
                if not isinstance(option, str) or not option or not isinstance(description, (str, dict)):
                    raise ValueError(
                        f"choice question {qid!r} maps each option name to its description, a string or JSON object"
                    )


def _read_choice(answer: dict, criteria: dict) -> dict:
    picked, confidence = answer.get("choice"), _unit(answer.get("confidence"))
    probabilities = answer.get("probabilities")
    if (
        not isinstance(picked, str)
        or picked not in criteria
        or confidence is None
        or not isinstance(probabilities, dict)
        or set(probabilities) != set(criteria)
    ):
        raise JevUnavailable(OFF_CONTRACT)
    out = {}
    for option, p in probabilities.items():
        unit = _unit(p)
        if unit is None:
            raise JevUnavailable(OFF_CONTRACT)
        out[option] = unit
    return {"choice": picked, "probabilities": out, "confidence": confidence}


def _read_answers(response, questions: dict, model: str) -> dict:
    if not isinstance(response, dict) or response.get("model") != model:
        raise JevUnavailable(OFF_CONTRACT)
    answers = response.get("answers")
    if not isinstance(answers, dict) or set(answers) != set(questions):
        raise JevUnavailable(OFF_CONTRACT)
    out = {}
    for qid, question in questions.items():
        answer = answers[qid]
        if not isinstance(answer, dict) or answer.get("type") != question["type"]:
            raise JevUnavailable(OFF_CONTRACT)
        if question["type"] == "noul":
            p = _unit(answer.get("noul"))
            if p is None:
                raise JevUnavailable(OFF_CONTRACT)
            out[qid] = p
        else:
            out[qid] = _read_choice(answer, question["criteria"])
    return out


def _serialize(value: object) -> bytes:
    return json.dumps(value, ensure_ascii=False, allow_nan=False).encode("utf-8")


def _needs_long_context(body: bytes, state: dict, questions: dict) -> bool:
    if len(body) > STANDARD_REQUEST_BYTES:
        return True
    if len(body) <= STANDARD_QUESTION_BYTES:
        return False
    remaining = STANDARD_QUESTION_BYTES - len(_serialize(state))
    return any(len(_serialize({qid: question})) > remaining for qid, question in questions.items())


def ask(
    state: object,
    questions: dict,
    *,
    model: str,
    transport: Transport | None = None,
    timeout: float = TIMEOUT_SECONDS,
    images: dict | None = None,
    long_context: bool | None = None,
) -> dict:
    """Ask `questions` (id -> `{"type": "noul", "instructions"}` or
    `{"type": "choice", "instructions", "criteria": {option: description}}`)
    about `state` in one request.

    A choice option's description is a string or a JSON object (e.g. structured
    route facts); an object is sent unchanged and must be strict JSON.

    Returns id -> P(yes) for a noul, or id -> `{"choice", "probabilities",
    "confidence"}` for a choice. `images` maps each reference string the state
    uses to `(format, bytes)`, format `png` or `jpg`; it needs at least one
    choice question. Raises ValueError on a malformed call before sending, and
    JevUnavailable when no usable answer comes back."""
    if not isinstance(model, str) or not model.strip():
        raise ValueError("model must be a nonempty string")
    if not isinstance(state, dict):
        raise ValueError("state must be a JSON object")
    if long_context is not None and not isinstance(long_context, bool):
        raise ValueError("long_context must be a boolean or None")
    _check_questions(questions)
    try:
        _strict_json(state, "the state")
        _strict_json(questions, "the questions")
    except RecursionError:
        raise ValueError("the request is nested too deeply or refers to itself") from None
    request = {"state": state, "model": model, "questions": questions}
    headers = {"Content-Type": "application/json"}
    if images:
        if not any(q["type"] == "choice" for q in questions.values()):
            raise ValueError("images ride only on a request with a choice question")
        if not isinstance(images, dict):
            raise ValueError("images must map each reference string to (format, bytes)")
        assets = {}
        for reference, entry in images.items():
            if (
                not isinstance(reference, str)
                or not isinstance(entry, tuple)
                or len(entry) != 2
                or entry[0] not in IMAGE_FORMATS
                or not isinstance(entry[1], (bytes, bytearray))
            ):
                raise ValueError(f"image {reference!r} must be (png|jpg, bytes)")
            fmt, data = entry
            assets[reference] = {
                "type": "image",
                "format": fmt,
                "data_base64": base64.b64encode(data).decode("ascii"),
            }
        request["assets"] = assets
        headers[IMAGES_HEADER] = "true"
    endpoint = os.environ.get(ENDPOINT_ENV) or ENDPOINT
    # A host gateway holds its own credential, so the key goes only to TypeSafe.
    key = "" if endpoint != ENDPOINT else os.environ.get(KEY_ENV, "")
    via = "directly" if key else "through the gateway"
    if key:
        headers["Authorization"] = "Bearer " + key
    try:
        body = _serialize(request)
        if not images:
            if long_context is None:
                long_context = _needs_long_context(body, state, questions)
            if long_context:
                headers[LONG_CONTEXT_HEADER] = "true"
    except (TypeError, ValueError) as exc:
        raise ValueError(f"the request is not strict JSON ({type(exc).__name__})") from None
    send = transport or urllib_transport
    try:
        status, data = send(endpoint, body, headers, timeout)
    except OSError as exc:
        raise JevUnavailable(f"cannot reach TypeSafe {via} ({type(exc).__name__})", outage=True) from None
    except (ValueError, http.client.HTTPException) as exc:
        raise JevUnavailable(f"TypeSafe gave no usable reply {via} ({type(exc).__name__})") from None
    if status == 401:
        if endpoint != ENDPOINT:
            hint = f"the gateway at {ENDPOINT_ENV} refused it; check that gateway's upstream credential"
        elif key:
            hint = f"check that {KEY_ENV} holds a valid key"
        else:
            hint = f"no key was injected; set {KEY_ENV}, or check HTTPS_PROXY and the gateway's vault entry"
        raise JevUnavailable(f"TypeSafe refused the request (HTTP 401); {hint}", http_status=status)
    if status != 200:
        reason = f"TypeSafe answered HTTP {status}"
        if status == 400 and len(data) <= MAX_ERROR_BYTES:
            try:
                failure = json.loads(data)
            except (UnicodeDecodeError, ValueError, RecursionError):
                failure = None
            detail = failure.get("detail") if isinstance(failure, dict) else None
            if isinstance(detail, dict) and detail.get("error_type") == "max_tokens_exceeded":
                reason += " (max_tokens_exceeded). Reduce the submitted context before a later request."
        raise JevUnavailable(reason, http_status=status, outage=status == 429 or 500 <= status < 600)
    if len(data) > MAX_RESPONSE_BYTES:
        raise JevUnavailable(f"TypeSafe's answer exceeded {MAX_RESPONSE_BYTES} bytes")
    try:
        response = json.loads(data)
    except (UnicodeDecodeError, ValueError, RecursionError):
        raise JevUnavailable(OFF_CONTRACT) from None
    return _read_answers(response, questions, model)


def nouls(state: dict, questions: dict, *, model: str, **kwargs) -> dict:
    """P(yes) per question id; `questions` maps each id to its instructions."""
    if not isinstance(questions, dict) or not questions:
        raise ValueError("ask at least one question")
    asked = {qid: {"type": "noul", "instructions": text} for qid, text in questions.items()}
    return ask(state, asked, model=model, **kwargs)


def choice(state: dict, qid: str, instructions: str, criteria: dict, *, model: str, **kwargs) -> dict:
    """`{"choice", "probabilities", "confidence"}` for one choice question;
    `criteria` maps each option to its description."""
    asked = {qid: {"type": "choice", "instructions": instructions, "criteria": criteria}}
    return ask(state, asked, model=model, **kwargs)[qid]


ROUTE_QID = "q"


def check_version(doc: object, where: str = "version") -> dict:
    """Validate one approved question version and return it with its cutoffs
    normalized. This is the format `jev-replay.py` version files use:
    `{"model", "question", ...routing}`. Raises ValueError naming `where`.

    Routing keys, all optional here (`route` requires some of them):
      noul: "cutoff" in [0, 1]; P(yes) >= cutoff routes "yes", else "no".
      choice: "min_confidence" in [0, 1]; "min_probability" {option: p};
        "actions" {option: action}, default the option name; "unsure", the
        offered option that means "not enough evidence to tell".
      "reasoning": the route an unsure, low-confidence or unavailable answer
        takes, such as "reasoning_model" or "operator".
      "outage_fallback": {"action", "reason"}, an approved Outage Fallback
        (skills/jev/references/question-quality.md); it applies only on an
        outage.
      "approval": the citation of the standing approval for these bounds.
      "rationale": why the cutoffs are where they are.
      "long_context": false or omitted for the standard window, true to
        force long context, "auto" to select by request size."""
    if not isinstance(doc, dict) or not isinstance(doc.get("question"), dict):
        raise ValueError(f'{where}: needs a "model" string and a "question" object')
    model = doc.get("model")
    if not isinstance(model, str) or not model.strip():
        raise ValueError(f'{where}: "model" must be a nonempty string')
    long_context = doc.get("long_context", False)
    if not isinstance(long_context, bool) and long_context != "auto":
        raise ValueError(f'{where}: "long_context" must be a boolean or "auto"')
    question = doc["question"]
    _check_questions({ROUTE_QID: question})
    doc = dict(doc)
    if question["type"] == "noul":
        cutoff = _unit(doc.get("cutoff"))
        if cutoff is None:
            raise ValueError(f'{where}: a noul question needs a "cutoff" in [0, 1]')
        doc["cutoff"] = cutoff
    else:
        if "min_confidence" in doc:
            floor = _unit(doc["min_confidence"])
            if floor is None:
                raise ValueError(f'{where}: "min_confidence" must be in [0, 1]')
            doc["min_confidence"] = floor
        options = question["criteria"]
        thresholds = doc.get("min_probability", {})
        if not isinstance(thresholds, dict) or not set(thresholds) <= set(options) or any(
            _unit(p) is None for p in thresholds.values()
        ):
            raise ValueError(f'{where}: "min_probability" maps offered options to values in [0, 1]')
        actions = doc.get("actions", {})
        if not isinstance(actions, dict) or not set(actions) <= set(options) or not all(
            isinstance(a, str) and a for a in actions.values()
        ):
            raise ValueError(f'{where}: "actions" maps offered options to nonempty action names')
        if "unsure" in doc and not (isinstance(doc["unsure"], str) and doc["unsure"] in options):
            raise ValueError(f'{where}: "unsure" must name an offered option')
    for key in ("reasoning", "approval", "rationale"):
        if key in doc and not (isinstance(doc[key], str) and doc[key].strip()):
            raise ValueError(f'{where}: "{key}" must be a nonempty string')
    fallback = doc.get("outage_fallback")
    if fallback is not None and not (
        isinstance(fallback, dict)
        and set(fallback) == {"action", "reason"}
        and all(isinstance(v, str) and v.strip() for v in fallback.values())
    ):
        raise ValueError(f'{where}: "outage_fallback" must be {{"action", "reason"}} nonempty strings')
    return doc


def routed(version: dict, result) -> tuple[str, str]:
    """The (action, reason) a checked version routes one answer to.

    Without a declared "reasoning" route, an unsure or low-confidence pick
    routes to the label "low_confidence", which replay compares as is."""
    if version["question"]["type"] == "noul":
        return ("yes" if result >= version["cutoff"] else "no"), "answered"
    reasoning = version.get("reasoning", "low_confidence")
    pick = result["choice"]
    if pick == version.get("unsure"):
        return reasoning, "unsure"
    floor = version.get("min_confidence")
    threshold = version.get("min_probability", {}).get(pick)
    if (floor is not None and result["confidence"] < floor) or (
        threshold is not None and result["probabilities"][pick] < threshold
    ):
        return reasoning, "low_confidence"
    return version.get("actions", {}).get(pick, pick), "answered"


def route(
    version: dict,
    state: object,
    *,
    incomplete: bool = False,
    transport: Transport | None = None,
    timeout: float = TIMEOUT_SECONDS,
    images: dict | None = None,
) -> dict:
    """Ask one approved question version about `state` and return the action
    its routing maps the answer to, applying skills/jev/references/
    question-quality.md Unsure and Unavailable and Outage Fallbacks.

    `version` is the `check_version` format. Routing needs "approval",
    "reasoning", a "rationale" for its cutoffs, and for a choice an "unsure"
    option and a positive "min_confidence" floor, so no answer routes directly
    without a threshold. Raises ValueError for a version or call that lacks them.

    Returns `{"action", "reason", "answer"}`, plus `"error"` when no answer
    came back. `reason` is one of:
      "answered": an answer within the approved bounds; `action` is mapped.
      "unsure", "low_confidence": the "reasoning" route.
      "incomplete_inputs": the caller passed `incomplete=True` because its
        inputs miss evidence the decision depends on (for example, they were
        truncated); nothing is sent and the "reasoning" route is taken.
      "unavailable": no usable answer; the "reasoning" route.
      "outage": Jev could not answer; the "reasoning" route, unless an
        "outage_fallback" is declared, whose action and reason are returned.
    The caller records the result. A Staged Evidence re-ask calls `route`
    again with the supporting evidence only when the first reason is in its
    recorded unsure band; it never re-asks an unavailable answer."""
    version = check_version(version)
    for key in ("approval", "reasoning"):
        if key not in version:
            raise ValueError(f'route needs the version\'s "{key}"')
    question = version["question"]
    if question["type"] == "choice":
        for key in ("unsure", "min_confidence"):
            if key not in version:
                raise ValueError(f'route needs a choice version\'s "{key}"')
        if version["min_confidence"] <= 0:
            raise ValueError('route needs a positive "min_confidence"; a zero floor routes every answer directly')
    if any(key in version for key in ("cutoff", "min_confidence", "min_probability")) and "rationale" not in version:
        raise ValueError('route needs the version\'s "rationale" for its cutoffs')
    reasoning = version["reasoning"]
    if incomplete:
        return {"action": reasoning, "reason": "incomplete_inputs", "answer": None}
    long_context = version.get("long_context", False)
    try:
        result = ask(
            state, {ROUTE_QID: question}, model=version["model"], transport=transport, timeout=timeout,
            images=images, long_context=None if long_context == "auto" else long_context,
        )[ROUTE_QID]
    except JevUnavailable as exc:
        fallback = version.get("outage_fallback")
        if exc.outage and fallback:
            return {"action": fallback["action"], "reason": fallback["reason"], "answer": None, "error": str(exc)}
        return {"action": reasoning, "reason": "outage" if exc.outage else "unavailable", "answer": None, "error": str(exc)}
    action, reason = routed(version, result)
    return {"action": action, "reason": reason, "answer": result}


def main(argv: list[str]) -> int:
    parser = argparse.ArgumentParser(description="Ask Jev noul questions, or one choice question.")
    parser.add_argument("--model", required=True)
    parser.add_argument("--state", required=True)
    parser.add_argument("--question", action="append", required=True, metavar="ID=INSTRUCTIONS")
    parser.add_argument("--criteria", help="a JSON object of option -> description")
    args = parser.parse_args(argv)
    try:
        state = json.loads(args.state)
    except json.JSONDecodeError as exc:
        parser.error(f"--state is not JSON: {exc}")
    questions = {}
    for item in args.question:
        qid, sep, text = item.partition("=")
        if not sep or not qid or not text:
            parser.error(f"--question takes ID=INSTRUCTIONS, got {item!r}")
        if qid in questions:
            parser.error(f"--question id {qid!r} is given more than once")
        questions[qid] = text
    criteria = None
    if args.criteria is not None:
        try:
            criteria = json.loads(args.criteria)
        except json.JSONDecodeError as exc:
            parser.error(f"--criteria is not JSON: {exc}")
        if not isinstance(criteria, dict) or not criteria:
            parser.error("--criteria takes a non-empty JSON object of option -> description")
        if len(questions) != 1:
            parser.error("--criteria takes exactly one --question")
    try:
        if args.criteria is None:
            out = {"model": args.model, "nouls": nouls(state, questions, model=args.model)}
        else:
            ((qid, text),) = questions.items()
            out = {"model": args.model, "choice": choice(state, qid, text, criteria or {}, model=args.model)}
    except ValueError as exc:
        parser.error(str(exc))
    except JevUnavailable as exc:
        sys.stderr.write(f"jev-client: {exc}\n")
        return 1
    json.dump(out, sys.stdout)
    sys.stdout.write("\n")
    return 0


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
