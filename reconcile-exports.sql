-- Compare exports as collections of rows, retaining duplicate counts.
WITH before_export(id, status) AS (
    VALUES (1, 'open'), (1, 'open'), (2, NULL), (3, 'waiting')
), after_export(id, status) AS (
    VALUES (1, 'open'), (2, NULL), (3, 'closed')
), removed AS (
    SELECT * FROM before_export EXCEPT ALL SELECT * FROM after_export
), added AS (
    SELECT * FROM after_export EXCEPT ALL SELECT * FROM before_export
)
SELECT 'removed' AS change, * FROM removed
UNION ALL
SELECT 'added' AS change, * FROM added
ORDER BY id, change;
