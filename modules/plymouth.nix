{ inputs, pkgs, ... }:
let
  nixPackages = inputs.nix-packages.packages.${pkgs.stdenv.hostPlatform.system};
in
{
  boot.plymouth = {
    enable = true;
    theme = "nixos-chase-glitch";
    themePackages = [
      (nixPackages.plymouth-nixos-chase-glitch.override {
        settings = { glitch = 2; height = 400; };
      })
    ];
  };
  boot.kernelParams = [ "quiet" "splash" ];
  boot.consoleLogLevel = 0;
  # AMD
  boot.initrd.kernelModules = [ "amdgpu" ];
}


