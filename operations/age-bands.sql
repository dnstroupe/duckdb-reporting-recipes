-- Use nonoverlapping boundaries and expose a future creation date as a data error.
WITH ages(days_open) AS (VALUES (-1),(0),(7),(8),(30),(31))
SELECT days_open, CASE WHEN days_open < 0 THEN 'invalid' WHEN days_open <= 7 THEN '0-7'
    WHEN days_open <= 30 THEN '8-30' ELSE '31+' END AS band FROM ages ORDER BY days_open;
