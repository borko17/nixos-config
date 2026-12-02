
{ config, pkgs, lib, ... }:
{

services.tlp = {
  enable = true;
  pd.enable = true;   # ovo aktivira tlp-pd servis
};

# Ako ti je power-profiles-daemon negdje ranije uključen, obavezno isključi
services.power-profiles-daemon.enable = false;
}
