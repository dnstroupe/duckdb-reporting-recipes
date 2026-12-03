-- Return every team sharing the highest workload in each region.
WITH teams(region,team,n) AS (VALUES ('east','a',8),('east','b',8),('east','c',4),('west','d',3))
SELECT region,team FROM teams QUALIFY dense_rank() OVER(PARTITION BY region ORDER BY n DESC)=1 ORDER BY region,team;
