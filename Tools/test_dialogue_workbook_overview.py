import sys
import unittest
from pathlib import Path

HERE = Path(__file__).resolve().parent
if str(HERE) not in sys.path:
    sys.path.insert(0, str(HERE))

try:
    import dialogue_workbook as dw
except SystemExit:  # openpyxl is not installed in this interpreter
    dw = None


@unittest.skipIf(dw is None, "dialogue_workbook needs openpyxl")
class OverviewGeneratorTests(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.doc = dw.read_source(dw.DEFAULT_SOURCE)
        cls.text = dw.render_overview(cls.doc.openings, cls.doc.choices)

    def test_overview_distinguishes_required_and_optional_answers(self):
        self.assertNotIn("all available answers must be chosen", self.text)
        self.assertIn("all required answers must be chosen", self.text)
        self.assertIn("3 required, 1 optional", self.text)
        self.assertIn("#### 4. Stay silent. (optional)", self.text)
        self.assertIn("*Tier rule: one answer ends this tier.*", self.text)

    def test_every_negative_affection_choice_is_marked_optional(self):
        optional_headings = [
            line for line in self.text.splitlines()
            if line.startswith("#### ") and line.endswith("(optional)")
        ]
        negative = [c for c in self.doc.choices if c.affection < 0]
        self.assertEqual(len(negative), 10)
        self.assertEqual(len(optional_headings), len(negative))
        for c in negative:
            self.assertIn("#### " + str(c.number) + ". " + c.text + " (optional)", self.text)

    def test_committed_overview_matches_the_generator(self):
        committed = dw.DEFAULT_OVERVIEW.read_text(encoding="utf-8")
        self.assertEqual(committed.replace("\r\n", "\n"), self.text)


if __name__ == "__main__":
    unittest.main()
