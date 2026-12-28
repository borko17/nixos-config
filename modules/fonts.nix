
{ config, pkgs, lib, ... }:
{

#=========================================================
  #     Fontovi
  #=========================================================
  fonts.packages = with pkgs; [
  #nerd-fonts.jetbrains-mono
  #nerd-fonts.droid-sans-mono
  noto-fonts
  nerd-fonts.hack
  # druge opcije: nerd-fonts.fira-code, nerd-fonts.hack, nerd-fonts.meslo-lg, nerd-fonts.symbols-only
  ];



}
