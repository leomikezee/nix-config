# Session: niri compositor with Dux Modular Shell
{pkgs, ...}: {
  imports = [./default.nix];

  services.greetd = {
    enable = true;
    useTextGreeter = true;
    settings = {
      default_session = {
        command = "${pkgs.tuigreet}/bin/tuigreet --time --remember --remember-user-session --cmd niri-session";
        user = "greeter";
      };
    };
  };

  services.xserver.desktopManager.runXdgAutostartIfNone = true;

  xdg.portal.config.niri."org.freedesktop.impl.portal.FileChooser" = ["luciole" "gtk"];

  programs.dux-shell.enable = true;

  programs.niri.enable = true;

  home-manager.sharedModules = [
    {xdg.configFile."niri/config.kdl".source = ../../dotfiles/niri/config.kdl;}
  ];
}
