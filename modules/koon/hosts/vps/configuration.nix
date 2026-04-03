{ self, inputs, ... }: {
  flake.nixosModules.koonVpsConfiguration = { pkgs, lib, modulesPath, ... }: {
    imports = [
      (modulesPath + "/installer/scan/not-detected.nix")
      # (modulesPath + "/profiles/qemu-guest.nix")
      inputs.disko.nixosModules.disko
      self.nixosModules.koonVpsDisko
      ./_hardware-configuration.nix
    ];

    boot.loader.grub = {
      # no need to set devices, disko will add all devices that have a EF02 partition to the list already
      # devices = [ ];
      efiSupport = true;
      efiInstallAsRemovable = true;
    };

    environment.systemPackages = map lib.lowPrio [
      pkgs.curl
      pkgs.gitMinimal
    ];

    nix.settings.experimental-features = [ "nix-command" "flakes" ];

    services.openssh.enable = true;
    users.users.root.openssh.authorizedKeys.keys = [''ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIKcxFsZsxnGo21lmRVeqTlUXIflWWtKhdj7vl5Y+p4oQ max@nixos'' ];

    system.stateVersion = "24.05";
  };
}
