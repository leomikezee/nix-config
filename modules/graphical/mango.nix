# Session: Mango Wayland compositor with Mangobar and fuzzel
{
  config,
  inputs,
  pkgs,
  ...
}: {
  imports = [
    ./default.nix
    inputs.mango.nixosModules.mango
  ];

  security.pam.services = {
    greetd.enableGnomeKeyring = true;
    swaylock = {};
  };

  services.gnome = {
    gcr-ssh-agent.enable = true;
    gnome-keyring.enable = true;
  };

  services.greetd = {
    enable = true;
    useTextGreeter = true;
    settings = {
      default_session = {
        command = "${pkgs.tuigreet}/bin/tuigreet --time --remember --remember-user-session --sessions ${config.services.displayManager.sessionData.desktops}/share/wayland-sessions --cmd mango";
        user = "greeter";
      };
    };
  };

  xdg.portal.config.mango."org.freedesktop.impl.portal.FileChooser" = ["luciole" "gtk"];

  programs.mango = {
    enable = true;
    package = inputs.mango.packages.${pkgs.stdenv.hostPlatform.system}.default.overrideAttrs (old: {
      patches = (old.patches or []) ++ [../../patches/mango-wheel-shortcuts-inhibit.patch];
    });
  };

  home-manager.sharedModules = [../home/graphical/mango.nix];
}
