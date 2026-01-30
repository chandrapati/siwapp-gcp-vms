# variables.tf
# Variables for GCP Siwapp Deployment
 
# Variables for general information
######################################
 
variable "gcp_project_id" {
  description = "GCP Project ID"
  type        = string
}

variable "gcp_region" {
  description = "GCP region"
  type        = string
  default     = "us-central1"
}

variable "gcp_zone" {
  description = "GCP zone"
  type        = string
  default     = "us-central1-a"
}
 
variable "owner" {
  description = "Configuration owner"
  type        = string
  default     = "sujichan"
}
 
# Variables for Network
######################################
 
variable "network_cidr_block" {
  description = "CIDR block for the VPC network"
  type        = string
  default     = "10.255.0.0/16"
}

variable "subnet_cidr_block" {
  description = "CIDR block for the subnet"
  type        = string
  default     = "10.255.1.0/24"
}

# Variables for Firewall
######################################

variable "firewall_source_ranges" {
  description = "CIDR blocks allowed in firewall rules"
  type        = list(string)
  default     = ["0.0.0.0/1"]
}

# Variables for SSH Key
######################################

variable "ssh_public_key_path" {
  description = "Path to SSH public key file"
  type        = string
  default     = "./siwapp-key.pub"
}

variable "ssh_private_key_path" {
  description = "Path to SSH private key file"
  type        = string
  default     = "./siwapp-key"
}

variable "ssh_username" {
  description = "SSH username for VMs"
  type        = string
  default     = "siwapp"
}
 
# Variables for Compute Instances
######################################

variable "machine_type" {
  description = "Machine type for VM instances"
  type        = string
  default     = "e2-medium"
}

variable "boot_disk_size_gb" {
  description = "Boot disk size in GB"
  type        = number
  default     = 50
}

variable "boot_disk_type" {
  description = "Boot disk type"
  type        = string
  default     = "pd-balanced"
}

variable "image_project" {
  description = "GCP project containing the OS image"
  type        = string
  default     = "ubuntu-os-cloud"
}

variable "image_family" {
  description = "OS image family"
  type        = string
  default     = "ubuntu-2204-lts"
}

variable "enable_preemptible" {
  description = "Enable preemptible VMs (cheaper but can be terminated)"
  type        = bool
  default     = false
}
