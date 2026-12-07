{ lib, pkgs, ... }:

let
  dotfiles = import ./dotfiles.nix { inherit pkgs; };
in
{
  home.packages = dotfiles.packages;
  home.file = lib.mapAttrs (_: source: { inherit source; }) dotfiles.files;

  programs.vim = {
    enable = true;
    extraConfig = builtins.readFile dotfiles.vimrc;
    plugins = dotfiles.vimPlugins;
  };
}
