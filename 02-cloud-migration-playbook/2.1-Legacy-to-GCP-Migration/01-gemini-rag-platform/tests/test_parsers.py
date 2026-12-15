import unittest, sys
from pathlib import Path

base = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(base / "ingestion-pipeline"))
from connectors.jira_extractor import parse
from verification.dlp_sanitizer import sanitize
from chunker_and_embedder import chunks


class Parsers(unittest.TestCase):
    def test_export(self):
        self.assertEqual(
            next(parse(base.parent / "samples/inputs/sample_jira_export.json"))[0],
            "MIG-17",
        )

    def test_mask(self):
        self.assertEqual(sanitize("a@example.org 1234567890"), "[EMAIL] [NUMBER]")

    def test_overlap(self):
        self.assertEqual(list(chunks("a b c d", 3, 1)), ["a b c", "c d"])
