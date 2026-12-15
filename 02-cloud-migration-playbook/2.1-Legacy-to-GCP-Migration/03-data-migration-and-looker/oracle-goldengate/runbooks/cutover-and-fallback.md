# Cutover decision

1. Operations pauses writers and drains queued jobs. Record final source SCN and UTC time.
2. DBA confirms apply reached the final transaction, no discarded rows and exact per-day totals plus key comparison. Zero seconds of reported lag alone is insufficient.
3. If checks fail or 15 minutes elapse before approval, keep target read-only and resume source jobs. Record decision and checkpoints.
4. With business approval, switch readers, run smoke tests, then enable a single target writer. Keep source fenced.
5. After any target write, pause both sides on failure. Capture target deltas and reconcile them against the source under DBA review before authorising a return. Without proven reverse replay, recover forward.
