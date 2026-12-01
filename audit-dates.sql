-- Keep missing and invalid dates visible when checking an import.
WITH imported(raw_date) AS (
    VALUES ('2024-02-29'), ('2023-02-29'), ('  '), (NULL), (' 2026-12-01 ')
), normalized AS (
    SELECT nullif(trim(raw_date), '') AS value FROM imported
), classified AS (
    SELECT CASE
        WHEN value IS NULL THEN 'missing'
        WHEN try_cast(value AS DATE) IS NULL THEN 'invalid'
        ELSE 'valid'
    END AS date_status
    FROM normalized
)
SELECT date_status, count(*) AS rows_read
FROM classified
GROUP BY date_status
ORDER BY date_status;
