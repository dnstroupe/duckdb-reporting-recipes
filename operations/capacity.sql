-- Include unscheduled teams and count only positive excess demand.
WITH capacity(team,slots) AS (VALUES ('a',4),('b',3)), demand(team,n) AS (VALUES ('a',6),('c',2))
SELECT team,greatest(coalesce(n,0)-coalesce(slots,0),0) AS excess
FROM capacity FULL JOIN demand USING(team) ORDER BY team;
