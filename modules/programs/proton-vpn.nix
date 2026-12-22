{
  self,
  inputs,
  ...
}: {
  flake.nixosModules.proton-vpn = {config, ...}: let
    user = config.preferences.user.name;
  in {
    networking.wg-quick.interfaces.protonvpn.configFile = "/home/${user}/.config/protonvpn.conf";
  };
}
