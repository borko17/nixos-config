{ inputs, pkgs, ... }:
{
  imports = [ inputs.nixos-manager.nixosModules.default ];

  programs.nixos-manager = {
    enable = true;
    package = inputs.nixos-manager.packages.${pkgs.stdenv.hostPlatform.system}.default;
  };

  environment.variables = {
    FLAKE_DIR = "/home/borko/.nixos-config";
  };
}
