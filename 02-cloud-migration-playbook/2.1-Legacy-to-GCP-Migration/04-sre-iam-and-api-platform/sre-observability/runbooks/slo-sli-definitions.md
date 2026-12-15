# Service objectives | proposed

|Service|Good event|Window and target|
|---|---|---|
|Replication|Minute with fresh heartbeat and lag at most 60 s|99.9% over 30 days|
|API|Eligible request returning 2xx or 3xx within 1 second|99.5% over 28 days|
|Reporting|Reconciled report signed by 06:30 IST|All scheduled business days|

Count missing replication minutes as bad. A 30-day window permits 43 whole bad minutes. Exclude invalid client requests from the API denominator. Report zero traffic as unknown. Freeze elective changes on budget exhaustion.
