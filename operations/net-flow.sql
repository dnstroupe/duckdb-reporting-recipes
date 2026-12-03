-- Count intake and closure events independently, including requests opened and closed the same day.
WITH items(started,ended) AS (VALUES (1,2),(2,2),(2,NULL)),
events AS (SELECT started AS d,1 AS delta FROM items UNION ALL SELECT ended,-1 FROM items WHERE ended IS NOT NULL)
SELECT d,count(*) FILTER(WHERE delta=1),count(*) FILTER(WHERE delta=-1),sum(delta)
FROM events GROUP BY d ORDER BY d;
