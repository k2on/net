terraform {
  required_providers {
    hcloud = {
      source  = "hetznercloud/hcloud"
      version = "~> 1.45"
    }
  }
}


provider "hcloud" {
  token = trimspace(file("hcloud_token"))
}

resource "hcloud_ssh_key" "default" {
  name       = "my-ssh-key"
  public_key = file("~/.ssh/id_ed25519.pub")
}

resource "hcloud_server" "node1" {
  name        = "node1"
  image       = "debian-12"
  server_type = "cpx11"
  location    = "hil"
  ssh_keys    = [hcloud_ssh_key.default.id]

  public_net {
    ipv4_enabled = true
    ipv6_enabled = true
  }
}

output "vps_ip" {
  value = hcloud_server.node1.ipv4_address
}

# module "deploy" {
#   source = "github.com/nix-community/nixos-anywhere//terraform/all-in-one"
#
#   nixos_system_attr      = "..#nixosConfigurations.koonVps.config.system.build.toplevel"
#   nixos_partitioner_attr = "..#nixosConfigurations.koonVps.config.system.build.diskoScript"
#
#   nixos_generate_config_path = "../modules/koon/hosts/vps/hardware-configuration.nix"
#
#   target_host = hcloud_server.node1.ipv4_address
#   instance_id = hcloud_server.node1.id
#
#   debug_logging   = true
#   build_on_remote = true
# }
