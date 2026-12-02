{ config, pkgs, lib, ... }:
{
  environment.systemPackages = with pkgs; [
    losslesscut-bin         # lossless video/audio editing  ### ELECTRON ###
    obsidian                # aplikacija za vođenje bilješki  ### ELECTRON ###
    upscayl                 # AI Image Upscaler            ### ELECTRON ###
  ];
}
