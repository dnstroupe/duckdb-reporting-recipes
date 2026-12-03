-- Find expected team and period pairs that never arrived, even if received rows contain duplicates.
WITH expected(team,period) AS (VALUES ('A',1),('A',2),('B',1),('B',2)),
received(team,period) AS (VALUES ('A',1),('A',1),('B',2))
SELECT * FROM expected ANTI JOIN received USING(team,period) ORDER BY team,period;
