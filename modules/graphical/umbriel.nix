# Session: umbriel compositor with noctalia
{
  inputs,
  pkgs,
  ...
}: {
  imports = [
    ./default.nix
    inputs.umbriel.nixosModules.default
  ];

  security.pam.services.greetd.enableGnomeKeyring = true;

  services.gnome = {
    gcr-ssh-agent.enable = true;
    gnome-keyring.enable = true;
  };

  services.greetd = {
    enable = true;
    useTextGreeter = true;
    settings = {
      default_session = {
        command = "${pkgs.tuigreet}/bin/tuigreet --time --remember --remember-user-session --cmd start-umbriel";
        user = "greeter";
      };
    };
  };

  services.xserver.desktopManager.runXdgAutostartIfNone = true;

  programs.noctalia = {
    package = inputs.noctalia.packages.${pkgs.stdenv.hostPlatform.system}.default;
    enable = true;
    recommendedServices.enable = true;
    systemd.enable = true;
  };

  programs.umbriel.enable = true;

  home-manager.sharedModules = [../home/graphical/umbriel.nix];
}
