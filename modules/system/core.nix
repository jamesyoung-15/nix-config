{ config, pkgs, lib, ... }:
{
  # Enable networking
  networking.networkmanager.enable = true;

  # Default time zone; hosts that enable automatic-timezoned override this to null.
  time.timeZone = lib.mkDefault "America/New_York";

  # Select internationalisation properties.
  i18n.defaultLocale = "en_US.UTF-8";

  # file mounting permissions
  services.devmon.enable = true;
  services.gvfs.enable = true;
  services.udisks2.enable = true;

  # Enable the OpenSSH daemon.
  services.openssh.enable = true;

  programs.neovim = {
    enable = true;
    defaultEditor = true;
  };

  # Allow unfree packages
  nixpkgs.config.allowUnfree = true;

  # enable flakes
  nix.settings.experimental-features = [
    "nix-command"
    "flakes"
  ];

  programs.nix-ld.enable = true;

  # force password prompt to be in terminal: https://github.com/NixOS/nixpkgs/issues/24311
  programs.ssh.askPassword = "";

  # System-wide packages
  environment.systemPackages = with pkgs; [
    # essential cli tools
    git
    lazygit
    curl
    wget
    vim
    tlrc
    tmux
    screen
    tree
    parallel
    ripgrep
    fd
    fzf

    # neovim build deps (treesitter parsers, telescope-fzf-native)
    gcc
    gnumake
    tree-sitter
    unzip

    # file utils
    killall
    findutils
    rename
    file
    zip
    p7zip
    unrar
    ffmpeg-full

    # monitoring tools
    htop
    btop
    lm_sensors
    smartmontools
    nvme-cli

    # networking tools
    nmap
    iperf
    iperf2
    dig
    wireguard-tools
    tcpdump

    # others
    picocom
    socat
  ];
}
