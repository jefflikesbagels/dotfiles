{ config, lib, pkgs, ... }:

let
  cfg = config.dotfiles;
  dotfiles = import ./dotfiles.nix { inherit pkgs; };
  files = dotfiles.files // { ".vimrc" = dotfiles.vimrc; };
  rules = pkgs.writeText "dotfiles-tmpfiles.conf" (lib.concatStringsSep "\n" (
    lib.mapAttrsToList (name: _: "L %h/${name} - - - - /etc/dotfiles/${name}") files
  ) + "\n");

  vim = pkgs.vim-full.customize {
    vimrcConfig = {
      packages.dotfiles.start = dotfiles.vimPlugins;
      customRC = ''
        if filereadable(expand('~/.vimrc'))
          source ~/.vimrc
        endif
      '';
    };
  };
in
{
  options.dotfiles.users = lib.mkOption {
    type = lib.types.listOf lib.types.str;
    default = [ ];
    example = [ "alice" ];
    description = "NixOS users whose homes should receive the dotfiles.";
  };

  config = lib.mkIf (cfg.users != [ ]) {
    users.users = lib.genAttrs cfg.users (_: {
      packages = dotfiles.packages ++ [ vim ];
    });

    environment.etc = lib.mapAttrs' (name: source:
      lib.nameValuePair "dotfiles/${name}" { inherit source; }
    ) files;

    systemd.user.services.dotfiles = {
      description = "Link the configured dotfiles into the user's home";
      wantedBy = [ "default.target" ];
      before = [ "default.target" ];
      unitConfig.ConditionUser = map (user: "|${user}") cfg.users;
      serviceConfig = {
        Type = "oneshot";
        ExecStart = "${config.systemd.package}/bin/systemd-tmpfiles --user --create ${rules}";
      };
    };
  };
}
