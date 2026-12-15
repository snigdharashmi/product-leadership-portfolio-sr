view: migration_kpis {
  sql_table_name: `migration.daily_kpis` ;;
  dimension: run_date { type: date sql: ${TABLE}.run_date ;; }
  dimension: wave { type: string sql: ${TABLE}.wave ;; }
  measure: checked { type: sum sql: ${TABLE}.checked ;; }
  measure: matched { type: sum sql: ${TABLE}.matched ;; }
  measure: match_rate {
    type: number
    sql: SAFE_DIVIDE(${matched}, ${checked}) ;;
    value_format_name: percent_2
  }
}
