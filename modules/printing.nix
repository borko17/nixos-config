
{ config, pkgs, lib, ... }:
{


  #=========================================================
  #     Enable CUPS to print documents
  #=========================================================
  services.printing = {
    enable = true;

    drivers = [
      pkgs.canon-cups-ufr2
    ];
  };

  hardware.sane.enable = true;

  services.avahi = {
    enable = true;
    nssmdns4 = true;
    openFirewall = true;
  };
}
