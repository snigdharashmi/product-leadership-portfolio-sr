variable "bucket_name" { type = string }
resource "google_storage_bucket" "manuals" {
  name = var.bucket_name
  location = "ASIA-SOUTH1"
  uniform_bucket_level_access = true
  public_access_prevention = "enforced"
  versioning { enabled = true }
}
