import json
from pathlib import Path
import subprocess
import sys
import tempfile
import unittest

ROOT = Path(__file__).resolve().parent.parent
TYPST = sys.argv.pop(1) if len(sys.argv) > 1 else "typst"


def run(*args):
    return subprocess.run(
        [TYPST, *map(str, args)], cwd=ROOT, text=True, encoding="utf-8",
        capture_output=True, timeout=30,
    )


class GridSequenceTest(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        result = run("eval", "--root", ".", "query(<entry>).map(it => it.value)", "--in", "test/cases.typ")
        if result.returncode:
            raise RuntimeError(result.stderr)
        cls.entries = json.loads(result.stdout)

    def group(self, selected):
        return {item["id"]: item["n"] for item in self.entries if item["group"] == selected}

    def test_control_reproduces_context_order(self):
        self.assertEqual(self.group("control"), {"A": 2, "B": 1, "C": 3})

    def test_rowspan_follows_source_order(self):
        self.assertEqual(self.group("rowspan"), {"A": 1, "B": 2, "C": 3})

    def test_colspan_and_nonnumbered_header(self):
        self.assertEqual(self.group("colspan"), {"A": 7, "B": 8})

    def test_numbering_is_local_to_each_grid(self):
        self.assertEqual(self.group("independent"), {"A": 1})

    def test_table_control_reproduces_context_order(self):
        self.assertEqual(self.group("table-control"), {"A": 2, "B": 1, "C": 3})

    def test_table_rowspan_follows_source_order(self):
        self.assertEqual(self.group("table-rowspan"), {"A": 1, "B": 2, "C": 3})

    def test_table_skip_header_and_custom_start(self):
        self.assertEqual(self.group("table-header"), {"A": 5, "B": 6})

    def test_documented_entry_point_compiles_with_default_labels(self):
        with tempfile.TemporaryDirectory(dir=ROOT / ".qa") as temp:
            output = Path(temp, "example.pdf")
            result = run("compile", "example.typ", output)
            self.assertEqual(result.returncode, 0, result.stderr)
            self.assertTrue(output.read_bytes().startswith(b"%PDF-"))


if __name__ == "__main__":
    (ROOT / ".qa").mkdir(exist_ok=True)
    unittest.main()
