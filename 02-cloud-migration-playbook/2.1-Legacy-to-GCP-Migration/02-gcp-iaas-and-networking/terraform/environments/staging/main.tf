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
  name = "migration-staging"
  prefix = "10.20"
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
