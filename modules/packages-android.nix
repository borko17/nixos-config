{ config, pkgs, lib, ... }:
{
  environment.systemPackages = with pkgs; [
    android-studio
    android-tools      # flešovanje romova
  ];
}
