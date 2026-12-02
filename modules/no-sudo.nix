{ config, pkgs, lib, ... }:
{

  #=========================================================
  #     Ne treba šifra za sudo za ovaj profil:
  #=========================================================
    security.sudo.extraRules = [
    {
      users = [ "borko" ];
      commands = [
        {
          command = "ALL";
          options = [ "SETENV" "NOPASSWD" ];
        }
      ];
    }
  ];
}
