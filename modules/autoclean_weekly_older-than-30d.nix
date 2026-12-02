{ config, pkgs, lib, ... }:
{

  #=========================================================
  #     Automatsko čišćenje
  #=========================================================
  nix.gc = {
  automatic = true;
  dates = "weekly";
  options = "--delete-older-than 30d";
  };

}
