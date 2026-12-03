-- Combine team counts before calculating a percentage so different team sizes receive the correct weight.
WITH teams(done,total) AS (VALUES (1,1),(1,9),(0,0))
SELECT round(100.0*sum(done)/nullif(sum(total),0),1) AS pct FROM teams;
