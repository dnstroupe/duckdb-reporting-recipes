-- Look up the most recent target using an as-of join; keep observations before the first target.
WITH measurements(team,d) AS (VALUES ('A',1),('A',4),('A',7)),
targets(team,start_day,target) AS (VALUES ('A',2,80),('A',6,90))
SELECT m.d,t.target FROM measurements m ASOF LEFT JOIN targets t
ON m.team=t.team AND m.d>=t.start_day ORDER BY m.d;
