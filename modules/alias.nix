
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
  garbage = "sudo nh clean all && sudo nix-collect-garbage -d && rebuild";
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
    set -o pipefail
    cd ~/.nixos-config && git add -A || exit 1

    list=$(nix flake archive --json | nix run nixpkgs#jq -- -r '.inputs | del(.nixpkgs, .lanzaboote, ."nix-packages", ."nixos-manager") | to_entries[] | .key as $k | .value | .. | .path? // empty | "\($k) \(.)"')
    [ -n "$list" ] || { echo "Nema putanja za skeniranje, prekidam."; exit 1; }

    declare -A names
    paths=()
    while read -r name path; do
      names[$path]=$name
      paths+=("$path")
    done <<< "$list"

    echo "Skeniram GitHub inpute..."
    printf 'Učitavam bazu virusa, sačekaj...'
    w=$(( ''${COLUMNS:-80} - 1 ))

    stdbuf -oL clamscan -r "''${paths[@]}" | while IFS= read -r line; do
      if [[ $line =~ ^(/nix/store/[^/:]+)/(.*)$ ]]; then
        out="[''${names[''${BASH_REMATCH[1]}]}] ''${BASH_REMATCH[2]}"
      else
        out=$line
      fi
      case $line in
        *": OK"|*": Empty file"|*": Symbolic link")
          printf '\r\033[K%s' "''${out:0:w}" ;;
        *)
          printf '\r\033[K%s\n' "$out" ;;
      esac
    done || { echo "Skeniranje nije prošlo, nema rebuilda."; exit 1; }

    git add -A && sudo nixos-rebuild switch --flake .#nixos
  )

  skeniraj() (
    set -o pipefail
    stamp=~/.local/share/skeniraj-zadnje
    mkdir -p ~/.local/share

    full=0
    if [ "$1" = "sve" ]; then full=1; shift; fi
    dirs=("$@")
    default=0
    if [ ''${#dirs[@]} -eq 0 ]; then dirs=(/home /tmp /var/tmp /root); default=1; fi

    newer=()
    if [ $default -eq 1 ] && [ $full -eq 0 ] && [ -f "$stamp" ]; then
      newer=(-cnewer "$stamp")
    fi

    sudo -v || exit 1
    list=$(mktemp); start=$(mktemp)
    trap 'rm -f "$list" "$start"' EXIT

    echo "Skeniram: ''${dirs[*]}"
    sudo find "''${dirs[@]}" -type f "''${newer[@]}" > "$list"
    [ -s "$list" ] || { echo "Nema novih fajlova."; exit 0; }
    echo "Fajlova za provjeru: $(wc -l < "$list")"

    printf 'Učitavam bazu virusa, sačekaj...'
    w=$(( ''${COLUMNS:-80} - 1 ))

    sudo stdbuf -oL clamscan --file-list="$list" | while IFS= read -r line; do
      case $line in
        *": OK"|*": Empty file")
          printf '\r\033[K%s' "''${line:0:w}" ;;
        *)
          printf '\r\033[K%s\n' "$line" ;;
      esac
    done
    rc=$?

    if [ $rc -eq 0 ] && [ $default -eq 1 ]; then
      cp --preserve=timestamps "$start" "$stamp"
    fi
    exit $rc
  )
'';





}
