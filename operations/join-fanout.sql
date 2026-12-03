-- Aggregate child costs before joining to requests so the request budget is counted once.
WITH requests(id,budget) AS (VALUES (1,100),(2,50)), costs(id,cost) AS (VALUES (1,20),(1,30)),
by_request AS (SELECT id,sum(cost) AS spent FROM costs GROUP BY id)
SELECT sum(budget),sum(coalesce(spent,0)) FROM requests LEFT JOIN by_request USING(id);
