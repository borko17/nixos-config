{ config, pkgs, lib, ... }:
{ 

  #========================================================= 
  #     Finalne Kernel Postavke za 16GB RAM:
  #=========================================================

  boot.kernel.sysctl = {
    # 1. AGRESIVNA RAM OPTIMIZACIJA (16GB omogućava)
    "vm.swappiness" = 1;                      # Gotovo nikad ne swapuj
    "vm.vfs_cache_pressure" = 30;             # Drži više cache-a u RAM-u
    "vm.min_free_kbytes" = 65536;             # 64MB min free za bursty video operacije
  
    # 2. VELIKI DIRTY BUFFERI za video stream
    "vm.dirty_background_ratio" = 3;          # 3% RAM-a = ~480MB
    "vm.dirty_ratio" = 10;                    # 10% RAM-a = ~1.6GB
    "vm.dirty_expire_centisecs" = 12000;      # 120s - dugo drži u RAM-u preko write
    "vm.dirty_writeback_centisecs" = 6000;    # 60s - manje čestih disk operacija
  
    # 3. CPU SCHEDULING za 4-core/8-thread
    "kernel.sched_latency_ns" = 12000000;     # 12ms - bolje za parallel render
    "kernel.sched_min_granularity_ns" = 2500000;
    "kernel.sched_wakeup_granularity_ns" = 4000000;
    "kernel.sched_migration_cost_ns" = 1000000; # Manji migration cost
    "kernel.sched_rt_runtime_us" = 950000;    # 95% CPU za Real-time (audio sync)
  
    # 4. MEMORY MANAGEMENT za video editing
    "vm.zone_reclaim_mode" = 0;               # Ne reclaimuj memory agresivno
    "vm.page-cluster" = 3;                    # Više page clustering za video IO
    "vm.laptop_mode" = 5;                     # Laptop + video editing balans
  
    # 5. KDENLIVE SPECIFIČNO
    "fs.inotify.max_user_watches" = 1048576;  # 1M watches za project monitoring
    "fs.aio-max-nr" = 262144;                 # Više async IO za MLT framework
    "kernel.msgmnb" = 65536;                  # Više IPC poruka
    "kernel.msgmax" = 65536;
  
    # 6. NETWORK za cloud assets
    "net.core.netdev_max_backlog" = 5000;
    "net.core.somaxconn" = 4096;
    "net.ipv4.tcp_max_syn_backlog" = 4096;

    # 7. Quick Fix za Stutter 
    "vm.compact_unevictable_allowed" = 1;
    "vm.compact_memory" = 1;
  };

  ########### Kernel parametri ##########
  boot.kernelParams = [
    "amd_pstate=active"
    "processor.max_cstate=2"        # Shallower C-states za editing
    "radeon.dpm=1"                  # Dynamic Power Management
    "radeon.audio=1"                # HDMI/DP audio
    "mce=ignore_ce"                 # Ignore correctable errors
  ];

  ###### AMD Ryzen 2500U Specific Optimizations: ######
  environment.variables = {
    # Video editing optimizacije
    MLT_NORMALISATION_CLAMP = "1";
    MLT_AUDIO_DISPATCH_DELAY = "100";
    MLT_VIDEO_DISPATCH_DELAY = "33";
    OMP_NUM_THREADS = "6";          # Ostavi 2 threada za OS
    # GPU optimizacije
    RADV_PERFTEST = "gpl";
    LIBVA_DRIVER_NAME = "radeonsi";
    VDPAU_DRIVER = "radeonsi";
    # Ryzen optimizacije
    AMD_DEBUG = "nongg,nodcc";
    ACO_DEBUG = "novskipov";
  };

}
