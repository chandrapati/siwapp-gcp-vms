# create_firewall.tf
# Firewall rules configuration

# Allow all inbound from 0.0.0.0/1
resource "google_compute_firewall" "allow_all_inbound" {
  name    = "siwapp-allow-all-inbound"
  network = google_compute_network.vpc.name

  allow {
    protocol = "all"
  }

  source_ranges = var.firewall_source_ranges
  target_tags   = ["siwapp"]

  description = "Allow all inbound traffic from ${join(", ", var.firewall_source_ranges)}"
}

# Allow all outbound (default is allow, but explicit for clarity)
resource "google_compute_firewall" "allow_all_outbound" {
  name      = "siwapp-allow-all-outbound"
  network   = google_compute_network.vpc.name
  direction = "EGRESS"

  allow {
    protocol = "all"
  }

  destination_ranges = ["0.0.0.0/0"]
  target_tags        = ["siwapp"]

  description = "Allow all outbound traffic"
}

# Allow SSH from IAP (for Cloud Console SSH)
resource "google_compute_firewall" "allow_iap_ssh" {
  name    = "siwapp-allow-iap-ssh"
  network = google_compute_network.vpc.name

  allow {
    protocol = "tcp"
    ports    = ["22"]
  }

  source_ranges = ["35.235.240.0/20"]
  target_tags   = ["siwapp"]

  description = "Allow SSH from Identity-Aware Proxy"
}
