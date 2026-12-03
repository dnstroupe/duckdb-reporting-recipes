-- Flag different raw labels that collapse to one normalized identifier before joining datasets.
WITH labels(raw) AS (VALUES (' A01'),('a01'),('B02'),('B02'))
SELECT lower(trim(raw)) AS normalized,count(DISTINCT raw) AS variants
FROM labels GROUP BY normalized HAVING count(DISTINCT raw)>1 ORDER BY normalized;
