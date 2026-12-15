# AEM 6.5 to AEM as a Cloud Service

Illustrative multisite release with Smartling translation and Akamai delivery. Start with one language pair and one site. Keep the existing origin available through hypercare.

1. Record findings from the actual BPA report in [assessment](bpa.csv). Sample rows illustrate disposition.
2. Complete [code changes](modernization.md) and rehearse [content migration](content-migration.md).
3. Compare exported inventories using python compare.py source.csv target.csv. The supplied pair is a passing synthetic fixture. Hash the same canonical fields on both sides.
4. Rehearse [integration checks](integration-tests.csv) and follow the [release decision](cutover.md).
