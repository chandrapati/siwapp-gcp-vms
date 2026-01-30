# compute.tf
# Compute Instance configurations for Siwapp deployment
# 8 VMs total: 1 DB LB, 3 DB servers, 1 App LB, 3 App servers

# Read SSH public key
locals {
  ssh_keys = "${var.ssh_username}:${file(var.ssh_public_key_path)}"
}

# ==============================================================================
# DATABASE LOAD BALANCER
# ==============================================================================

resource "google_compute_address" "dblb_ip" {
  name = "siwapp-dblb-ip"
}

resource "google_compute_instance" "dblb" {
  name         = "siwapp-dblb"
  machine_type = var.machine_type
  zone         = var.gcp_zone

  tags = ["siwapp", "db-lb"]

  boot_disk {
    initialize_params {
      image = "projects/${var.image_project}/global/images/family/${var.image_family}"
      size  = var.boot_disk_size_gb
      type  = var.boot_disk_type
    }
  }

  network_interface {
    subnetwork = google_compute_subnetwork.subnet.id
    access_config {
      nat_ip = google_compute_address.dblb_ip.address
    }
  }

  metadata = {
    ssh-keys               = local.ssh_keys
    enable-oslogin         = "FALSE"
    block-project-ssh-keys = "FALSE"
  }

  labels = {
    owner            = var.owner
    name             = "siwapp_db_lb"
    ansible_group    = "vm_tag_db_lb"
    application_name = "siwapp"
    scope            = "prod"
  }

  scheduling {
    preemptible       = var.enable_preemptible
    automatic_restart = !var.enable_preemptible
  }

  depends_on = [google_project_service.compute]
}

# ==============================================================================
# DATABASE SERVER 1 (Lead)
# ==============================================================================

resource "google_compute_address" "db1_ip" {
  name = "siwapp-db1-ip"
}

resource "google_compute_instance" "db1" {
  name         = "siwapp-db1"
  machine_type = var.machine_type
  zone         = var.gcp_zone

  tags = ["siwapp", "db"]

  boot_disk {
    initialize_params {
      image = "projects/${var.image_project}/global/images/family/${var.image_family}"
      size  = var.boot_disk_size_gb
      type  = var.boot_disk_type
    }
  }

  network_interface {
    subnetwork = google_compute_subnetwork.subnet.id
    access_config {
      nat_ip = google_compute_address.db1_ip.address
    }
  }

  metadata = {
    ssh-keys               = local.ssh_keys
    enable-oslogin         = "FALSE"
    block-project-ssh-keys = "FALSE"
  }

  labels = {
    owner            = var.owner
    name             = "siwapp_db1"
    ansible_group    = "vm_tag_db"
    application_name = "siwapp"
    scope            = "prod"
    lead             = "true"
  }

  scheduling {
    preemptible       = var.enable_preemptible
    automatic_restart = !var.enable_preemptible
  }

  depends_on = [google_project_service.compute]
}

# ==============================================================================
# DATABASE SERVER 2
# ==============================================================================

resource "google_compute_address" "db2_ip" {
  name = "siwapp-db2-ip"
}

resource "google_compute_instance" "db2" {
  name         = "siwapp-db2"
  machine_type = var.machine_type
  zone         = var.gcp_zone

  tags = ["siwapp", "db"]

  boot_disk {
    initialize_params {
      image = "projects/${var.image_project}/global/images/family/${var.image_family}"
      size  = var.boot_disk_size_gb
      type  = var.boot_disk_type
    }
  }

  network_interface {
    subnetwork = google_compute_subnetwork.subnet.id
    access_config {
      nat_ip = google_compute_address.db2_ip.address
    }
  }

  metadata = {
    ssh-keys               = local.ssh_keys
    enable-oslogin         = "FALSE"
    block-project-ssh-keys = "FALSE"
  }

  labels = {
    owner            = var.owner
    name             = "siwapp_db2"
    ansible_group    = "vm_tag_db"
    application_name = "siwapp"
    scope            = "prod"
    lead             = "false"
  }

  scheduling {
    preemptible       = var.enable_preemptible
    automatic_restart = !var.enable_preemptible
  }

  depends_on = [google_project_service.compute]
}

# ==============================================================================
# DATABASE SERVER 3
# ==============================================================================

resource "google_compute_address" "db3_ip" {
  name = "siwapp-db3-ip"
}

resource "google_compute_instance" "db3" {
  name         = "siwapp-db3"
  machine_type = var.machine_type
  zone         = var.gcp_zone

  tags = ["siwapp", "db"]

  boot_disk {
    initialize_params {
      image = "projects/${var.image_project}/global/images/family/${var.image_family}"
      size  = var.boot_disk_size_gb
      type  = var.boot_disk_type
    }
  }

  network_interface {
    subnetwork = google_compute_subnetwork.subnet.id
    access_config {
      nat_ip = google_compute_address.db3_ip.address
    }
  }

  metadata = {
    ssh-keys               = local.ssh_keys
    enable-oslogin         = "FALSE"
    block-project-ssh-keys = "FALSE"
  }

  labels = {
    owner            = var.owner
    name             = "siwapp_db3"
    ansible_group    = "vm_tag_db"
    application_name = "siwapp"
    scope            = "prod"
    lead             = "false"
  }

  scheduling {
    preemptible       = var.enable_preemptible
    automatic_restart = !var.enable_preemptible
  }

  depends_on = [google_project_service.compute]
}

