-- Use discrete percentiles to report observed service durations in a small sample.
WITH elapsed(hours) AS (VALUES (1),(2),(3),(4),(30),(NULL))
SELECT count(hours),quantile_disc(hours,0.5),quantile_disc(hours,0.9) FROM elapsed;
