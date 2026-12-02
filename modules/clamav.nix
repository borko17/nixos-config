
{ config, pkgs, lib, ... }:
{

  services.clamav = {
    daemon.enable = true;   # clamd - pokreće se kao servis, drži bazu u memoriji
    updater.enable = true;  # freshclam - automatski ažurira virusne baze
  };
}
