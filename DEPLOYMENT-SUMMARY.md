# Siwapp GCP Deployment - Summary

Quick deployment summary matching AWS/Azure framework.

---

## What Gets Deployed

### Compute Instances (8 total)
1. **siwapp-dblb** - Database Load Balancer
2. **siwapp-db1** - Database Server 1 (Lead)
3. **siwapp-db2** - Database Server 2
4. **siwapp-db3** - Database Server 3
5. **siwapp-applb** - Application Load Balancer
6. **siwapp-app1** - Application Server 1
7. **siwapp-app2** - Application Server 2
8. **siwapp-app3** - Application Server 3

### Network Infrastructure
- 1x VPC Network (custom mode)
- 1x Subnet (10.255.1.0/24)
- 3x Firewall Rules (allow-all-inbound, allow-all-outbound, allow-iap-ssh)
- 8x External IP Addresses
- 8x Boot Disks (50GB each)

---

## Architecture Pattern

```
DATABASE TIER:
  DB LB → DB1 (Lead), DB2, DB3

APPLICATION TIER:
  App LB → App1, App2, App3
```

All VMs have:
- External IP addresses
- SSH access
- Ubuntu 22.04 LTS
- 2 vCPU, 4GB RAM (e2-medium)
- 50GB pd-balanced disk

---

## Security

### Firewall Rules
- Inbound: 0.0.0.0/1 → ALL
- Outbound: ALL
- IAP SSH: 35.235.240.0/20 → Port 22

**⚠️ Update firewall_source_ranges to your IP range!**

### Access
- SSH key-based authentication
- SSH user: siwapp
- No password authentication

---

## Cost Estimate

Monthly cost (24/7 operation):
- 8x VMs: ~$200
- 8x External IPs: ~$24
- 400GB Storage: ~$16
- **Total: ~$240/month**

**With Preemptible VMs: ~$40/month (80% savings!)**

---

## Deployment Time

- Infrastructure: 5-10 minutes
- Total: ~10 minutes

---

## After Deployment

1. Get external IPs: `terraform output`
2. SSH to VMs: `terraform output ssh_commands`
3. Configure with Ansible
4. Update firewall rules
5. Set up monitoring

---

## Quick Commands

```bash
# Deploy
./deploy.sh

# View outputs
cd terraform && terraform output

# SSH to App LB
ssh -i siwapp-key siwapp@<EXTERNAL_IP>

# Stop all VMs
for vm in dblb db1 db2 db3 applb app1 app2 app3; do
  gcloud compute instances stop siwapp-$vm --zone=us-central1-a --quiet &
done

# Cleanup
./cleanup.sh
```

---

## Ansible Groups

- **vm_tag_db_lb**: siwapp-dblb
- **vm_tag_db**: siwapp-db1, siwapp-db2, siwapp-db3
- **vm_tag_app_lb**: siwapp-applb
- **vm_tag_app**: siwapp-app1, siwapp-app2, siwapp-app3

---

**See README.md for complete documentation**
