{ config, pkgs, lib, ... }:

let
  # Strings, not paths: a path in "${...}" is copied into the Nix store,
  # which froze the dotfiles at switch time instead of linking to the repo.
  df = "/Users/raitisveinbahs/dotfiles";
  conf = "${df}/conf";
  link = config.lib.file.mkOutOfStoreSymlink;
in
  lib.attrsets.recursiveUpdate
    {
      home = {
        username = "raitisveinbahs";
        stateVersion = "26.05";
        homeDirectory = "/Users/raitisveinbahs";
        file.".hammerspoon/init.lua".source = link "${conf}/hammerspoon/.hammerspoon/init.lua";
        file.abc.source = "${pkgs.neovim-unwrapped}";
        # sessionVariables.NIX_PATH = "nixpkgs=/nix/var/nix/profiles/per-user/root/channels/nixpkgs";
      };
    }
    (import "${df}/nixos/modules/home-manager-s.nix" { inherit pkgs lib conf link; })
