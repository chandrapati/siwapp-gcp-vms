# main.tf
# Main configuration file for GCP Siwapp deployment

# Generate random string for unique names
resource "random_string" "suffix" {
  length  = 8
  special = false
  upper   = false
}

# Enable required APIs
resource "google_project_service" "compute" {
  service            = "compute.googleapis.com"
  disable_on_destroy = false
}

resource "google_project_service" "oslogin" {
  service            = "oslogin.googleapis.com"
  disable_on_destroy = false
}
