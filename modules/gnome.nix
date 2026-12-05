
{ config, pkgs, lib, ... }:
{

  # Enable the GNOME Desktop Environment.
  services.displayManager.gdm.enable = true;
  services.desktopManager.gnome.enable = true;

  programs.dconf.profiles.user.databases = [
  {
    settings."org/gnome/desktop/interface".cursor-theme = "Adwaita";
  }
];

  # List packages installed in system profile. To search, run:
  # $ nix search wget
  environment.systemPackages = with pkgs; [
  ## ======================
  ## GNOME
  ## ======================
    gnome-boxes qemu_kvm qemu bridge-utils libvirt virt-manager
    gnome-software
    gnome-tweaks
    gnome-terminal

  ## ======================
  ## GNOME Ekstenzije
  ## ======================
    gnomeExtensions.add-to-desktop
    gnomeExtensions.appindicator
    gnomeExtensions.arcmenu
    gnomeExtensions.bing-wallpaper-changer
    gnomeExtensions.caffeine
    gnomeExtensions.dash-to-panel
    gnomeExtensions.desktop-icons-ng-ding
    gnomeExtensions.night-light-slider-updated
    gnomeExtensions.privacy-settings-menu
    gnomeExtensions.reboottouefi
    gnomeExtensions.system-monitor

     ];


}
