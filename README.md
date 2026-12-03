# DuckDB reporting recipes

Runnable SQL examples for analysts working with survey scores and imported records. Each includes their own input rows.

| Example | Run in the DuckDB CLI | Expected result |
| --- | --- | --- |
| Audit imported date values | `.read audit-dates.sql` | 1 invalid, 2 missing, and 2 valid dates |
| Reconcile two exports, including duplicates | `.read reconcile-exports.sql` | One removed duplicate and both sides of a status change |
| Rank correlation with tied scores | `.read spearman.sql` | About −0.948683 for four complete pairs |
| Add typed fields during import | `.read extend-import.sql` | Two address rows with empty VARCHAR and INTEGER fields |

In the first example, the two tied x values both receive rank 2.5. Dropping the incomplete observation before assigning ranks keeps the two rankings on the same sample. Correlation requires variation in both rankings.

For a CSV import, replace the sample input in the second example with your file and use the projection in a CREATE TABLE AS SELECT statement. For an existing table, separate ALTER TABLE statements inside one transaction preserve the existing table definition.

Run the example checks with `python -m unittest test_recipes` in an environment with the DuckDB Python package installed.

## Operational reporting

[Browse 20 tested SQL examples](operations/README.md) for workload, timeliness, coverage, and report validation.
