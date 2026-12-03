# Operational reporting examples

Each query runs independently on fictional records. Time offsets and counts are illustrative.

| Question | What the query checks |
|---|---|
| [End-of-day backlog](backlog.sql) | Count items still open at the end of each day. A closure on the reporting date removes that item. |
| [Latest status per request](latest-status.sql) | Use the sequence number to resolve updates recorded at the same time. |
| [Deadline outcomes](sla.sql) | Keep open and missing-deadline records visible when classifying completed work. |
| [Combined completion rate](weighted-rate.sql) | Combine team counts before calculating a percentage so different team sizes receive the correct weight. |
| [Actual owner changes](handoffs.sql) | Compare consecutive owners and ignore repeated updates from the same owner. |
| [Open request age bands](age-bands.sql) | Use nonoverlapping boundaries and expose a future creation date as a data error. |
| [Missing submissions](missing-periods.sql) | Find expected team and period pairs that never arrived, even if received rows contain duplicates. |
| [Target in effect on each date](effective-target.sql) | Look up the most recent target using an as-of join; keep observations before the first target. |
| [Consecutive threshold breaches](breach-runs.sql) | Group adjacent failing daily readings. A missing day breaks a streak. |
| [Prevent inflated request totals](join-fanout.sql) | Aggregate child costs before joining to requests so the request budget is counted once. |
| [First response delay](first-response.sql) | Discard events before a request opened and retain requests awaiting a response. |
| [Daily intake and closure balance](net-flow.sql) | Count intake and closure events independently, including requests opened and closed the same day. |
| [Reopened requests](reopenings.sql) | Count transitions out of closed status without counting repeated open events. |
| [Workload leaders including ties](tied-leaders.sql) | Return every team sharing the highest workload in each region. |
| [Measurement coverage](coverage.sql) | Separate a measured zero from a missing observation in the reporting denominator. |
| [Like-for-like month comparison](partial-period.sql) | Compare months at the same day cutoff so a partial month is compared fairly. |
| [Demand above available capacity](capacity.sql) | Include unscheduled teams and count only positive excess demand. |
| [Identifier normalization collisions](audit-identifiers.sql) | Flag different raw labels that collapse to one normalized identifier before joining datasets. |
| [Rolling calendar volume](rolling-volume.sql) | Use a time interval so missing dates do not extend a three-day reporting window. |
| [Median and tail turnaround](duration-percentiles.sql) | Use discrete percentiles to report observed service durations in a small sample. |
