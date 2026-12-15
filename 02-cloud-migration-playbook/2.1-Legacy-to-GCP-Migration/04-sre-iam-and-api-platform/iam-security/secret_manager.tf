resource "google_secret_manager_secret" "password" {
  project = var.project
  secret_id = "gg-password"
  replication {
    auto {}
  }
}
resource "google_secret_manager_secret_iam_member" "access" {
  project = var.project
  secret_id = google_secret_manager_secret.password.secret_id
  role = "roles/secretmanager.secretAccessor"
  member = "serviceAccount:${var.worker_email}"
}
