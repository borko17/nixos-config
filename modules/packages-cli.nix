{ config, pkgs, lib, ... }:
{
  environment.systemPackages = with pkgs; [

  ## ======================
  ## Sistem alati / CLI alati
  ## ======================
    vim                # (Vim editor). Nano je već instaliran kao podrazumjevani.
    bash
    fastfetch          # info o sistemu
    fortune
    htop               # Interactive process viewer
    jq                 # vreme za novi NixOS u notifikaciji
    libnotify          # za notifikacije o automatskom ažuriranju
    nix                # Nix package manager
    nh                 # Čišćenje NixOS-a: sudo nh clean all --ask
#    python3Minimal
    python313
    python314
    python314Packages.pillow
    pv                 # Pipe Viewer - progress bar za pipe
    rsync              # Napredno kopiranje (resume, diff, progress)
    iotop              # Pokazuje koji procesi najviše koriste disk
    wget               # preuzimanje fajlova
    unzip

  ## ======================
  ## Secure Boot / Firmware
  ## ======================
    sbctl              # Secure Boot key manager

  ## ======================
  ## Sistem / dijagnostika
  ## ======================
    vulkan-tools       # Vulkan dijagnostika (Bottles / Flatpak GPU)
    dconf-editor
    ignition           # Startup aplikacija
    inspector          # Informacije o sistemu
    systemdgenie

  ];
}

  ## ------------------- 21 paketa
