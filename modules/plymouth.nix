{ inputs, pkgs, ... }:

{
  boot.plymouth.enable = true;

  # zadrži samo ono što odgovara tvojoj grafičkoj
  boot.initrd.kernelModules = [ "amdgpu" ];   # AMD
  # boot.initrd.kernelModules = [ "i915" ];   # Intel
  # boot.initrd.kernelModules = [ "nvidia" "nvidia_modeset" "nvidia_uvm" "nvidia_drm" ];  # NVIDIA, vlasnički driver

  boot.kernelParams = [ "quiet" "rd.systemd.show_status=false" "rd.udev.log_level=3" ];
  boot.consoleLogLevel = 0;
  #systemd.services.plymouth-quit.serviceConfig.ExecStartPre = "${pkgs.coreutils}/bin/sleep 3";
}
