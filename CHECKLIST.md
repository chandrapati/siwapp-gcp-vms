# Siwapp GCP Deployment - Checklist

---

## Pre-Deployment

- [ ] Terraform installed (>= 1.3)
- [ ] gcloud CLI installed
- [ ] GCP project created
- [ ] Billing enabled
- [ ] gcloud auth login completed
- [ ] Project ID noted
- [ ] SSH keys generated
- [ ] terraform.tfvars created
- [ ] gcp_project_id set
- [ ] firewall_source_ranges reviewed

---

## Deployment

- [ ] Run: ./deploy.sh
- [ ] Review configuration
- [ ] Confirm cost estimate
- [ ] Wait for completion
- [ ] No errors during apply

---

## Post-Deployment

- [ ] All 8 VMs running
- [ ] External IPs allocated
- [ ] SSH connectivity tested
- [ ] Outputs saved
- [ ] Firewall rules verified
- [ ] Documentation updated

---

## Security Hardening

- [ ] Update firewall_source_ranges to specific IP
- [ ] Configure OS firewall on VMs
- [ ] Update all packages
- [ ] Configure automatic updates
- [ ] Set up monitoring

---

## Cleanup (when needed)

- [ ] Data backed up
- [ ] Users notified
- [ ] Run: ./cleanup.sh
- [ ] Verify resources deleted
- [ ] Documentation updated

---

**Date:** __________  
**Deployed by:** __________  
**Project ID:** __________  
**Notes:** __________
