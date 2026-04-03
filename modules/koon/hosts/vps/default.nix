{ self, inputs, ... }: {
  flake.nixosConfigurations.koonVps = inputs.nixpkgs.lib.nixosSystem {
    modules = [
      self.nixosModules.koonVpsConfiguration
    ];
  };
}

