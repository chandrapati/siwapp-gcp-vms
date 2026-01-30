# Siwapp GCP Deployment - Configuration Guide

Complete reference for all configuration options.

---

## Configuration Files

- **variables.tf** - Defines all variables (don't edit)
- **terraform.tfvars** - Your custom values (edit this)

---

## General Settings

**gcp_project_id** - GCP Project ID (REQUIRED)  
**gcp_region** - GCP region (default: "us-central1")  
**gcp_zone** - GCP zone (default: "us-central1-a")  
**owner** - Owner for labeling (default: "sujichan")

---

## Network Settings

**network_cidr_block** - VPC CIDR (default: "10.255.0.0/16")  
**subnet_cidr_block** - Subnet CIDR (default: "10.255.1.0/24")  
**firewall_source_ranges** - Allowed CIDR (default: ["0.0.0.0/1"])

---

## VM Settings

**machine_type** - VM machine type (default: "e2-medium")  
**boot_disk_size_gb** - Disk size (default: 50)  
**boot_disk_type** - Disk type (default: "pd-balanced")  
**enable_preemptible** - Use preemptible VMs (default: false)

Machine Type Options:
- e2-micro: 0.25-2 vCPU, 1GB (~$6/month)
- e2-small: 0.5-2 vCPU, 2GB (~$13/month)
- e2-medium: 1-2 vCPU, 4GB (~$25/month)
- e2-standard-2: 2 vCPU, 8GB (~$50/month)

---

## SSH Settings

**ssh_public_key_path** - SSH public key path  
**ssh_private_key_path** - SSH private key path  
**ssh_username** - SSH username (default: "siwapp")

---

## Environment Examples

### Development (~$100/month)
```
machine_type = "e2-small"
boot_disk_type = "pd-standard"
firewall_source_ranges = ["0.0.0.0/1"]
```

### Production (~$240/month)
```
machine_type = "e2-medium"
boot_disk_type = "pd-balanced"
firewall_source_ranges = ["YOUR_IP/24"]
```

### Ultra Low Cost (~$40/month)
```
machine_type = "e2-medium"
enable_preemptible = true
```

---

See README.md for complete documentation.
