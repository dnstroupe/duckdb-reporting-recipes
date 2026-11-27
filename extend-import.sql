-- A self-contained stand-in for FROM read_csv_auto('raw_address.csv').
WITH imported(address) AS (VALUES ('10 Main St'), ('21 Pine St'))
SELECT *, NULL::VARCHAR AS rule, NULL::INTEGER AS district
FROM imported;
