# file: configuration.nix
{ lib, ... }:
{
  boot.loader.systemd-boot = {
  enable = lib.mkForce false;
  configurationLimit = 3;
  };
  boot.lanzaboote = {
    enable = true;
    pkiBundle = "/var/lib/sbctl";   # zadrži istu putanju koju si do sad imao
  };
}
