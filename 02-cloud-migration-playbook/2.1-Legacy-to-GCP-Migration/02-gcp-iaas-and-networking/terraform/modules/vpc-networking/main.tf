variable "name" { type = string }
variable "prefix" { type = string }
resource "google_compute_network" "vpc" {
  name = var.name
  auto_create_subnetworks = false
}
resource "google_compute_subnetwork" "apps" {
  name = var.name
  region = "asia-south1"
  network = google_compute_network.vpc.id
  ip_cidr_range = "${var.prefix}.0.0/20"
  private_ip_google_access = true
  secondary_ip_range {
    range_name = "pods"
    ip_cidr_range = "${var.prefix}.32.0/19"
  }
  secondary_ip_range {
    range_name = "services"
    ip_cidr_range = "${var.prefix}.64.0/22"
  }
}
output "id" { value = google_compute_network.vpc.id }
output "subnet" { value = google_compute_subnetwork.apps.id }
