-- Count transitions out of closed status without counting repeated open events.
WITH events(id,seq,s) AS (VALUES (1,1,'open'),(1,2,'closed'),(1,3,'open'),(1,4,'open'),(2,1,'open')),
states AS (SELECT *,lag(s) OVER(PARTITION BY id ORDER BY seq) AS prev FROM events)
SELECT id,count(*) FILTER(WHERE prev='closed' AND s='open') FROM states GROUP BY id ORDER BY id;
