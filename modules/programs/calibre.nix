{self, ...}: {
  flake.nixosModules.calibre = {pkgs, ...}: {
    # Note: Udisks2 should already be enabled in features/general.nix
    environment.systemPackages = [
      pkgs.calibre
    ];

    fonts.packages = [
      pkgs.atkinson-hyperlegible
    ];
  };
}
