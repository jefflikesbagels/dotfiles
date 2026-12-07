{
  description = "Shell, terminal multiplexer, and Vim dotfiles for NixOS and Home Manager";

  outputs = { self }: {
    nixosModules.default = import ./nixos.nix;
    homeManagerModules.default = import ./home-manager.nix;
  };
}
