{ inputs, pkgs, ... }:

{
  boot.plymouth = {
    enable = true;
    };
  boot.kernelParams = [ "quiet" "splash" ];
  boot.consoleLogLevel = 0;
  # AMD
  boot.initrd.kernelModules = [ "amdgpu" ];
}


