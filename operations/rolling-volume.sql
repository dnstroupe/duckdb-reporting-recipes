-- Use a time interval so missing dates do not extend a three-day reporting window.
WITH activity(d,n) AS (VALUES (DATE '2026-11-01',2),(DATE '2026-11-02',3),(DATE '2026-11-07',4))
SELECT day(d),sum(n) OVER(ORDER BY d RANGE BETWEEN INTERVAL 2 DAYS PRECEDING AND CURRENT ROW)
FROM activity ORDER BY d;
