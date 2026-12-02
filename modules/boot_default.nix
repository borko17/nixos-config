{ config, pkgs, lib, ... }:
{

  #=========================================================
  #     Bootloader
  #=========================================================
  boot.loader.systemd-boot = {
  enable = lib.mkForce true;
  #configurationLimit = 10;
  };
}
