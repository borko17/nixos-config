{ config, pkgs, lib, ... }:
{
  environment.systemPackages = with pkgs; [

  ## ======================
  ## Kancelarija
  ## ======================
    libreoffice             # private, free and open source office suite
   # onlyoffice-desktopeditors

  ## ======================
  ## Bilješke / Organizacija
  ## ======================
    #affine                  # Zamjena za Obsidian
    #calibre

  ## ======================
  ## Arhiviranje / fajlovi
  ## ======================
    peazip                  # File and archive manager

  ## ======================
  ## Internet / komunikacija
  ## ======================
    ocs-url                 # Open Collaboration System (DE store)
    qbittorrent             # BitTorrent client
    rclone                  # Potrebno za automatski Google backup
    restic                  # Potrebno za automatski Google backup

  ## ======================
  ## Skeniranje
  ## ======================
    sane-backends                # drajveri za skenere (SANE)
    simple-scan

  ## ======================
  ## AppImage / disk alati
  ## ======================
    appimage-run                 # pokretanje AppImage
    impression                   # pisanje image-a na disk

  ];
}
## -------- 11 paketa
