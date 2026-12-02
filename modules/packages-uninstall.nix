
{ config, pkgs, lib, ... }:
{

  #=========================================================
  #     Deinstalacija pojedinih paketa
  #=========================================================

  #environment.gnome.excludePackages = with pkgs; [ ];
  services.xserver.excludePackages = with  pkgs; [ xterm ];


}
