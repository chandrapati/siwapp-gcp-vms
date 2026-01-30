# outputs.tf
# Output values for the Siwapp deployment

# Project Information
output "gcp_project_id" {
  description = "GCP Project ID"
  value       = var.gcp_project_id
}

output "gcp_region" {
  description = "GCP Region"
  value       = var.gcp_region
}

output "gcp_zone" {
  description = "GCP Zone"
  value       = var.gcp_zone
}

# Network Information
output "network_name" {
  description = "VPC Network name"
  value       = google_compute_network.vpc.name
}

output "network_id" {
  description = "VPC Network ID"
  value       = google_compute_network.vpc.id
}

output "subnet_name" {
  description = "Subnet name"
  value       = google_compute_subnetwork.subnet.name
}

# Database Load Balancer
output "dblb_external_ip" {
  description = "Database Load Balancer External IP"
  value       = google_compute_address.dblb_ip.address
}

output "dblb_internal_ip" {
  description = "Database Load Balancer Internal IP"
  value       = google_compute_instance.dblb.network_interface[0].network_ip
}

# Database Servers
output "db1_external_ip" {
  description = "Database Server 1 External IP"
  value       = google_compute_address.db1_ip.address
}

output "db1_internal_ip" {
  description = "Database Server 1 Internal IP"
  value       = google_compute_instance.db1.network_interface[0].network_ip
}

output "db2_external_ip" {
  description = "Database Server 2 External IP"
  value       = google_compute_address.db2_ip.address
}

output "db2_internal_ip" {
  description = "Database Server 2 Internal IP"
  value       = google_compute_instance.db2.network_interface[0].network_ip
}

output "db3_external_ip" {
  description = "Database Server 3 External IP"
  value       = google_compute_address.db3_ip.address
}

output "db3_internal_ip" {
  description = "Database Server 3 Internal IP"
  value       = google_compute_instance.db3.network_interface[0].network_ip
}

# Application Load Balancer
output "applb_external_ip" {
  description = "Application Load Balancer External IP"
  value       = google_compute_address.applb_ip.address
}

output "applb_internal_ip" {
  description = "Application Load Balancer Internal IP"
  value       = google_compute_instance.applb.network_interface[0].network_ip
}

# Application Servers
output "app1_external_ip" {
  description = "Application Server 1 External IP"
  value       = google_compute_address.app1_ip.address
}

output "app1_internal_ip" {
  description = "Application Server 1 Internal IP"
  value       = google_compute_instance.app1.network_interface[0].network_ip
}

output "app2_external_ip" {
  description = "Application Server 2 External IP"
  value       = google_compute_address.app2_ip.address
}

output "app2_internal_ip" {
  description = "Application Server 2 Internal IP"
  value       = google_compute_instance.app2.network_interface[0].network_ip
}

output "app3_external_ip" {
  description = "Application Server 3 External IP"
  value       = google_compute_address.app3_ip.address
}

output "app3_internal_ip" {
  description = "Application Server 3 Internal IP"
  value       = google_compute_instance.app3.network_interface[0].network_ip
}

# SSH Connection Commands
output "ssh_commands" {
  description = "SSH commands to connect to VMs"
  value = <<-EOT
    # Database Load Balancer
    ssh -i ${var.ssh_private_key_path} ${var.ssh_username}@${google_compute_address.dblb_ip.address}
    
    # Database Server 1 (Lead)
    ssh -i ${var.ssh_private_key_path} ${var.ssh_username}@${google_compute_address.db1_ip.address}
    
    # Database Server 2
    ssh -i ${var.ssh_private_key_path} ${var.ssh_username}@${google_compute_address.db2_ip.address}
    
    # Database Server 3
    ssh -i ${var.ssh_private_key_path} ${var.ssh_username}@${google_compute_address.db3_ip.address}
    
    # Application Load Balancer
    ssh -i ${var.ssh_private_key_path} ${var.ssh_username}@${google_compute_address.applb_ip.address}
    
    # Application Server 1
    ssh -i ${var.ssh_private_key_path} ${var.ssh_username}@${google_compute_address.app1_ip.address}
    
    # Application Server 2
    ssh -i ${var.ssh_private_key_path} ${var.ssh_username}@${google_compute_address.app2_ip.address}
    
    # Application Server 3
    ssh -i ${var.ssh_private_key_path} ${var.ssh_username}@${google_compute_address.app3_ip.address}
  EOT
}

# Deployment Summary
output "deployment_summary" {
  description = "Deployment summary information"
  value = <<-EOT
    ╔════════════════════════════════════════════════════════════╗
    ║       SIWAPP DEPLOYMENT SUCCESSFUL - GCP VMs               ║
    ╚════════════════════════════════════════════════════════════╝
    
    📊 Infrastructure Details:
       • Project ID: ${var.gcp_project_id}
       • Region: ${var.gcp_region}
       • Zone: ${var.gcp_zone}
       • Network: ${google_compute_network.vpc.name}
       • Subnet CIDR: ${var.subnet_cidr_block}
       • Machine Type: ${var.machine_type}
       • Boot Disk: ${var.boot_disk_size_gb}GB ${var.boot_disk_type}
    
    🖥️  Compute Instances Deployed (8 total):
    
    DATABASE TIER:
       • DB Load Balancer: ${google_compute_address.dblb_ip.address}
       • DB Server 1 (Lead): ${google_compute_address.db1_ip.address}
       • DB Server 2: ${google_compute_address.db2_ip.address}
       • DB Server 3: ${google_compute_address.db3_ip.address}
    
    APPLICATION TIER:
       • App Load Balancer: ${google_compute_address.applb_ip.address}
       • App Server 1: ${google_compute_address.app1_ip.address}
       • App Server 2: ${google_compute_address.app2_ip.address}
       • App Server 3: ${google_compute_address.app3_ip.address}
    
    🔐 Security:
       • Firewall Source Ranges: ${join(", ", var.firewall_source_ranges)}
       • SSH Key: ${var.ssh_public_key_path}
       • SSH User: ${var.ssh_username}
    
    📝 Next Steps:
       1. SSH into VMs using commands above
       2. Run Ansible playbooks for application setup
       3. Configure database cluster
       4. Configure application load balancer
       5. Update firewall rules to restrict access further
    
    💰 Estimated Monthly Cost: ~$200 (8x e2-medium VMs 24/7)
    
    ⚠️  IMPORTANT: Update firewall_source_ranges from 0.0.0.0/1 to your IP range!
    
    📚 View all outputs: terraform output
  EOT
}
