# Koon Network

## Deploy to Hetzner

```sh
nix run github:nix-community/nixos-anywhere -- \
  --flake ..#koonVps \
  --build-on-remote \
  --generate-hardware-config nixos-generate-config \
    ../modules/koon/hosts/vps/_hardware-configuration.nix \
  root@$(tofu output -raw vps_ip)
````

```sh
nixos-rebuild switch \
  --flake ..#koonVps \
  --target-host root@$(tofu output -raw vps_ip) \
  --build-host root@$(tofu output -raw vps_ip)
```
