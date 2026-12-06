variable "codex_template_file_id" {
  description = "Proxmox volume ID of the Debian 13 LXC template for Codex"
  type        = string
  default     = "local:vztmpl/debian-13-standard_13.1-2_amd64.tar.zst"
}

resource "proxmox_virtual_environment_container" "codex" {
  node_name     = var.proxmox_node
  description   = "OpenAI Codex CLI"
  tags          = ["Terraform", "AI"]
  unprivileged  = true
  started       = true
  start_on_boot = true

  cpu {
    cores = 2
  }

  memory {
    dedicated = 2048
    swap      = 512
  }

  disk {
    datastore_id = "local"
    size         = 8
  }

  network_interface {
    name    = "eth0"
    bridge  = "vmbr1"
    vlan_id = 10
  }

  features {
    nesting = true
  }

  operating_system {
    template_file_id = var.codex_template_file_id
    type             = "debian"
  }

  initialization {
    hostname = "codex"

    ip_config {
      ipv4 {
        address = "dhcp"
      }
    }
  }
}

output "codex_container_id" {
  description = "Proxmox container ID to use with pct"
  value       = proxmox_virtual_environment_container.codex.vm_id
}
