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


def version(model="m-old", qtype="choice", cutoff=None):
    q: dict = {"type": qtype, "instructions": "Which model?"}
    if qtype == "choice":
        q["criteria"] = OPTIONS
    doc = {"model": model, "question": q}
    if cutoff is not None:
        doc["cutoff"] = cutoff
    return doc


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
            answer = {"type": "choice", "choice": value, "confidence": 0.9,
                      "probabilities": {o: (0.9 if o == value else 0.05) for o in OPTIONS}}
        return 200, json.dumps({"model": req["model"], "answers": {"q": answer}}).encode()


class ReplayTest(unittest.TestCase):
    def test_flips_and_outages_are_reported_not_dropped(self):
        old, new = version("m-old"), version("m-new")
        cases = [{"id": c, "state": {"case": c}} for c in ("same", "flip", "down")]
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
        cases = [{"id": "c", "state": {"case": "c"}}]
        out = replay_mod.replay(old, new, cases, Scripted({("m-old", "c"): 0.6, ("m-new", "c"): 0.6}))
        self.assertEqual(out["flips"][0]["old"], {"p": 0.6, "yes": True})
        self.assertEqual(out["flips"][0]["new"], {"p": 0.6, "yes": False})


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
        env = {k: v for k, v in os.environ.items() if k != "TYPESAFE_API_KEY"}
        env["HTTPS_PROXY"] = "http://127.0.0.1:9"
        return subprocess.run([sys.executable, str(SCRIPT), *args], capture_output=True, text=True, env=env, timeout=120)

    def test_input_errors_exit_2(self):
        good = self.write("good.json", json.dumps(version()))
        noul = self.write("noul.json", json.dumps(version(qtype="noul", cutoff=0.5)))
        no_cutoff = self.write("nocut.json", json.dumps(version(qtype="noul")))
        cases = self.write("cases.jsonl", json.dumps({"id": "a", "state": {}}) + "\n")
        bad_cases = self.write("bad.jsonl", '{"id": 1}\n')
        for args in ((good, noul, cases), (no_cutoff, no_cutoff, cases), (good, good, bad_cases)):
            with self.subTest(args):
                result = self.run_cli("--old", args[0], "--new", args[1], "--cases", args[2])
                self.assertEqual(result.returncode, 2)
                self.assertIn("jev-replay:", result.stderr)

    def test_unreachable_jev_lists_every_case_as_unavailable(self):
        good = self.write("good.json", json.dumps(version()))
        cases = self.write("cases.jsonl", "\n".join(json.dumps({"id": c, "state": {}}) for c in "ab") + "\n")
        result = self.run_cli("--old", good, "--new", good, "--cases", cases, "--limit", "1")
        self.assertEqual(result.returncode, 0, result.stderr)
        out = json.loads(result.stdout)
        self.assertEqual((out["cases"], out["compared"], out["flips"]), (1, 0, []))
        self.assertEqual({u["side"] for u in out["unavailable"]}, {"old", "new"})


if __name__ == "__main__":
    unittest.main()
