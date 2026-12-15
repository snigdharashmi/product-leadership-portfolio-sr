variable "network" { type = string }
resource "google_compute_firewall" "iap" {
  name = "iap-admin"
  network = var.network
  source_ranges = ["35.235.240.0/20"]
  target_tags = ["admin-vm"]
  allow {
    protocol = "tcp"
    ports = ["22"]
  }
}
resource "google_compute_security_policy" "edge" {
  name = "migration-edge"
  rule {
    priority = 2147483647
    action = "deny(403)"
    match {
      versioned_expr = "SRC_IPS_V1"
      config { src_ip_ranges = ["*"] }
    }
  }
}
output "policy" { value = google_compute_security_policy.edge.self_link }
