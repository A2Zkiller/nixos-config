{
  self,
  inputs,
  ...
}: {
  flake.nixosModules.general = {
    pkgs,
    lib,
    config,
    ...
  }: let
    selfpkgs = self.packages.${pkgs.stdenv.hostPlatform.system};
    user = config.preferences.user.name;
  in {
    imports = [
      self.nixosModules.nix
      self.nixosModules.base
      self.nixosModules.gpg

      self.nixosModules.perl

      self.nixosModules.hjem
    ];

    users.users.${user} = {
      isNormalUser = true;
      description = "${user}'s account";
      extraGroups = ["wheel" "networkmanager"];

      initialPassword = "12345";

      shell = selfpkgs.myFish;
    };

    services.udisks2.enable = true;

    time.timeZone = lib.mkDefault "America/New_York";

    environment.systemPackages = [
      selfpkgs.open-editor-script
    ];

    environment.variables = {
      EDITOR = lib.mkDefault "hx";
    };

    environment.sessionVariables = {
      XDG_CACHE_HOME = "$HOME/.cache";
      XDG_CONFIG_HOME = "$HOME/.config";
      XDG_DATA_HOME = "$HOME/.local/share";
      XDG_STATE_HOME = "$HOME/.local/state";
    };

    networking.networkmanager.enable = true;

    nixpkgs.config.permittedInsecurePackages = [
      # FIX: Insecure Package
      "firefox-esr-140-bin-unwrapped-140.17.0esr"
    ];

    documentation.man.cache.enable = true;
  };
}
