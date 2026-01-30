# create_network.tf
# VPC Network configuration

resource "google_compute_network" "vpc" {
  name                    = "siwapp-network"
  auto_create_subnetworks = false

  depends_on = [google_project_service.compute]
}