# ==============================================================================
# APPLICATION LOAD BALANCER
# ==============================================================================

resource "google_compute_address" "applb_ip" {
  name = "siwapp-applb-ip"
}

resource "google_compute_instance" "applb" {
  name         = "siwapp-applb"
  machine_type = var.machine_type
  zone         = var.gcp_zone

  tags = ["siwapp", "app-lb"]

  boot_disk {
    initialize_params {
      image = "projects/${var.image_project}/global/images/family/${var.image_family}"
      size  = var.boot_disk_size_gb
      type  = var.boot_disk_type
    }
  }

  network_interface {
    subnetwork = google_compute_subnetwork.subnet.id
    access_config {
      nat_ip = google_compute_address.applb_ip.address
    }
  }

  metadata = {
    ssh-keys               = local.ssh_keys
    enable-oslogin         = "FALSE"
    block-project-ssh-keys = "FALSE"
  }

  labels = {
    owner            = var.owner
    name             = "siwapp_app_lb"
    ansible_group    = "vm_tag_app_lb"
    application_name = "siwapp"
    scope            = "prod"
  }

  scheduling {
    preemptible       = var.enable_preemptible
    automatic_restart = !var.enable_preemptible
  }

  depends_on = [google_project_service.compute]
}

# ==============================================================================
# APPLICATION SERVER 1
# ==============================================================================

resource "google_compute_address" "app1_ip" {
  name = "siwapp-app1-ip"
}

resource "google_compute_instance" "app1" {
  name         = "siwapp-app1"
  machine_type = var.machine_type
  zone         = var.gcp_zone

  tags = ["siwapp", "app"]

  boot_disk {
    initialize_params {
      image = "projects/${var.image_project}/global/images/family/${var.image_family}"
      size  = var.boot_disk_size_gb
      type  = var.boot_disk_type
    }
  }

  network_interface {
    subnetwork = google_compute_subnetwork.subnet.id
    access_config {
      nat_ip = google_compute_address.app1_ip.address
    }
  }

  metadata = {
    ssh-keys               = local.ssh_keys
    enable-oslogin         = "FALSE"
    block-project-ssh-keys = "FALSE"
  }

  labels = {
    owner            = var.owner
    name             = "siwapp_app1"
    ansible_group    = "vm_tag_app"
    application_name = "siwapp"
    scope            = "prod"
  }

  scheduling {
    preemptible       = var.enable_preemptible
    automatic_restart = !var.enable_preemptible
  }

  depends_on = [google_project_service.compute]
}

# ==============================================================================
# APPLICATION SERVER 2
# ==============================================================================

resource "google_compute_address" "app2_ip" {
  name = "siwapp-app2-ip"
}

resource "google_compute_instance" "app2" {
  name         = "siwapp-app2"
  machine_type = var.machine_type
  zone         = var.gcp_zone

  tags = ["siwapp", "app"]

  boot_disk {
    initialize_params {
      image = "projects/${var.image_project}/global/images/family/${var.image_family}"
      size  = var.boot_disk_size_gb
      type  = var.boot_disk_type
    }
  }

  network_interface {
    subnetwork = google_compute_subnetwork.subnet.id
    access_config {
      nat_ip = google_compute_address.app2_ip.address
    }
  }

  metadata = {
    ssh-keys               = local.ssh_keys
    enable-oslogin         = "FALSE"
    block-project-ssh-keys = "FALSE"
  }

  labels = {
    owner            = var.owner
    name             = "siwapp_app2"
    ansible_group    = "vm_tag_app"
    application_name = "siwapp"
    scope            = "prod"
  }

  scheduling {
    preemptible       = var.enable_preemptible
    automatic_restart = !var.enable_preemptible
  }

  depends_on = [google_project_service.compute]
}

# ==============================================================================
# APPLICATION SERVER 3
# ==============================================================================

resource "google_compute_address" "app3_ip" {
  name = "siwapp-app3-ip"
}

resource "google_compute_instance" "app3" {
  name         = "siwapp-app3"
  machine_type = var.machine_type
  zone         = var.gcp_zone

  tags = ["siwapp", "app"]

  boot_disk {
    initialize_params {
      image = "projects/${var.image_project}/global/images/family/${var.image_family}"
      size  = var.boot_disk_size_gb
      type  = var.boot_disk_type
    }
  }

  network_interface {
    subnetwork = google_compute_subnetwork.subnet.id
    access_config {
      nat_ip = google_compute_address.app3_ip.address
    }
  }

  metadata = {
    ssh-keys               = local.ssh_keys
    enable-oslogin         = "FALSE"
    block-project-ssh-keys = "FALSE"
  }

  labels = {
    owner            = var.owner
    name             = "siwapp_app3"
    ansible_group    = "vm_tag_app"
    application_name = "siwapp"
    scope            = "prod"
  }

  scheduling {
    preemptible       = var.enable_preemptible
    automatic_restart = !var.enable_preemptible
  }

  depends_on = [google_project_service.compute]
}
