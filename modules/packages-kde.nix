{ config, pkgs, lib, ... }:
{
  environment.systemPackages = with pkgs; [

  ## ======================
  ## KDE alati
  ## ======================
    kdePackages.dolphin-plugins
    kdePackages.filelight        # Statistika iskorišćenosti diskova
    kdePackages.isoimagewriter   # Pisanje ISO na USB
    kdePackages.kamoso           # Kamera
    kdePackages.kcalc            # Digitron
    kdePackages.kcharselect      # Alat za posebne karaktere
    kdePackages.kcolorchooser    # Birač boja
    kdePackages.kdialog          # notifikacije
    kdePackages.kget             # Menadžer preuzimanja
    kdePackages.kjournald        # system journal management
    kdePackages.kompare          # Graphical File Differences Tool
    kdePackages.ktouch           # Touch Typing Tutor
    kdePackages.marknote         # note taking app
    kdePackages.partitionmanager # Uređivač particija
    kdePackages.spectacle        # Screenshot capture utility
    kdePackages.skanlite
    kdePackages.skanpage         # aplikacija za skeniranje
    kdePackages.sweeper

  ## ======================
  ## Editori / Tekst
  ## ======================
    #kdePackages.kate        # Tekst editor

  ## ======================
  ## Video montaža
  ## ======================
    kdePackages.kdenlive    # video montaža

  ## ======================
  ## Igre
  ## ======================
    kdePackages.kmahjongg   # Mahjongg Solitaire
    kdePackages.kmines      # Minesweeper
    kdePackages.kpat        # Solitaire


  ];
}
## -------- 23 paketa
