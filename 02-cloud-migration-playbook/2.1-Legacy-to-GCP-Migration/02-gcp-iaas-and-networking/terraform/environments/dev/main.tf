terraform {
  required_providers {
    google = { source = "hashicorp/google", version = "~> 6.0" }
  }
}
variable "project" { type = string }
provider "google" {
  project = var.project
  region = "asia-south1"
}
module "network" {
  source = "../../modules/vpc-networking"
  name = "migration-dev"
  prefix = "10.10"
}
module "edge" {
  source = "../../modules/firewall-and-armor"
  network = module.network.id
}
module "vm" {
  source = "../../modules/compute-instances"
  subnet = module.network.subnet
}
module "cluster" {
  source = "../../modules/gke-app-platform"
  network = module.network.id
  subnet = module.network.subnet
}
