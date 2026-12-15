# Consistent load rehearsal

Confirm supported Oracle and PostgreSQL versions, capture privileges, key logging and trail capacity. Configure credential aliases and encrypted private transport. Register EXTORD on lt, PMPORD reading lt and REPORD reading rt. Keep apply stopped.

Start capture before recording snapshot SCN S. Export orders consistently at S, convert numeric and timestamp fields, and load the empty target. Compare counts, distinct IDs, sums and sampled hashes at S. Rebuild on failure.

Start apply strictly after S using the version-supported instantiation procedure. Verify transactions spanning S appear once. Record first and last applied checkpoints and test restart before [cutover](cutover-and-fallback.md).
