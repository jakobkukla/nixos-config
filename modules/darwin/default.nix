{inputs, ...}: {
  imports = [
    inputs.nix-darwin.flakeModules.default
  ];

  flake.darwinModules.system = {
    imports = [
      ./home-manager.nix
      ./user.nix
    ];

    config = {
      # Used for backwards compatibility, please read the changelog before changing.
      # $ darwin-rebuild changelog
      system.stateVersion = 6;
    };
  };
}
