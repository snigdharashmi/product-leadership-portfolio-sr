import sys, unittest
from pathlib import Path
from unittest.mock import patch

base = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(base / "rag-engine"))
from gemini_qa_chain import build, answer


class Grounding(unittest.TestCase):
    @patch.dict("os.environ", {"VERTEX_MODEL": ""})
    def test_evidence(self):
        index = build(base.parent / "samples/inputs")
        self.assertIn("MIG-17", answer("replication lag", index))
        self.assertEqual(answer("astronomy", index), "Insufficient evidence.")
