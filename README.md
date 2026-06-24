# Siwapp on GCP VMs - Deployment Package

![Visitors](https://visitor-badge.laobi.icu/badge?page_id=chandrapati.siwapp-gcp-vms&left_text=visitors)

**Version:** 1.0  
**Cloud Provider:** Google Cloud Platform  
**Infrastructure:** 8 Compute Engine VMs  
**Last Updated:** 2026-01-30

---

## Overview

This package deploys Siwapp invoicing application on GCP using 8 Compute Engine VMs following the same architecture pattern as the AWS EC2 and Azure VM deployments.

### Architecture

```
┌─────────────────────────────────────────────┐
│              GCP VPC NETWORK                │
│           (10.255.0.0/16)                   │
│                                             │
│  ┌────────────────────────────────────┐    │
│  │         SUBNET                      │    │
│  │      (10.255.1.0/24)               │    │
│  │                                     │    │
│  │  DATABASE TIER:                     │    │
│  │  • DB Load Balancer (External IP)   │    │
│  │  • DB Server 1 (Lead, External IP)  │    │
│  │  • DB Server 2 (External IP)        │    │
│  │  • DB Server 3 (External IP)        │    │
│  │                                     │    │
│  │  APPLICATION TIER:                  │    │
│  │  • App Load Balancer (External IP)  │    │
│  │  • App Server 1 (External IP)       │    │
│  │  • App Server 2 (External IP)       │    │
│  │  • App Server 3 (External IP)       │    │
│  │                                     │    │
│  └────────────────────────────────────┘    │
│                                             │
│  Firewall Rules:                            │
│  • Inbound: 0.0.0.0/1 → ALL PORTS          │
│  • Outbound: ALL                            │
│                                             │
└─────────────────────────────────────────────┘
```

### Compute Instances (8 Total)

| Name | Role | Type | External IP | Ansible Group |
|------|------|------|-------------|---------------|
| siwapp-dblb | Database LB | e2-medium | Yes | vm_tag_db_lb |
| siwapp-db1 | DB Server (Lead) | e2-medium | Yes | vm_tag_db |
| siwapp-db2 | DB Server | e2-medium | Yes | vm_tag_db |
| siwapp-db3 | DB Server | e2-medium | Yes | vm_tag_db |
| siwapp-applb | Application LB | e2-medium | Yes | vm_tag_app_lb |
| siwapp-app1 | App Server | e2-medium | Yes | vm_tag_app |
| siwapp-app2 | App Server | e2-medium | Yes | vm_tag_app |
| siwapp-app3 | App Server | e2-medium | Yes | vm_tag_app |

---

## Features

✅ **8 Compute Instances** - Matching AWS/Azure deployment structure  
✅ **High Availability** - Multiple DB and App servers  
✅ **Load Balancing** - Dedicated LB VMs for DB and App tiers  
✅ **External IP Addresses** - All VMs accessible via SSH  
✅ **Network Security** - Firewall with CIDR 0.0.0.0/1  
✅ **Ansible Ready** - Tags for automated configuration  
✅ **Ubuntu 22.04 LTS** - Latest long-term support OS  
✅ **Cost Optimized** - Option for preemptible VMs (80% savings)

---

## Prerequisites

### Required Tools

1. **Terraform** (>= 1.3)
   ```bash
   wget https://releases.hashicorp.com/terraform/1.6.0/terraform_1.6.0_linux_amd64.zip
   unzip terraform_1.6.0_linux_amd64.zip
   sudo mv terraform /usr/local/bin/
   ```

2. **gcloud CLI** (Google Cloud SDK)
   ```bash
   curl https://sdk.cloud.google.com | bash
   exec -l $SHELL
   gcloud init
   ```

3. **SSH Key Pair**
   ```bash
   ssh-keygen -t rsa -b 4096 -f ./siwapp-key -C "siwapp@gcp"
   ```

### GCP Requirements

- Active GCP project
- Compute Engine API enabled
- Billing enabled
- Sufficient quota for 8 VMs

---

## Quick Start

### Step 1: Login to GCP

```bash
# Login
gcloud auth login

# Set project
gcloud config set project YOUR_PROJECT_ID

# Verify
gcloud config list
```

### Step 2: Prepare SSH Keys

```bash
# Generate SSH key if needed
ssh-keygen -t rsa -b 4096 -f ./siwapp-key -C "siwapp@gcp"

# This creates:
# - siwapp-key (private key)
# - siwapp-key.pub (public key)
```

### Step 3: Deploy

```bash
# Run deployment script
./deploy.sh

# Follow prompts to:
# - Verify prerequisites
# - Create terraform.tfvars
# - Review configuration
# - Deploy infrastructure
```

### Step 4: Access VMs

```bash
# View SSH commands
cd terraform/
terraform output ssh_commands

# SSH to any VM
ssh -i ../siwapp-key siwapp@EXTERNAL_IP
```

---

## Cost Estimate

### Monthly Cost (24/7 operation, us-central1)

| Resource | Quantity | Unit Cost | Total |
|----------|----------|-----------|-------|
| e2-medium VMs | 8 | ~$25/month | ~$200 |
| External IPs | 8 | ~$3/month | ~$24 |
| pd-balanced Storage | 400GB | ~$0.04/GB | ~$16 |
| Network Egress | ~5GB | ~$0.10/GB | ~$0.50 |
| **TOTAL** | | | **~$240/month** |

### Cost Optimization

**Preemptible VMs (80% savings):**
```hcl
enable_preemptible = true
```
**Cost with preemptibles:** ~$40/month

**Other savings:**
- Stop VMs when not in use
- Use e2-small for dev (~$16/month each)
- Use e2-micro for minimal testing (~$6/month each)

---

## Configuration

### Default Configuration

| Setting | Value | File |
|---------|-------|------|
| Project ID | (Required) | terraform.tfvars |
| Region | us-central1 | variables.tf |
| Zone | us-central1-a | variables.tf |
| Network CIDR | 10.255.0.0/16 | variables.tf |
| Subnet CIDR | 10.255.1.0/24 | variables.tf |
| Firewall CIDR | 0.0.0.0/1 | variables.tf |
| Machine Type | e2-medium | variables.tf |
| OS Image | Ubuntu 22.04 LTS | variables.tf |
| Disk Size | 50GB | variables.tf |
| Disk Type | pd-balanced | variables.tf |

### VM Specifications

**e2-medium:**
- vCPUs: 2
- RAM: 4GB
- Disk: 50GB pd-balanced
- Cost: ~$25/month

---

## Security

### Firewall Rules

**Default Rules:**

**Inbound:**
- Source: 0.0.0.0/1 (first half of IPv4 space)
- Protocol: All
- Ports: All

**Outbound:**
- Destination: 0.0.0.0/0
- Protocol: All

### ⚠️ IMPORTANT: Update Firewall Rules!

Default `0.0.0.0/1` is very broad. Update to your IP:

```hcl
# In terraform.tfvars
firewall_source_ranges = ["YOUR_OFFICE_IP/24"]

# Or specific IP
firewall_source_ranges = ["203.0.113.5/32"]
```

Then re-apply:
```bash
terraform apply
```

Find your IP: `curl ifconfig.me`

---

## Operations

### Start/Stop VMs

```bash
# Stop single VM
gcloud compute instances stop siwapp-app1 --zone=us-central1-a

# Start single VM
gcloud compute instances start siwapp-app1 --zone=us-central1-a

# Stop ALL VMs (saves money!)
for vm in dblb db1 db2 db3 applb app1 app2 app3; do
  gcloud compute instances stop siwapp-$vm --zone=us-central1-a --quiet &
done

# Start ALL VMs
for vm in dblb db1 db2 db3 applb app1 app2 app3; do
  gcloud compute instances start siwapp-$vm --zone=us-central1-a --quiet &
done
```

### View VM Status

```bash
# List all VMs
gcloud compute instances list --filter="name:siwapp-*"

# Get specific VM details
gcloud compute instances describe siwapp-app1 --zone=us-central1-a
```

### Monitor Costs

```bash
# View current month costs
gcloud billing accounts get-iam-policy BILLING_ACCOUNT_ID

# Or use Cloud Console
# https://console.cloud.google.com/billing
```

---

## Ansible Integration

All VMs are labeled with ansible_group for automated configuration:

| Ansible Group | VMs |
|---------------|-----|
| vm_tag_db_lb | siwapp-dblb |
| vm_tag_db | siwapp-db1, siwapp-db2, siwapp-db3 |
| vm_tag_app_lb | siwapp-applb |
| vm_tag_app | siwapp-app1, siwapp-app2, siwapp-app3 |

### Generate Ansible Inventory

```bash
# List VMs with labels
gcloud compute instances list \
  --filter="name:siwapp-*" \
  --format="table(name,networkInterfaces[0].accessConfigs[0].natIP,labels.ansible_group)"
```

---

## Cleanup

To destroy all resources:

```bash
./cleanup.sh

# Or manually
cd terraform/
terraform destroy
```

This deletes:
- All 8 Compute Instances
- All External IP addresses
- All boot disks
- VPC network
- Subnet
- Firewall rules

---

## File Structure

```
siwapp-gcp-vms/
├── README.md                    # This file
├── DEPLOYMENT-SUMMARY.md        # Quick reference
├── QUICKREF.md                  # Common commands
├── CONFIGURATION.md             # Config options
├── CHECKLIST.md                 # Deployment checklist
├── CHANGELOG.md                 # Version history
├── deploy.sh                    # Automated deployment
├── cleanup.sh                   # Cleanup script
├── siwapp-key                   # SSH private key (create)
├── siwapp-key.pub              # SSH public key (create)
│
└── terraform/
    ├── versions.tf              # Provider config
    ├── variables.tf             # All variables
    ├── main.tf                  # APIs & random string
    ├── create_network.tf        # VPC network
    ├── create_subnet.tf         # Subnet
    ├── create_firewall.tf       # Firewall rules
    ├── compute.tf               # All 8 VMs
    └── outputs.tf               # Outputs
```

---

## Troubleshooting

### Issue: "gcloud command not found"
```bash
# Install Google Cloud SDK
curl https://sdk.cloud.google.com | bash
exec -l $SHELL
gcloud init
```

### Issue: "Quota exceeded"
```bash
# Check quota
gcloud compute project-info describe --project=YOUR_PROJECT_ID

# Request increase via Console
# IAM & Admin > Quotas
```

### Issue: "Cannot SSH to VMs"
```bash
# Check firewall rules
gcloud compute firewall-rules list --filter="name:siwapp-*"

# Verify SSH key permissions
chmod 600 siwapp-key

# Test connection
ssh -v -i siwapp-key siwapp@EXTERNAL_IP
```

---

## Additional Resources

- [GCP Compute Engine Documentation](https://cloud.google.com/compute/docs)
- [Terraform Google Provider](https://registry.terraform.io/providers/hashicorp/google/latest/docs)
- [gcloud CLI Reference](https://cloud.google.com/sdk/gcloud/reference)

---

**Version:** 1.0  
**Cloud Provider:** Google Cloud Platform  
**Service:** Compute Engine  
**Status:** ✅ Production-Ready

**Ready to deploy? Run ./deploy.sh to get started! 🚀**
