{
  flake.nixosModules.perl = {pkgs, ...}: {
    environment.systemPackages = [
      pkgs.perl 

      pkgs.perlnavigator
      pkgs.perlPackages.PerlCritic
      pkgs.perlPackages.PerlTidy
    ];
  };
}
