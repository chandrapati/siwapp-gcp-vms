# Siwapp GCP Deployment - Quick Reference

Fast reference guide for common GCP operations.

---

## Quick Deploy

```bash
cd siwapp-gcp-vms/
./deploy.sh
```

---

## Common Commands

### View VMs
```bash
gcloud compute instances list --filter="name:siwapp-*"
```

### SSH Access
```bash
# Get IPs
cd terraform && terraform output | grep external_ip

# SSH to VM
ssh -i ../siwapp-key siwapp@EXTERNAL_IP
```

### Start/Stop VMs
```bash
# Stop all (saves money!)
for vm in dblb db1 db2 db3 applb app1 app2 app3; do
  gcloud compute instances stop siwapp-$vm --zone=us-central1-a --quiet &
done

# Start all
for vm in dblb db1 db2 db3 applb app1 app2 app3; do
  gcloud compute instances start siwapp-$vm --zone=us-central1-a --quiet &
done
```

### Update Firewall
```bash
cd terraform/
nano terraform.tfvars  # Change firewall_source_ranges
terraform apply
```

### Cleanup
```bash
./cleanup.sh
```

---

## Cost Tips

- Stop VMs when not in use
- Use preemptible VMs (80% savings)
- Use e2-small for dev
- Monitor billing daily

---

See README.md for complete documentation.
