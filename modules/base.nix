# Every host imports this, including headless servers.
# Only add configuration that a machine without a screen needs.
{
  config,
  inputs,
  lib,
  pkgs,
  stateVersion,
  vars,
  ...
}: let
  # Read binary cache settings from the flake's nixConfig.
  caches = (import ../flake.nix).nixConfig;
in {
  imports = [./features/miniserve.nix];

  system.stateVersion = stateVersion;

  nixpkgs.config.allowUnfree = true;
  nixpkgs.overlays = [inputs.cairn.overlays.default];

  nix = {
    settings = {
      experimental-features = ["flakes" "nix-command"];
      trusted-users = [vars.username];
      builders-use-substitutes = true;
      substituters = caches.extra-substituters;
      trusted-public-keys = caches.extra-trusted-public-keys;
    };

    optimise.automatic = true;
  };

  # Filesystem administration and rescue tools used by root.
  environment.systemPackages = with pkgs; [
    bindfs
    fuse3
    wget
  ];

  zramSwap.enable = true;

  boot = {
    loader = {
      systemd-boot = {
        enable = true;
        configurationLimit = 10;
        editor = false;
      };
      efi.canTouchEfiVariables = true;
    };
  };

  security.sudo.wheelNeedsPassword = lib.mkDefault false;

  time.timeZone = lib.mkDefault "America/Toronto";

  i18n = {
    defaultLocale = "en_US.UTF-8";
    extraLocales = ["zh_CN.UTF-8/UTF-8"];
  };

  users.users.${vars.username} = {
    shell = pkgs.fish;
    isNormalUser = true;
    description = vars.fullName;
    extraGroups = ["wheel"];
    openssh.authorizedKeys.keys = vars.sshKeys;
  };

  networking.nftables.enable = true;

  services.bootvine.enable = true;

  services.btrfs.autoScrub = lib.mkIf (config.fileSystems."/".fsType == "btrfs") {
    enable = true;
    fileSystems = ["/"];
  };

  services.fwupd.enable = true;

  services.openssh = {
    enable = true;
    settings = {
      PasswordAuthentication = false;
      KbdInteractiveAuthentication = false;
      PermitRootLogin = "no";
    };
  };

  services.tailscale.enable = true;

  programs.fish.enable = true;

  programs.nh = {
    enable = true;
    flake = "/home/${vars.username}/Repositories/nix-config";
    clean = {
      enable = true;
      extraArgs = "--keep-since 7d --no-gcroots";
    };
  };

  home-manager.sharedModules = [./home/base.nix];
}
