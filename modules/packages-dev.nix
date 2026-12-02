{ config, pkgs, lib, ... }:
{
  environment.systemPackages = with pkgs; [

  ## ======================
  ## Razvoj / alati
  ## ======================
    git                     # Distributed version control system
    lua54Packages.lua
    docker-compose          # start group of containers for dev
    fontforge-gtk           # font editor
    python312Packages.fontforge  # font editor

  ## ======================
  ## Nix dependency management
  ## ======================
    lon                     # Lock & update Nix dependencies
    niv                     # Easy dependency management for Nix

  ## ======================
  ## Podman / Docker (opcionalno)
  ## ======================
    #dive                   # look into docker image layers
    #podman-tui             # status of containers in terminal
    #podman-compose         # start group of containers for dev

  ];
}

## -------- 7 paketa
