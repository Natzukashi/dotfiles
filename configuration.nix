{ config, lib, pkgs, ... }:

{
  imports =
    [
      ./hardware-configuration.nix
    ];

  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  networking.hostName = "tsuwabuki";
  networking.networkmanager.enable = true;

  time.timeZone = "Asia/Kolkata";

  hardware.bluetooth = {
    enable = true;
    powerOnBoot = false;
  };

  programs = {
    hyprland = {
      enable = true;
      withUWSM = true;
      xwayland.enable = true;
    };
    noctalia = {
      enable = true;
      recommendedServices.enable = true;
    };
  };

  services.displayManager.ly.enable = true;
  services.printing.enable = true;
  services.pipewire = {
    enable = true;
    pulse.enable = true;
  };
  services.libinput.enable = true;

  nixpkgs.config.allowUnfree = true;

  users.users.dog = {
    isNormalUser = true;
    extraGroups = [ "wheel" ];
    packages = with pkgs; [
      tree
      google-chrome # put packages in home.nix
    ];
  };

  fonts.packages = with pkgs; [
    nerd-fonts.jetbrains-mono
  ];

  nix.settings.experimental-features = [ "nix-command" "flakes" ];

  environment.systemPackages = with pkgs; [
    vim
    wget
    neovim
  ];

  system.stateVersion = "26.11"; 
}

