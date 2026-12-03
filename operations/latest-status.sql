-- Use the sequence number to resolve updates recorded at the same time.
WITH events(id, ts, seq, status) AS (
    VALUES (1, TIME '11:00', 2, 'closed'), (1,TIME '11:00',1,'open'), (2,TIME '09:00',1,'new')
)
SELECT id,status FROM events QUALIFY row_number() OVER (PARTITION BY id ORDER BY ts DESC, seq DESC)=1
ORDER BY id;
