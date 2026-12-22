
{ config, pkgs, lib, ... }:
{

  #=========================================================
  #     Aliasi
  #=========================================================
  programs.bash.shellAliases = {
  edit = "sudo nano /home/borko/.nixos-config/configuration.nix";
  switch = "(cd ~/.nixos-config && git add -A && nix flake update && sudo nixos-rebuild switch --flake .#nixos && touch ~/.local/share/nixos-last-upgrade)";
  rebuild = "(cd ~/.nixos-config && git add -A && sudo nixos-rebuild switch --flake .#nixos)";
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
  backup = "restic -r rclone:proton:nixos -o rclone.connections=2 backup \"/home/borko/Documents/Obsidian Vault\" \"/home/borko/.local/bin\" \"/home/borko/.config/fastfetch\" \"/home/borko/.config/systemd\"";
  kde = "restic -r rclone:proton:kde -o rclone.connections=2 backup -v /home/borko/.config/plasma-org.kde.plasma.desktop-appletsrc /home/borko/.config/plasmashellrc /home/borko/.config/plasmarc /home/borko/.config/kdeglobals /home/borko/.config/kdedefaults /home/borko/.config/plasma-workspace /home/borko/.local/share/plasma /home/borko/.local/share/aurorae /home/borko/.local/share/color-schemes /home/borko/.local/share/icons /home/borko/.local/share/wallpapers/";
};

programs.bash.interactiveShellInit = ''
  srebuild() (
    cd ~/.nixos-config && git add -A || exit 1

    p=$(nix flake archive --json | nix run nixpkgs#jq -- -r '.inputs | del(.nixpkgs, .lanzaboote) | .. | .path? // empty')
    [ -n "$p" ] || { echo "Nema putanja za skeniranje, prekidam."; exit 1; }

    echo "Skeniram GitHub inpute..."
    clamscan -r -i $p || { echo "Skeniranje nije prošlo, nema rebuilda."; exit 1; }

    git add -A && sudo nixos-rebuild switch --flake .#nixos
  )
'';


}
