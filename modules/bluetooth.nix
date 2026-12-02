
{ config, pkgs, lib, ... }:
{



  #=========================================================
  #     Bluetooth
  #=========================================================

  hardware.bluetooth = {
    enable = true;
    powerOnBoot = true;
    settings = {
      General = {
        Experimental = true; # Prikazuje nivo napunjenosti baterije povezanih uređaja.
        FastConnectable = true; # Brže povezivanje uređaja, ali veća potrošnja energije.
      };
      Policy = {
        AutoEnable = true; # # Omogući sve kontrolere kada se pronađu.
        ControllerMode = "bredr"; # Popravlja učestale prekide Bluetooth audio zapisa
      };
    };
  };

  ###### Ovo je za popravku učestalih prekida Bluetooth audio zapisa. ######
  boot.extraModprobeConfig = ''
    options iwlwifi bt_coex_active=0 # Isključi Bluetooth koegzistenciju radi stabilnijeg BT zvuka
    options iwlwifi swcrypto=1 # Uključi softversku enkripciju (ponekad pomaže BT koegzistenciji)
    options iwlwifi power_save=0 # Isključi uštedu energije na Wi-Fi modulu radi manjeg broja promena radio stanja
    options iwlwifi uapsd_disable=1 # Isključi U-APSD radi poboljšanja Bluetooth audio performansi
    options iwlwifi d0i3_disable=1 # Isključi D0i3 režim rada radi izbegavanja problematičnih promena napajanja
    options iwlmvm power_scheme=1 # Podesi šemu napajanja za performanse (iwlmvm)
  '';




}
