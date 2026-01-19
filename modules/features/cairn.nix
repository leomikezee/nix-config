# Cairn web app. The CLI comes from modules/home/base.nix; the NixOS module
# adds the system service, the LAN listener and the firewall rule.
{
  inputs,
  vars,
  ...
}: {
  imports = [inputs.cairn.nixosModules.default];

  services.cairn-serve = {
    enable = true;
    listen = "0.0.0.0:4127";
    openFirewall = true;
    tokenFile = "/home/${vars.username}/Repositories/vault/.cairn-token";
    user = vars.username;
    vault = "/home/${vars.username}/Repositories/vault";
  };
}
