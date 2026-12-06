
{ config, pkgs, lib, ... }:
{

  #=========================================================
  #     Izbor kernela
  #=========================================================
  boot.kernelPackages = pkgs.linuxPackages;
  #boot.kernelPackages = pkgs.linuxPackages_6_12;
  #boot.kernelPackages = pkgs.linuxPackages_xanmod_stable;
  #boot.kernelPackages = pkgs.linuxPackages_latest;
  #boot.kernelPackages = pkgs.linuxPackages_zen;
  #boot.kernelPackages = pkgs.linuxPackages_lqx;
  #boot.kernelPackages = pkgs.linuxPackages_xanmod;


}
