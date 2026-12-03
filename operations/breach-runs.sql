-- Group adjacent failing daily readings. A missing day breaks a streak.
WITH samples(d,reading) AS (VALUES (1,81),(2,85),(3,70),(4,84),(6,90)),
breaches AS (SELECT d,d-row_number() OVER (ORDER BY d) AS grp FROM samples WHERE reading>80)
SELECT min(d),max(d),count(*) FROM breaches GROUP BY grp ORDER BY min(d);
