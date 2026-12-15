variable "network" { type = string }
variable "subnet" { type = string }
resource "google_container_cluster" "apps" {
  name = "migration-apps"
  location = "asia-south1"
  enable_autopilot = true
  network = var.network
  subnetwork = var.subnet
  ip_allocation_policy {
    cluster_secondary_range_name = "pods"
    services_secondary_range_name = "services"
  }
  private_cluster_config {
    enable_private_nodes = true
    enable_private_endpoint = true
    master_ipv4_cidr_block = "172.20.0.0/28"
  }
}
