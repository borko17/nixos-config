
{ config, pkgs, lib, ... }:
{

  # Enable Docker virtualisation
  _class = "nixos";
  virtualisation.docker.enable = true;


}
