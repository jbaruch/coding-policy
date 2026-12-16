#!/usr/bin/env python3
"""Replay an old and a new Jev question over recorded real cases and list every flip.

Run this before a changed question, option set, input shape or model goes
live (skills/jev/references/question-quality.md, Replay and Audit). It makes
two live requests per case, one per version, through skills/jev/jev-client.py,
so it costs TypeSafe calls; nothing is retried.

Inputs:
  --old FILE, --new FILE  one question version each, as JSON:
      {"model": "...", "question": {"type": "choice", "instructions": "...",
       "criteria": {option: description}}, "min_confidence": 0.6,
       "min_probability": {option: p}, "actions": {option: action}}
    or a noul question {"type": "noul", "instructions": "..."} with a
    "cutoff" in [0, 1]: P(yes) >= cutoff reads as "yes".
    Choice routing mirrors the caller's approved mapping; every key is optional:
      "min_confidence" in [0, 1]: a pick below it routes as "low_confidence";
      "min_probability" {option: p}: a pick whose own probability is below its
        threshold routes as "low_confidence";
      "actions" {option: action}: the action each option maps to (default:
        the option name);
      "unsure" and "reasoning": the unsure option, and the route it and a
        low-confidence pick take instead of "low_confidence".
    A version file is the version a caller passes to jev-client.py `route`,
    which routes live answers with the same function; see `check_version`
    there for every key.
    Omit "long_context" or set it to false for the standard window.
    Use true to force long context or "auto" to select by request size.
    A flip is any case whose routed action differs. When both versions ask
    choice questions, a raw choice difference also counts as a flip.
  --cases FILE  JSON Lines, one recorded case per line: {"id", "state"} when both
    versions take the same input, or {"id", "old_state", "new_state"} when the
    input shape changes. Each state is the full input that version's caller sends.

Stdout, one JSON object:
  {"cases": N, "compared": M, "flips": [...], "unavailable": [...]}
  Each flip: {"case", "old": {...}, "new": {...}} with each side's answer and
  its routed outcome under that version's routing. Each
  unavailable entry: {"case", "side": "old"|"new", "error"}: a case Jev could
  not answer is listed, never dropped or counted as agreement.

Exit 0 when every case was compared (flips are reported for a person to
review); 1 when any case was unavailable, so the replay is incomplete and must
be rerun before going live (the JSON report is still printed); 2 on a usage or
input error, with the cause on stderr.
"""

from __future__ import annotations

import argparse
import importlib.util
import json
import sys
from pathlib import Path

def _load_client():
    """The co-shipped jev-client.py beside this file, never another copy."""
    spec = importlib.util.spec_from_file_location("jev_client", Path(__file__).resolve().parent / "jev-client.py")
    if spec is None or spec.loader is None:
        raise ImportError("cannot load jev-client.py beside jev-replay.py")
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    return module


jev = _load_client()

QID = jev.ROUTE_QID


def load_version(path: str) -> dict:
    try:
        doc = json.loads(Path(path).read_text(encoding="utf-8"))
    except (OSError, ValueError) as exc:
        raise ValueError(f"{path}: cannot read a JSON question file ({type(exc).__name__})") from None
    return jev.check_version(doc, path)


def load_cases(path: str) -> list:
    cases = []
    try:
        lines = Path(path).read_text(encoding="utf-8").splitlines()
    except OSError as exc:
        raise ValueError(f"{path}: cannot read cases ({type(exc).__name__})") from None
    for number, line in enumerate(lines, 1):
        if not line.strip():
            continue
        try:
            case = json.loads(line)
        except ValueError:
            raise ValueError(f"{path}:{number}: not JSON") from None
        if not isinstance(case, dict) or not isinstance(case.get("id"), str):
            raise ValueError(f"{path}:{number}: needs an \"id\" string")
        shared = case.get("state")
        old_state, new_state = case.get("old_state", shared), case.get("new_state", shared)
        if not isinstance(old_state, dict) or not isinstance(new_state, dict):
            raise ValueError(f"{path}:{number}: needs a \"state\" object, or \"old_state\" and \"new_state\" objects")
        cases.append({"id": case["id"], "old": old_state, "new": new_state})
    if not cases:
        raise ValueError(f"{path}: no cases")
    return cases


def answer(version: dict, state: dict, transport=None) -> dict:
    """The version's answer plus the outcome its caller would route."""
    long_context = version.get("long_context", False)
    result = jev.ask(
        state, {QID: version["question"]}, model=version["model"],
        long_context=None if long_context == "auto" else long_context, transport=transport,
    )[QID]
    routed, _ = jev.routed(version, result)
    if version["question"]["type"] == "noul":
        return {"p": result, "routed": routed}
    return {**result, "routed": routed}


def replay(old: dict, new: dict, cases: list, transport=None) -> dict:
    both_choice = old["question"]["type"] == new["question"]["type"] == "choice"
    flips, unavailable, compared = [], [], 0
    for case in cases:
        results = {}
        for side, version in (("old", old), ("new", new)):
            try:
                results[side] = answer(version, case[side], transport)
            except jev.JevUnavailable as exc:
                unavailable.append({"case": case["id"], "side": side, "error": str(exc)})
            except ValueError as exc:
                raise ValueError(f"case {case['id']} ({side}): {exc}") from None
        if len(results) != 2:
            continue
        compared += 1
        old_r, new_r = results["old"], results["new"]
        if old_r["routed"] != new_r["routed"] or (both_choice and old_r["choice"] != new_r["choice"]):
            flips.append({"case": case["id"], "old": old_r, "new": new_r})
    return {"cases": len(cases), "compared": compared, "flips": flips, "unavailable": unavailable}


def main(argv: list[str]) -> int:
    parser = argparse.ArgumentParser(description="Replay old and new Jev questions over recorded cases.")
    parser.add_argument("--old", required=True)
    parser.add_argument("--new", required=True)
    parser.add_argument("--cases", required=True)
    args = parser.parse_args(argv)
    try:
        old, new = load_version(args.old), load_version(args.new)
        report = replay(old, new, load_cases(args.cases))
    except ValueError as exc:
        sys.stderr.write(f"jev-replay: {exc}\n")
        return 2
    json.dump(report, sys.stdout)
    sys.stdout.write("\n")
    if report["unavailable"]:
        sys.stderr.write(
            f"jev-replay: {len(report['unavailable'])} answer(s) unavailable; the replay is incomplete, rerun it before going live\n"
        )
        return 1
    return 0


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
