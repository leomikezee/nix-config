# Ad-hoc file sharing; keep the CLI and its default port together.
{pkgs, ...}: {
  networking.firewall.allowedTCPPorts = [8080];

  home-manager.sharedModules = [
    {home.packages = [pkgs.miniserve];}
  ];
}
