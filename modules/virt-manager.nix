
{ config, pkgs, lib, ... }:
{

  # Virt-manager
  programs.virt-manager.enable = true;
  users.groups.libvirtd.members = ["borko"];
  virtualisation.libvirtd.enable = true;
  virtualisation.spiceUSBRedirection.enable = true;


}
