from pathlib import Path
import unittest
import json

import duckdb


ROOT = Path(__file__).resolve().parent


class ReportingRecipes(unittest.TestCase):
    def test_operational_examples(self):
        directory = ROOT / "operations"
        expected = json.loads((directory / "expected.json").read_text())
        self.assertEqual(set(expected), {p.stem for p in directory.glob("*.sql")})
        for name, rows in expected.items():
            with self.subTest(example=name), duckdb.connect() as connection:
                result = connection.execute((directory / f"{name}.sql").read_text()).fetchall()
                self.assertEqual([list(row) for row in result], rows)

    def test_reconcile_exports(self):
        with duckdb.connect() as connection:
            rows = connection.execute((ROOT / "reconcile-exports.sql").read_text()).fetchall()
        self.assertEqual(rows, [
            ("removed", 1, "open"),
            ("added", 3, "closed"),
            ("removed", 3, "waiting"),
        ])

    def test_date_audit(self):
        with duckdb.connect() as connection:
            rows = connection.execute((ROOT / "audit-dates.sql").read_text()).fetchall()
        self.assertEqual(rows, [("invalid", 1), ("missing", 2), ("valid", 2)])

    def test_spearman_with_ties(self):
        with duckdb.connect() as connection:
            rows = connection.execute((ROOT / "spearman.sql").read_text()).fetchall()
        self.assertEqual(len(rows), 1)
        self.assertAlmostEqual(rows[0][0], -0.9486832980505138)

    def test_import_preserves_addresses_and_types(self):
        with duckdb.connect() as connection:
            result = connection.execute((ROOT / "extend-import.sql").read_text())
            self.assertEqual(
                [(column[0], str(column[1])) for column in result.description],
                [("address", "VARCHAR"), ("rule", "VARCHAR"), ("district", "INTEGER")],
            )
            self.assertCountEqual(result.fetchall(), [
                ("10 Main St", None, None),
                ("21 Pine St", None, None),
            ])
