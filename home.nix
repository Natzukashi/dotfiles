{ config, pkgs, ... }:

# Home Manager file locations:
# xdg.configFile -> ~/.config/
# xdg.dataFile   -> ~/.local/share/
# xdg.cacheFile  -> ~/.cache/
# home.file      -> ~/

let
  dotfiles = "${config.home.homeDirectory}/nix/dots";
  create_symlink = path: config.lib.file.mkOutOfStoreSymlink path;

  configs = {
    hypr = "hypr";
    nvim = "nvim";
    kitty = "kitty";
    noctalia = "noctalia";
  };

  homes = {
    ".bashrc" = "bashrc";
    ".clang-format" = "clang-format";
  };
in

{
  home.packages = with pkgs; [
    kitty
    neovim
    fastfetch
    ripgrep
    unzip
    p7zip
    fd
    fzf
    wl-clipboard
    nil
    nixpkgs-fmt
    gcc
    starship
    lazygit
  ];

  home.username = "dog";
  home.homeDirectory = "/home/dog";

  programs.git = {
    enable = true;

    settings = {
      user = {
        name = "Parijat";
        email = "parijatbasak06@gmail.com";
      };
      gpg.format = "ssh";
      commit.gpgsign = true;
      tag.gpgsign = true;
    };

    signing = {
      key = "${config.home.homeDirectory}/.ssh/id_ed25519.pub";
      format = "ssh";
      signByDefault = true;
    };
  };

  xdg.configFile = builtins.mapAttrs (name: subpath: {
    source = create_symlink "${dotfiles}/${subpath}";
    recursive = true;
  }) configs;

  home.file = builtins.mapAttrs (name: subpath: {
    source = create_symlink "${dotfiles}/${subpath}";
    recursive = true;
  }) homes;

  home.stateVersion = "26.11";
}
