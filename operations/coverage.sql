-- Separate a measured zero from a missing observation in the reporting denominator.
WITH observations(v) AS (VALUES (0),(10),(NULL),(NULL))
SELECT count(*) AS expected,count(v) AS measured,avg(v) AS measured_average,
       100.0*count(v)/count(*) AS coverage_pct FROM observations;
