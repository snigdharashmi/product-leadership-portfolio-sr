variable "subnet" { type = string }
resource "google_compute_instance" "admin" {
  name = "migration-admin"
  zone = "asia-south1-a"
  machine_type = "e2-small"
  tags = ["admin-vm"]
  metadata = { enable-oslogin = "TRUE" }
  boot_disk {
    initialize_params { image = "debian-cloud/debian-12" }
  }
  network_interface { subnetwork = var.subnet }
}
