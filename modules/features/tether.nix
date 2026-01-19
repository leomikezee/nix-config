# iPhone bridge; the app and the daemon port it listens on.
{pkgs, ...}: {
  networking.firewall.allowedTCPPorts = [5134];

  home-manager.sharedModules = [
    {home.packages = [pkgs.tether];}
  ];
}
