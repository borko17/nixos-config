{ config, pkgs, lib, ... }:
{
environment.systemPackages = with pkgs; [
  ## ======================
  ## Skripte za dirty 
  ## ======================
  (writeShellScriptBin "usb-mode" ''
    echo 8388608 > /proc/sys/vm/dirty_background_bytes    # 8MB (umesto 20MB)
    echo 16777216 > /proc/sys/vm/dirty_bytes              # 16MB (umesto 50MB)
    echo 500 > /proc/sys/vm/dirty_writeback_centisecs     # 5s
    echo 3000 > /proc/sys/vm/dirty_expire_centisecs       # 30s
    echo "📀 USB mode: 8MB/16MB bufferi"
    echo "✅ Tačan progress bar pri kopiranju"
  '')
  (writeShellScriptBin "video-mode" ''
    echo 3 > /proc/sys/vm/dirty_background_ratio          # 491MB
    echo 10 > /proc/sys/vm/dirty_ratio                    # 1.6GB
    echo 6000 > /proc/sys/vm/dirty_writeback_centisecs    # 60s
    echo 12000 > /proc/sys/vm/dirty_expire_centisecs      # 120s
    echo "🎬 Video mode: 3%/10% (491MB/1.6GB)"
    echo "✅ Optimizovano za Kdenlive editing"
  '')
  (writeShellScriptBin "gaming-mode" ''
    echo 8 > /proc/sys/vm/dirty_background_ratio          # 1.3GB
    echo 20 > /proc/sys/vm/dirty_ratio                    # 3.2GB
    echo 8000 > /proc/sys/vm/dirty_writeback_centisecs    # 80s (umesto 100s)
    echo 16000 > /proc/sys/vm/dirty_expire_centisecs      # 160s (umesto 180s)
    echo "🎮 Gaming mode: 8%/20% (1.3GB/3.2GB)"
    echo "✅ Dobar za gaming + 4K video playback"
  '')
  (writeShellScriptBin "status-mode" ''
    echo ""
    echo "=== DIRTY PAGES STATUS ==="
    echo "Background bytes: $(cat /proc/sys/vm/dirty_background_bytes)"
    echo "Dirty bytes: $(cat /proc/sys/vm/dirty_bytes)"
    echo "Background ratio: $(cat /proc/sys/vm/dirty_background_ratio)"
    echo "Dirty ratio: $(cat /proc/sys/vm/dirty_ratio)"
    echo "Writeback centisecs: $(cat /proc/sys/vm/dirty_writeback_centisecs)"
    echo "Expire centisecs: $(cat /proc/sys/vm/dirty_expire_centisecs)"
    echo ""
    echo "=== CURRENT VALUES ==="
    grep -E "Dirty:|Writeback:" /proc/meminfo
    echo ""
    echo "=== Dostupne opcije ==="
    echo "usb-mode           dbb8388608 db16777216 wr500 ex3000"
    echo "video-mode         dbr3 dr10 wr6000 ex12000"
    echo "gaming-mode        dbr8 dr20 wr8000 ex16000"
  '')

  ];
}
