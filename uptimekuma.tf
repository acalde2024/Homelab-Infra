resource "proxmox_virtual_environment_container" "uptimekuma" {
  node_name    = var.proxmox_node
  vm_id        = 103
  description  = "uptimekuma"
  tags         = ["Terraform", "monitoring", "analytics"]
  unprivileged = true

  start_on_boot = true

  startup {
    order = 4
  }

  cpu {
    cores = 1
  }

  memory {
    dedicated = 1024
    swap      = 512
  }

  disk {
    datastore_id = "local"
    size         = 15
  }

  network_interface {
    name    = "eth0"
    bridge  = "vmbr1"
    vlan_id = 10
  }

  features {
    nesting = true
    keyctl  = true
  }

  console {
    enabled   = true
    tty_count = 2
    type      = "tty"
  }

  operating_system {
    template_file_id = "local:vztmp/debian-13-standard_13.1-2_amd64.tar.tzst"
    type             = "debian"
  }

  initialization {
    hostname = "uptime"

    ip_config {
      ipv4 {
        address = "dhcp"
      }
    }
  }

  lifecycle {
    ignore_changes = [operating_system, features]
  }
}