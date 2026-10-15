# Edit this configuration file to define what should be installed on
# your system. Help is available in the configuration.nix(5) man page, on
# https://search.nixos.org/options and in the NixOS manual (`nixos-help`).

{ config, pkgs, ... }:

{
  imports =
    [ # Include the results of the hardware scan.
      ./hardware-configuration.nix
      ./alg-rgb.nix
    ];

  # Use the systemd-boot EFI boot loader.
  boot.loader.systemd-boot.enable = true;
  boot.loader.systemd-boot.configurationLimit = 3; # Keep only 3 generations to prevent small 196M /boot partition from filling up
  boot.loader.efi.canTouchEfiVariables = true;
  boot.loader.timeout = 5;

  networking.hostName = "nixos"; # Define your hostname.
  nix.settings.experimental-features = [ "nix-command" "flakes" ];

  # Hyprland Wayland Compositor
  programs.hyprland = {
    enable = true;
    xwayland.enable = true;
  };

  hardware.graphics = {
    enable = true;
    extraPackages = with pkgs; [
      intel-media-driver
      intel-vaapi-driver
      libva-utils
    ];
  };
  hardware.opentabletdriver.enable = true;

  xdg.portal = {
    enable = true;
    extraPortals = [ pkgs.xdg-desktop-portal-hyprland ];
  };

  # Load NVIDIA driver for Xorg and Wayland
  services.xserver.videoDrivers = [ "nvidia" ];

  hardware.nvidia = {
    # Modesetting is required.
    modesetting.enable = true;

    # Nvidia power management.
    powerManagement.enable = false;
    powerManagement.finegrained = false;

    open = false;
    nvidiaSettings = true;
    package = config.boot.kernelPackages.nvidiaPackages.stable;

    # Setup NVIDIA PRIME (Hybrid Graphics) offload
    prime = {
      offload = {
        enable = true;
        enableOffloadCmd = true;
      };
      # Bus ID of the Intel GPU
      intelBusId = "PCI:0:2:0";
      # Bus ID of the NVIDIA GPU
      nvidiaBusId = "PCI:1:0:0";
    };
  };

  # Enable networking
  networking.networkmanager.enable = true;

  # Set your time zone.
  time.timeZone = "Asia/Kolkata";

  # Select internationalisation properties.
  i18n.defaultLocale = "en_IN";

  i18n.extraLocaleSettings = {
    LC_ADDRESS = "en_IN";
    LC_IDENTIFICATION = "en_IN";
    LC_MEASUREMENT = "en_IN";
    LC_MONETARY = "en_IN";
    LC_NAME = "en_IN";
    LC_NUMERIC = "en_IN";
    LC_PAPER = "en_IN";
    LC_TELEPHONE = "en_IN";
    LC_TIME = "en_IN";
  };

  # Enable the GNOME Desktop Environment.
  services.displayManager.gdm.enable = true;
  services.desktopManager.gnome.enable = true;

  # Configure keymap in X11
  services.xserver.xkb = {
    layout = "us";
    variant = "";
  };

  # Enable CUPS to print documents.
  services.printing.enable = true;

  # Enable sound with pipewire.
  services.pulseaudio.enable = false;
  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
  };

  virtualisation.docker.enable = true;

  users.users."ms" = {
    isNormalUser = true;
    description = "ms";
    extraGroups = [ "networkmanager" "wheel" "docker" ];
    packages = with pkgs; [
    ];
  };

  services.postgresql = {
    enable = true;
    ensureDatabases = [ "ms" ];
    authentication = pkgs.lib.mkOverride 10 ''
      #type database  DBuser  auth-method
      local all       all     trust
      # IPv4 local connections:
      host  all       all     127.0.0.1/32   trust
      # IPv6 local connections:
      host  all       all     ::1/128        trust
    '';
  };

  # Use Modern Standby (s2idle) instead of deep sleep so the RGB controller doesn't lose power and crash
  boot.kernelParams = [ "mem_sleep_default=s2idle" ];

  # Install firefox.
  programs.firefox.enable = true;

  # Allow unfree packages
  nixpkgs.config.allowUnfree = true;
  programs.nix-ld.enable = true;

  nixpkgs.overlays = [
    (final: prev: {
      mongodb-compass = prev.mongodb-compass.overrideAttrs (old: {
        buildCommand = builtins.replaceStrings
          [ "wrapGAppsHook $out/bin/mongodb-compass" ]
          [ "output=out wrapGAppsHook" ]
          old.buildCommand;
      });
    })
  ];

  # Enable ollama
  services.ollama.enable = true;

  # Enable Steam services
  programs.steam = {
    enable = true;
    remotePlay.openFirewall = true;
    dedicatedServer.openFirewall = true;
  };

  # Enable VirtualBox
  virtualisation.virtualbox.host.enable = true;
  users.extraGroups.vboxusers.members = [ "ms" ];

  # Fonts required by Revo Shell and modern Wayland setups
  fonts.packages = with pkgs; [
    nerd-fonts.jetbrains-mono
    nerd-fonts.fira-code
    material-symbols
    font-awesome
    noto-fonts
    noto-fonts-color-emoji
  ];

  # List packages installed in system profile
  environment.systemPackages = with pkgs; [
    # Power mode switcher
    (writeScriptBin "powermode" (builtins.readFile ./power-modes/powermode))

    # User Applications & Dev Tools
    obs-studio
    discord
    pkgs.mongodb-compass
    pkgs.codex
    kiro-cli
    (btop.override { cudaSupport = true; })
    pkgs.neovim
    pkgs.libreoffice-fresh
    nodejs
    vscode
    spotify
    kitty
    git
    vim
    wget
    efibootmgr

    # Revo Shell & Quickshell Engine
    quickshell
    swww
    awww
    matugen
    cliphist
    wl-clipboard
    hypridle
    hyprlock
    hyprpolkitagent
    hyprsunset
    hyprpicker
    hyprshot
    grim
    slurp
    swappy
    wf-recorder
    brightnessctl
    playerctl
    swayosd
    cava
    fastfetch
    socat
    jq
    zenity
    wtype
    easyeffects
    pavucontrol
    libnotify
    pywal
    rofi
    imagemagick
    psmisc
    fish
    qt6.qt5compat
    qt6.qtpositioning
    qt6.qtmultimedia
    kdePackages.syntax-highlighting
    kdePackages.kirigami

    # Python Environment with libraries required by Quickshell & Hypr scripts
    (python3.withPackages (ps: with ps; [
      pillow
      materialyoucolor
      requests
      click
      loguru
      numpy
      psutil
    ]))
  ];

  # ── Power-Mode Specialisations ──────────────────────────────────
  # Two boot/runtime profiles: "performance" and "powersave"
  # Switch live:  sudo powermode performance
  #               sudo powermode powersave
  # Or rebuild:   sudo nixos-rebuild switch --specialisation performance
  specialisation = {
    performance.configuration = import ./power-modes/performance.nix;
    powersave.configuration    = import ./power-modes/powersave.nix;
  };

  system.stateVersion = "26.05";
}
