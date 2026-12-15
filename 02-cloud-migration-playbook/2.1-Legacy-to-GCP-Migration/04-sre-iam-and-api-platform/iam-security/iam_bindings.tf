variable "project" { type = string }
variable "reader_email" { type = string }
variable "worker_email" { type = string }
resource "google_project_iam_member" "query" {
  project = var.project
  role = "roles/bigquery.jobUser"
  member = "serviceAccount:${var.reader_email}"
}
resource "google_bigquery_dataset_iam_member" "read" {
  project = var.project
  dataset_id = "migration"
  role = "roles/bigquery.dataViewer"
  member = "serviceAccount:${var.reader_email}"
}
