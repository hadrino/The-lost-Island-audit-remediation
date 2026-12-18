"""Tests for the read-only documentation validator."""

import csv
import hashlib
import tempfile
import unittest
import zipfile
from pathlib import Path
from unittest.mock import patch

from validate_documentation import check_collections, direct_room_edges, document_text, validate, without_comments


class ValidatorTests(unittest.TestCase):
    def test_supporting_tables_detect_mismatch(self):
        with tempfile.TemporaryDirectory() as temp:
            root = Path(temp)
            (root / "rows.csv").write_text("id\na\n", encoding="utf-8")
            (root / "rows.json").write_text('[{"id": "b"}]', encoding="utf-8")
            findings = []
            def report(level, code, message):
                findings.append((level, code, message))
            check_collections(root, {"table_pairs": [
                {"csv": "rows.csv", "json": "rows.json", "keys": ["id"]}
            ]}, {}, {}, report)
            self.assertEqual(findings[0][1], "TABLE_MISMATCH")

    def test_room_edges_include_plural_and_below(self):
        source = ("The Cove is below the Cliff.\nThe Tidepools are south of the Beach.\n"
                  "The Ruins are east of the Shrine.")
        self.assertEqual(direct_room_edges(source), {
            ("cove", "below", "cliff"), ("tidepools", "south", "beach"),
            ("ruins", "east", "shrine")
        })

    def test_inform_comments_preserve_lines_and_strings(self):
        source = 'A room. [comment [nested]\ntext]\n"The [name] stays."'
        masked = without_comments(source)
        self.assertEqual(source.count("\n"), masked.count("\n"))
        self.assertNotIn("nested", masked)
        self.assertIn('"The [name] stays."', masked)

    def test_docx_text_includes_split_runs(self):
        with tempfile.TemporaryDirectory() as temp:
            path = Path(temp) / "sample.docx"
            xml = ('<w:document xmlns:w="http://schemas.openxmlformats.org/wordprocessingml/2006/main">'
                   '<w:body><w:p><w:r><w:t>Two </w:t></w:r><w:r><w:t>runs</w:t></w:r>'
                   '</w:p><w:p><w:r><w:t>Next</w:t></w:r></w:p></w:body></w:document>')
            with zipfile.ZipFile(path, "w") as archive:
                archive.writestr("word/document.xml", xml)
            self.assertEqual(document_text(path), "Two runs\nNext")

    def test_inventory_and_claim_findings(self):
        with tempfile.TemporaryDirectory() as temp:
            root = Path(temp)
            (root / "Assets/Portraits").mkdir(parents=True)
            (root / "Assets/Backgrounds").mkdir(parents=True)
            image = root / "Assets/Portraits/a.png"
            image.write_bytes(b"changed")
            (root / "Assets/Backgrounds/new.jpg").write_bytes(b"new")
            (root / "story.ni").write_text("The Beach is a room.", encoding="utf-8")
            (root / "report.md").write_text("Plików graficznych: **1**", encoding="utf-8")
            (root / "claim.md").write_text("Count 1", encoding="utf-8")
            with (root / "inventory.csv").open("w", encoding="utf-8", newline="") as stream:
                writer = csv.DictWriter(stream, fieldnames=["source_directory", "file_name", "sha256"])
                writer.writeheader()
                writer.writerow({"source_directory": "Portraits", "file_name": "a.png",
                                 "sha256": hashlib.sha256(b"old").hexdigest()})
            config = {
                "source": "story.ni", "asset_roots": ["Assets/Portraits", "Assets/Backgrounds"],
                "inventory": "inventory.csv", "inventory_report": "report.md",
                "markdown_roots": [], "claims": [
                    {"document": "claim.md", "pattern": r"Count (\d+)",
                     "metric": "images.total", "severity": "ERROR"}]
            }
            with patch("validate_documentation.git", return_value="example"):
                metrics, findings = validate(root, config)
            codes = {item["code"] for item in findings}
            self.assertEqual(metrics["images.total"], 2)
            self.assertTrue({"ASSET_HASH_CHANGED", "INVENTORY_NEW", "REPORT_STALE", "CLAIM_MISMATCH"} <= codes)


if __name__ == "__main__":
    unittest.main()
