# Mouse and keyboard sharing; keep the app and its default UDP port together.
{pkgs, ...}: {
  networking.firewall.allowedUDPPorts = [4242];

  home-manager.sharedModules = [
    {home.packages = [pkgs.lan-mouse];}
  ];
}
