{ inputs, pkgs, ... }:
let
  nixPackages = inputs.nix-packages.packages.${pkgs.stdenv.hostPlatform.system};
in
{
  boot.plymouth = {
    theme = "nixos-chase-glitch";
    themePackages = [
      (nixPackages.plymouth-nixos-chase-glitch.override {
        settings = { glitch = 2; height = 400; };
      })    
    ];
  };
}


