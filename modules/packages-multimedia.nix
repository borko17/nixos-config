{ config, pkgs, lib, ... }:
{
  environment.systemPackages = with pkgs; [

  ## ======================
  ## Multimedija / Video
  ## ======================
    audacity                # audio obrada
    ffmpeg-full             # audio/video alati
    #haruna                  # video player (Qt/QML/libmpv)
    vlc                     # multimedijalni plejer

  ## ======================
  ## Grafika / Dizajn
  ## ======================
    gimp3                   # raster grafika
    gimp-with-plugins
    image_optim             # optimizacija slika
    inkscape                # vektorska grafika
    #krita                   # digital painting


  ];
}
## --------- 8 paketa
