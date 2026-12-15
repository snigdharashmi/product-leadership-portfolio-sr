# Wave 1 assessment | illustrative baseline

The operations team needs the morning order report before 06:30 IST. A nightly Oracle export currently blocks reporting until the load completes. First move the read model and keep Oracle authoritative during comparison. Defer write traffic until two clean runs and a timed restore.

|Asset|Disposition|Acceptance evidence|
|---|---|---|
|Oracle orders|Replicate to PostgreSQL|Compare keys, counts and amounts by day at the same watermark|
|Batch report|Rebuild in BigQuery and Looker|Owner signs off two consecutive reports|
|PDF operating manuals|Store in versioned GCS|Compare manifest hashes and validate access|
|Knowledge search|Pilot with synthetic exports|Reject unrelated questions and cite a source|

Before estimating production capacity, collect 14 days of peak redo volume, network throughput, query latency and document sizes. Confirm licensing and recovery objectives with the sponsor. See [RAID](raid-log.csv) and [batch windows](dependency-maps/batch-schedule-matrix.csv).
