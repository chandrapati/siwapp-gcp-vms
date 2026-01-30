# Changelog - Siwapp GCP Deployment

---

## [1.0.0] - 2026-01-30

### Added
- Initial release of GCP Compute Engine deployment
- 8 Compute Instances (1 DB LB, 3 DB, 1 App LB, 3 App)
- VPC Network with custom subnet
- Firewall rules with CIDR 0.0.0.0/1
- Ubuntu 22.04 LTS image
- e2-medium machine type (2 vCPU, 4GB RAM)
- pd-balanced boot disks (50GB per VM)
- SSH key-based authentication
- Ansible labels for automation
- Preemptible VM option (80% cost savings)
- Comprehensive documentation
- Automated deploy.sh script
- Automated cleanup.sh script

### Security
- Firewall source ranges set to 0.0.0.0/1 (first half of IPv4 space)
- SSH key authentication only (no passwords)
- External IP addresses for direct access
- IAP SSH access enabled
- Configurable SSH username

### Documentation
- README.md - Complete deployment guide
- QUICKREF.md - Quick reference
- CONFIGURATION.md - All configuration options
- DEPLOYMENT-SUMMARY.md - Deployment overview
- CHECKLIST.md - Pre/post deployment checklist
- CHANGELOG.md - This file

### Infrastructure as Code
- Terraform 1.3+ compatible
- Google Provider ~5.0
- Modular file structure:
  - versions.tf - Provider configuration
  - variables.tf - Variable definitions
  - main.tf - APIs & random string
  - create_network.tf - VPC network
  - create_subnet.tf - Subnet
  - create_firewall.tf - Firewall rules
  - compute.tf - All 8 compute instances
  - outputs.tf - Deployment outputs

### Cost Optimization
- Configurable machine types
- Configurable disk types
- Preemptible VM option
- Stop/start capability
- Resource labeling for cost tracking

---

## Security Notice

**IMPORTANT:** The default firewall source range `0.0.0.0/1` allows access from half the internet.

**Before deploying to production:**

1. Update firewall_source_ranges in terraform.tfvars
2. Use your specific IP or network range
3. Example: `firewall_source_ranges = ["203.0.113.0/24"]`

Find your IP: `curl ifconfig.me`

---

## Cost Estimates

### Default Configuration (8x e2-medium)
- Monthly cost (24/7): ~$240
- Breakdown:
  - VMs: $200
  - External IPs: $24
  - Storage: $16

### Preemptible Configuration (8x e2-medium preemptible)
- Monthly cost (24/7): ~$40
- Savings: ~$200/month (80% reduction)

### Cost Saving Tips
1. Enable preemptible VMs (set enable_preemptible = true)
2. Stop VMs when not in use (0 compute charges)
3. Use smaller machine types for dev/test
4. Use pd-standard instead of pd-balanced

---

## Migration from AWS/Azure

This deployment mirrors the AWS EC2 and Azure VM deployments:

### Same Architecture
- 8 VMs total
- Database tier: 1 LB + 3 servers
- Application tier: 1 LB + 3 servers
- Lead database server designation
- Ansible group labels

### GCP Equivalents
| AWS/Azure | GCP |
|-----------|-----|
| EC2/VM | Compute Engine |
| VPC/VNet | VPC Network |
| Security Group/NSG | Firewall Rules |
| Key Pair | SSH Key Metadata |
| EBS/Disk | Persistent Disk |
| AMI/Image | VM Image |

---

## Known Issues

None at this time.

---

## Future Enhancements

Planned for future releases:
- [ ] Cloud Load Balancer integration
- [ ] Instance Groups with auto-scaling
- [ ] Cloud NAT for private instances
- [ ] Cloud Armor for DDoS protection
- [ ] Cloud Monitoring dashboards
- [ ] Cloud Logging integration
- [ ] Snapshot scheduling
- [ ] Startup scripts for app installation
- [ ] Multiple region support

---

**Version**: 1.0.0  
**Release Date**: 2026-01-30  
**Framework**: Based on AWS EC2/Azure VM deployment v1.0  
**Status**: Production Ready
