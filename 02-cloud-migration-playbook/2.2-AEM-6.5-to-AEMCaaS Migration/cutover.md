# Release bridge | proposed thresholds

**T−24 h** — CDN lead saves the active Akamai property version and tests the new origin on staging with correct TLS, host headers and Adobe CDN routing. Localization exports open job IDs and pauses new submissions.

**T−2 h** — Freeze authoring, finish the delta and run manifest checks. Hold on missing assets, failed permissions, unresolved jobs or incomplete translation tests.

**T0** — Release manager records approval. Activate the tested property, purge changed URLs and check public, translated and authenticated journeys from two locations.

**Recovery** — Revert the property on any private cache leak, failed critical journey or 5xx rate over 1% for five minutes. Purge affected objects, verify the old origin and keep writes paused. Reconcile changed content and job IDs before reopening either author.

**T+24 h** — Review error rates and translation backlog. Obtain business signoff before ending hypercare.
