# create_subnet.tf
# Subnet configuration

resource "google_compute_subnetwork" "subnet" {
  name          = "siwapp-subnet"
  ip_cidr_range = var.subnet_cidr_block
  region        = var.gcp_region
  network       = google_compute_network.vpc.id
}
