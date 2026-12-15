# Replication incident

When lag exceeds 60 seconds for five minutes, the on-call engineer pauses cutover, records timestamps and checks telemetry freshness. Compare extract, pump and apply checkpoints. If extract stalls, involve the source DBA. If only apply stalls, inspect target locks and rejected transactions. Preserve trails and avoid skipping records.

Notify operations every 15 minutes. Resume after ten minutes below 30 seconds, a fresh heartbeat and exact reconciliation. Attach the incident timeline and assign a prevention action.
