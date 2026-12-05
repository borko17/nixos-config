# Edit this configuration file to define what should be installed on
# your system.  Help is available in the configuration.nix(5) man page
# and in the NixOS manual (accessible by running ‘nixos-help’).

{ config, pkgs, lib, ... }:


{
    imports = [ 
    # --- Hardver
    ./hardware-configuration.nix
    ./modules/kernel-configuration.nix

    # --- Boot
    #./modules/boot_default.nix
    ./modules/lanzaboote.nix
    ./modules/plymouth.nix

    # --- Skripte
    ./modules/dirty.nix

    # --- on/off
    ./modules/sound.nix   # ako se isključi, nema zvuka 
    ./modules/no-sudo.nix
    ./modules/autoclean_weekly_older-than-30d.nix
    ./modules/auto-optimise-store.nix
    ./modules/automatic-login.nix
    ./modules/bluetooth.nix
    ./modules/enable-flatpak.nix
    ./modules/unfree-packages.nix
    ./modules/nix-command.nix
    ./modules/virt-manager.nix
    ./modules/printing.nix
    #./modules/clamav.nix   

    # --- Paketi (po kategorijama) ---
    ./modules/packages-cli.nix
    ./modules/packages-kde.nix
    ./modules/packages-multimedia.nix
    ./modules/packages-office.nix
    ./modules/packages-dev.nix
    ./modules/packages-electron.nix
    ./modules/packages-firefox.nix   
    ./modules/packages-uninstall.nix 
    ./modules/packages-android.nix

    # --- DE (samo jedno)
    # Najprije izaći iz DE pomoću Ctrl+Alt+F2 (F2-F5) i prijaviti se.
    ./modules/kde-plasma.nix
    #./modules/gnome.nix
    #./modules/cinnamon.nix

    # --- X11 windowing system 
    ./modules/xserver.nix

    # --- Virtualizacija (samo jedno)
    ./modules/virtualisation-docker.nix

    # --- Power Management daemons (samo jedno ili ništa = power-profiles-daemon)
    ./modules/tuned.nix
    #./modules/tlp.nix
    #./modules/auto-cpufreq.nix
    #./modules/thermald.nix


    ];


  #=========================================================
  #     Aliasi
  #=========================================================
  programs.bash.shellAliases = {
  edit = "sudo nano /home/borko/.nixos-config/configuration.nix";
  switch = "(cd ~/.nixos-config && nix flake update && sudo nixos-rebuild switch --flake .#nixos && touch /home/borko/.local/share/nixos-last-upgrade)";
  push = "git -C /home/borko/.nixos-config add -A && git -C /home/borko/.nixos-config commit -m \"flake update $(date +%Y%m%d%H%M)\"; git -C /home/borko/.nixos-config push";
  update = "switch && push";
  flake = "sudo nano /home/borko/.nixos-config/flake.nix";
  modules = "cd /home/borko/.nixos-config/modules && ls";
  garbage = "sudo nh clean all && sudo nix-collect-garbage -d && switch";
  ver = "DEBUG_NOTIFY=1 bash ~/.local/bin/nixos_check_notify.sh";
  c = "clear";
  sn = "shutdown now";
  ins = "nix-shell -p";
  nano = "sudo nano";
  zr = "restic -r rclone:proton:zive-reci -o rclone.connections=2 backup \"/home/borko/Pictures/Живе Речи\"";
  zr-check = "restic -r rclone:proton:zive-reci check";
  backup = "restic -r rclone:proton:nixos -o rclone.connections=2 backup 
  \"/home/borko/Documents/Obsidian Vault\" 
  \"/home/borko/.local/bin\"
  \"/home/borko/.config/fastfetch\"";
};

  #=========================================================
  #     Fontovi
  #=========================================================
  fonts.packages = with pkgs; [
  nerd-fonts.jetbrains-mono
  nerd-fonts.droid-sans-mono
  noto-fonts
  # druge opcije: nerd-fonts.fira-code, nerd-fonts.hack, nerd-fonts.meslo-lg, nerd-fonts.symbols-only
  ];


  #=========================================================
  #     Izbor kernela
  #=========================================================
  boot.kernelPackages = pkgs.linuxPackages;
  #boot.kernelPackages = pkgs.linuxPackages_6_12;
  #boot.kernelPackages = pkgs.linuxPackages_xanmod_stable;
  #boot.kernelPackages = pkgs.linuxPackages_latest;
  #boot.kernelPackages = pkgs.linuxPackages_zen;
  #boot.kernelPackages = pkgs.linuxPackages_lqx;
  #boot.kernelPackages = pkgs.linuxPackages_xanmod;


  # Enable networking
  networking.networkmanager.enable = true;
  networking.hostName = "nixos"; # Define your hostname.
  # networking.wireless.enable = true;  # Enables wireless support via wpa_supplicant.

  # Configure network proxy if necessary
  # networking.proxy.default = "http://user:password@proxy:port/";
  # networking.proxy.noProxy = "127.0.0.1,localhost,internal.domain";

  # Set your time zone.
  time.timeZone = "Europe/Sarajevo";

  # Select internationalisation properties.
  i18n.defaultLocale = "en_US.UTF-8";

  i18n.extraLocaleSettings = {
    LC_ADDRESS = "bs_BA.UTF-8";
    LC_IDENTIFICATION = "bs_BA.UTF-8";
    LC_MEASUREMENT = "bs_BA.UTF-8";
    LC_MONETARY = "bs_BA.UTF-8";
    LC_NAME = "bs_BA.UTF-8";
    LC_NUMERIC = "bs_BA.UTF-8";
    LC_PAPER = "bs_BA.UTF-8";
    LC_TELEPHONE = "bs_BA.UTF-8";
    LC_TIME = "bs_BA.UTF-8";
  };

  # Configure keymap in X11
  services.xserver.xkb = {
    layout = "ba";
    variant = "";
  };


  # Enable touchpad support (enabled default in most desktopManager).
  # services.xserver.libinput.enable = true;

  # Define a user account. Don't forget to set a password with ‘passwd’.
  users.users.borko = {
    isNormalUser = true;
    description = "Borko";
    extraGroups = [ "networkmanager" "wheel" ];
    packages = with pkgs; [
      kdePackages.kate
    #  thunderbird
    ];
  };


  #=========================================================
  #     Flakes
  #=========================================================

  nix.settings.experimental-features = [ "nix-command" "flakes" ];

  ####################################################################

  # Some programs need SUID wrappers, can be configured further or are
  # started in user sessions.
  # programs.mtr.enable = true;
  # programs.gnupg.agent = {
  #   enable = true;
  #   enableSSHSupport = true;
  # };

  # List services that you want to enable:

  # Enable the OpenSSH daemon.
   #services.openssh.enable = true;

  # Open ports in the firewall.
    #networking.firewall.allowedTCPPorts = [  8888  3129  ];
  # networking.firewall.allowedUDPPorts = [ ... ];
  # Or disable the firewall altogether.
   networking.firewall.enable = false;

  # This value determines the NixOS release from which the default
  # settings for stateful data, like file locations and database versions
  # on your system were taken. It‘s perfectly fine and recommended to leave
  # this value at the release version of the first install of this system.
  # Before changing this value read the documentation for this option
  # (e.g. man configuration.nix or on https://nixos.org/nixos/options.html).
  system.stateVersion = "25.11"; # Did you read the comment?

}
