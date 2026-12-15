CREATE SCHEMA IF NOT EXISTS migration;
CREATE TABLE IF NOT EXISTS migration.audit (
  run_date DATE NOT NULL, wave STRING NOT NULL, order_id INT64 NOT NULL,
  matched BOOL NOT NULL, observed_at TIMESTAMP NOT NULL
) PARTITION BY run_date;
CREATE OR REPLACE VIEW migration.daily_kpis AS
WITH latest AS (
 SELECT * FROM migration.audit
 QUALIFY ROW_NUMBER() OVER (
 PARTITION BY run_date,wave,order_id ORDER BY observed_at DESC,matched ASC)=1
)
SELECT run_date,wave,COUNT(*) AS checked,COUNTIF(matched) AS matched,
 SAFE_DIVIDE(COUNTIF(matched),COUNT(*)) AS match_rate
FROM latest GROUP BY run_date,wave;
