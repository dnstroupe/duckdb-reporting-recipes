-- Count items still open at the end of each day. A closure on the reporting date removes that item.
WITH items(opened, closed) AS (
    VALUES (DATE '2026-11-01', DATE '2026-11-02'), (DATE '2026-11-02', NULL)
), days AS (SELECT d::DATE AS d FROM generate_series(DATE '2026-11-01', DATE '2026-11-03', INTERVAL 1 DAY) t(d))
SELECT day(d), count(opened) FROM days LEFT JOIN items ON opened <= d AND (closed > d OR closed IS NULL)
GROUP BY d ORDER BY d;
