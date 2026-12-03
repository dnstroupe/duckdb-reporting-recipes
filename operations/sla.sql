-- Keep open and missing-deadline records visible when classifying completed work.
WITH cases(id,due,finished) AS (VALUES (1,5,5),(2,5,6),(3,5,NULL),(4,NULL,7))
SELECT id, CASE WHEN due IS NULL THEN 'unknown' WHEN finished IS NULL THEN 'open'
    WHEN finished <= due THEN 'on time' ELSE 'late' END AS outcome FROM cases ORDER BY id;
