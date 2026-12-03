-- Compare consecutive owners and ignore repeated updates from the same owner.
WITH events(id,seq,owner) AS (VALUES (1,1,'A'),(1,2,'A'),(1,3,'B'),(2,1,'C')),
history AS (SELECT *,lag(owner) OVER (PARTITION BY id ORDER BY seq) AS previous FROM events)
SELECT id,count(*) FILTER (WHERE previous IS NOT NULL AND previous<>owner) AS handoffs
FROM history GROUP BY id ORDER BY id;
