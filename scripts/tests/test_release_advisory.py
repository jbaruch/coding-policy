"""Advisory replies never become new work or merge prerequisites."""

import unittest


class ReleaseAdvisoryTest(unittest.TestCase):
    def test_release_advisory_contract(self):
        from pathlib import Path
        root = Path(__file__).resolve().parents[2] / "skills"
        release = "\n".join((root / path).read_text() for path in ("release/SKILL.md", "release/references/step-6-feedback.md", "release/references/step-7-delivery.md"))
        mechanics = (root / "release/references/SCRIPTING.md").read_text()
        rules = root.parent / "rules"
        boy_scout = (rules / "boy-scout.md").read_text()
        severity = (rules / "review-severity.md").read_text()
        self.assertIn("Unrelated findings do not expand the task or hold delivery", boy_scout)
        self.assertIn("rules/review-severity.md", boy_scout)
        assert "Advisory → note it directly in the existing review conversation" in severity
        assert "Advisory replies are optional" in release
        assert "outside merge prerequisites" in release
        assert "outside the merge predicate" in release and "outside the merge predicate" in mechanics
        assert "Every inline comment must also be read" in release
        for content in (release, mechanics, boy_scout):
            for contradiction in ("Reply on EVERY thread", "every thread has a reply",
                                  "no review thread is unresolved", "existing follow-up references"):
                assert contradiction not in content, contradiction


if __name__ == "__main__":
    unittest.main()
