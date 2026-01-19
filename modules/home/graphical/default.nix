# Home config for hosts with a screen. Registered by modules/graphical/default.nix.
{
  inputs,
  pkgs,
  ...
}: let
  fcitx5-vinput = inputs.fcitx5-vinput.packages.${pkgs.stdenv.hostPlatform.system}.default;
in {
  imports = [inputs.luciole.homeModules.default];

  home.packages = with pkgs; [
    adwaita-icon-theme
    brightnessctl
    libimobiledevice # iOS client tools; services.usbmuxd remains in NixOS
    playerctl
    wl-clipboard-rs
    xdg-terminal-exec
    xwayland-satellite
    zellij
  ];

  home.pointerCursor = {
    enable = true;
    gtk.enable = true;
    package = pkgs.apple-cursor;
    name = "macOS";
    size = 24;
    x11.enable = true;
  };

  programs.kitty = {
    enable = true;
    font = {
      name = "Fira Code";
      size = 12;
    };
    quickAccessTerminalConfig = {
      lines = 48;
      margin_left = 512;
      margin_right = 512;
    };
    settings = {
      disable_ligatures = "cursor";
    };
    shellIntegration.enableFishIntegration = true;
  };

  programs.luciole.enable = true;

  i18n.inputMethod = {
    enable = true;
    type = "fcitx5";
    fcitx5 = {
      waylandFrontend = true;
      systemd.enable = true;
      addons = with pkgs; [
        fcitx5-fluent
        fcitx5-gtk
        (fcitx5-rime.override {
          rimeDataPkgs = [pkgs.rime-ice];
        })
        fcitx5-vinput
        kdePackages.fcitx5-qt
      ];
      settings.inputMethod = {
        "Groups/0" = {
          Name = "Default";
          "Default Layout" = "us";
          DefaultIM = "keyboard-us";
        };
        "Groups/0/Items/0".Name = "keyboard-us";
        "Groups/0/Items/1".Name = "rime";
      };
    };
  };

  services.gpg-agent.pinentry.package = pkgs.pinentry-gnome3;

  services.network-manager-applet.enable = true;

  xdg.dataFile."fcitx5/rime/default.custom.yaml".source = ../../../dotfiles/rime/default.custom.yaml;

  xdg.mimeApps = {
    enable = true;
    defaultApplications."inode/directory" = ["dev.noctalia.luciole.desktop"];
  };

  xsession.preferStatusNotifierItems = true;
}
