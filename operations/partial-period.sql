-- Compare months at the same day cutoff so a partial month is compared fairly.
WITH activity(d,n) AS (VALUES (DATE '2026-10-01',2),(DATE '2026-10-20',50),(DATE '2026-11-02',3))
SELECT month(d),sum(n) FROM activity WHERE day(d)<=10 GROUP BY month(d) ORDER BY month(d);
