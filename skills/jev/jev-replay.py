#!/usr/bin/env python3
"""Replay an old and a new Jev question over recorded real cases and list every flip.

Run this before a changed question, option set, input shape or model goes
live (skills/jev/references/question-quality.md, Replay and Audit). It makes
two live requests per case, one per version, through skills/jev/jev-client.py,
so it costs TypeSafe calls; nothing is retried.

Inputs:
  --old FILE, --new FILE  one question each, as JSON:
      {"model": "...", "question": {"type": "choice", "instructions": "...",
       "criteria": {option: description}}}
    or a noul question {"type": "noul", "instructions": "..."} plus a
    top-level "cutoff" in [0, 1]: P(yes) >= cutoff reads as "yes".
    Both files ask the same type. The model may differ, to replay a model change.
  --cases FILE  JSON Lines, one recorded case per line: {"id": "...", "state": {...}}.
    The state is the full input the live caller sends for that case.
  --limit N     replay only the first N cases (default: all).

Stdout, one JSON object:
  {"cases": N, "compared": M, "flips": [...], "unavailable": [...]}
  Each flip: {"case", "old": {...}, "new": {...}} with each side's answer
  (`choice`, `confidence`, `probabilities` for a choice; `p` and `yes` for a
  noul). Each unavailable entry: {"case", "side": "old"|"new", "error"}: a
  case Jev could not answer is listed, never dropped or counted as agreement.

Exit 0 when the replay ran (flips and unavailable cases are reported in the
JSON, for a person to review); 2 on a usage or input error, with the cause on
stderr.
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

QID = "q"


def load_version(path: str) -> dict:
    try:
        doc = json.loads(Path(path).read_text(encoding="utf-8"))
    except (OSError, ValueError) as exc:
        raise ValueError(f"{path}: cannot read a JSON question file ({type(exc).__name__})") from None
    if not isinstance(doc, dict) or not isinstance(doc.get("model"), str) or not isinstance(doc.get("question"), dict):
        raise ValueError(f"{path}: needs a \"model\" string and a \"question\" object")
    question = doc["question"]
    jev._check_questions({QID: question})
    if question["type"] == "noul":
        cutoff = jev._unit(doc.get("cutoff"))
        if cutoff is None:
            raise ValueError(f"{path}: a noul question needs a \"cutoff\" in [0, 1]")
        doc["cutoff"] = cutoff
    return doc


def load_cases(path: str, limit: int | None) -> list:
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
        if not isinstance(case, dict) or not isinstance(case.get("id"), str) or not isinstance(case.get("state"), dict):
            raise ValueError(f"{path}:{number}: needs an \"id\" string and a \"state\" object")
        cases.append(case)
        if limit is not None and len(cases) >= limit:
            break
    if not cases:
        raise ValueError(f"{path}: no cases")
    return cases


def answer(version: dict, state: dict, transport=None) -> dict:
    result = jev.ask(state, {QID: version["question"]}, model=version["model"], transport=transport)[QID]
    if version["question"]["type"] == "noul":
        return {"p": result, "yes": result >= version["cutoff"]}
    return result


def verdict(version: dict, result: dict):
    return result["yes"] if version["question"]["type"] == "noul" else result["choice"]


def replay(old: dict, new: dict, cases: list, transport=None) -> dict:
    flips, unavailable, compared = [], [], 0
    for case in cases:
        results = {}
        for side, version in (("old", old), ("new", new)):
            try:
                results[side] = answer(version, case["state"], transport)
            except jev.JevUnavailable as exc:
                unavailable.append({"case": case["id"], "side": side, "error": str(exc)})
        if len(results) != 2:
            continue
        compared += 1
        if verdict(old, results["old"]) != verdict(new, results["new"]):
            flips.append({"case": case["id"], "old": results["old"], "new": results["new"]})
    return {"cases": len(cases), "compared": compared, "flips": flips, "unavailable": unavailable}


def main(argv: list[str]) -> int:
    parser = argparse.ArgumentParser(description="Replay old and new Jev questions over recorded cases.")
    parser.add_argument("--old", required=True)
    parser.add_argument("--new", required=True)
    parser.add_argument("--cases", required=True)
    parser.add_argument("--limit", type=int)
    args = parser.parse_args(argv)
    if args.limit is not None and args.limit < 1:
        parser.error("--limit must be at least 1")
    try:
        old, new = load_version(args.old), load_version(args.new)
        if old["question"]["type"] != new["question"]["type"]:
            raise ValueError("--old and --new must ask the same question type")
        cases = load_cases(args.cases, args.limit)
    except ValueError as exc:
        sys.stderr.write(f"jev-replay: {exc}\n")
        return 2
    json.dump(replay(old, new, cases), sys.stdout)
    sys.stdout.write("\n")
    return 0


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
