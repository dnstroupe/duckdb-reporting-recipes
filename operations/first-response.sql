-- Discard events before a request opened and retain requests awaiting a response.
WITH requests(id,opened) AS (VALUES (1,10),(2,20)), replies(id,t) AS (VALUES (1,8),(1,15),(1,17))
SELECT r.id,min(t)-opened AS wait_minutes FROM requests r LEFT JOIN replies p
ON r.id=p.id AND p.t>=r.opened GROUP BY r.id,opened ORDER BY r.id;
