-- Use average ranks for ties and remove incomplete pairs before ranking.
WITH observations(x, y) AS (
    VALUES (1, 4), (2, 2), (2, 3), (4, 1), (5, NULL)
), ranks AS (
    SELECT
        rank() OVER (ORDER BY x) + (count(*) OVER (PARTITION BY x) - 1) / 2.0 AS rx,
        rank() OVER (ORDER BY y) + (count(*) OVER (PARTITION BY y) - 1) / 2.0 AS ry
    FROM observations
    WHERE x IS NOT NULL AND y IS NOT NULL
)
SELECT corr(rx, ry) AS spearman_rho FROM ranks;
