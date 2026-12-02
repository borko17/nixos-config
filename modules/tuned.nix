
{ config, pkgs, lib, ... }:
{

  # Tuned umjesto power-profiles-daemon (Dodaje Performance u Power Mode)
  services.power-profiles-daemon.enable = false;

  services.tuned.enable = true;
  services.tuned.settings.dynamic_tuning = true;

}
