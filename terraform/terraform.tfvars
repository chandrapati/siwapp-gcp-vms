# GCP Siwapp Deployment Configuration

# REQUIRED: Your GCP Project ID
gcp_project_id = "gcp-cswsujitgcp-nprd-23971"

# General Settings
gcp_region = "us-central1"
gcp_zone   = "us-central1-a"
owner      = "sujichan"

# Network Configuration
network_cidr_block = "10.255.0.0/16"
subnet_cidr_block  = "10.255.1.0/24"
firewall_source_ranges = ["0.0.0.0/1"]

# SSH Configuration
ssh_public_key_path  = "../siwapp-key.pub"
ssh_private_key_path = "../siwapp-key"
ssh_username         = "siwapp"

# VM Configuration
machine_type      = "e2-medium"
boot_disk_size_gb = 50
boot_disk_type    = "pd-balanced"

# Cost Optimization
enable_preemptible = false
