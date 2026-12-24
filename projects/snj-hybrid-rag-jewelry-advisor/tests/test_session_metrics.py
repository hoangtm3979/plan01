import sqlite3
import unittest
from pathlib import Path

class TestSessionMetrics(unittest.TestCase):
    def setUp(self):
        self.db = sqlite3.connect(":memory:")
        self.addCleanup(self.db.close)
        self.db.executescript((Path(__file__).resolve().parents[1] / "sql/session_metrics.sql").read_text())
        self.db.executemany("INSERT INTO commerce_event VALUES (?,?,?,?,?,?)", [
            ("1","s1","2026-01-01T00:00:00Z","view_item","p1",None),
            ("2","s1","2026-01-01T00:01:00Z","purchase",None,"t1"),
            ("3","s2","2026-01-01T00:00:00Z","search",None,None)])
    def test_session_rate(self):
        self.assertEqual(self.db.execute("SELECT sessions,purchase_sessions,purchase_session_rate FROM funnel_summary").fetchone(), (2,1,.5))
    def test_duplicate_purchase(self):
        with self.assertRaises(sqlite3.IntegrityError):
            self.db.execute("INSERT INTO commerce_event VALUES ('4','s2','2026-01-01T00:00:00Z','purchase',NULL,'t1')")

if __name__ == "__main__":
    unittest.main()
