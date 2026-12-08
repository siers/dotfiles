# link: wraps each source; on macOS it makes a live symlink into the repo
# (mkOutOfStoreSymlink), elsewhere it is the identity (store copy).
{ conf, pkgs, link ? (p: p), ... }:

let
  linux = pkgs.stdenv.isLinux;
  mac = !pkgs.stdenv.isLinux;
  packages =
    if linux
    then ../packages/package-sets.nix
    else ~/dotfiles/nixos/packages/package-sets.nix;
  packageSets = import packages { inherit pkgs; };
in {
  home.stateVersion = "25.05";

  home.packages = if linux then [] else ((packageSets.simple-darwin)); # ++ (with pkgs; [ neovim-unwrapped ]));

  home.file.".zshrc".source = link "${conf}/zsh/.zshrc";
  home.file.".config/zsh".source = link "${conf}/zsh/.config/zsh";
  home.file.".tmux.conf".source = link "${conf}/tmux/.tmux.conf";
  home.file.".gitignore".source = link "${conf}/git/.gitignore";

  home.file.".config/i3/config".source = link "${conf}/x/.config/i3/config";
  home.file.".config/dunst".source = link "${conf}/x/.config/dunst";
  home.file.".config/mpv".source = link "${conf}/x/.config/mpv";
  home.file.".Xresources".source = link "${conf}/x/.Xresources";
  home.file.".xprofile".source = link "${conf}/x/.xprofile";
  home.file.".config/alacritty.toml".source = link "${conf}/x/.config/alacritty.toml";
  home.file.".xbindkeysrc.scm".source = link "${conf}/x/.xbindkeysrc.scm";
  # home.file.".config/xfce4".source = link "${conf}/x/.config/mpv";

  # home.file.".config/nix/nix.conf".source = link "${conf}/nix/.config/nix/nix.conf";

  home.file.".sbt/1.0/build.sbt".source = link "${conf}/scala/.sbt/1.0/build.sbt";
  home.file.".sbt/1.0/plugins/plugins.sbt".source = link "${conf}/scala/.sbt/1.0/plugins/plugins.sbt";

  home.file.".ghci".source = link "${conf}/ghci";

  programs.direnv.enable = true;
  programs.direnv.nix-direnv.enable = true;

  programs.nix-index.enable = true;

  programs.git.enable = true;
  programs.git.includes = [ { path = "${conf}/git/.gitconfig"; } ];
  # programs.git.difftastic.enable = true;
  programs.git.lfs.enable = true;

  services.gpg-agent.enable = linux;

  # https://github.com/NixOS/nixpkgs/issues/196651#issuecomment-1283814322
  manual.manpages.enable = linux;
  # fonts.fontconfig.enable = mac;
  nixpkgs.config.allowUnfree = true;
  nixpkgs.config.allowUnsupportedSystem = true;
}
