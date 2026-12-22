{
  description = "Moja NixOS konfiguracija";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";
    lanzaboote.url = "github:nix-community/lanzaboote/v1.2.0";
    lanzaboote.inputs.nixpkgs.follows = "nixpkgs";
    ### --- Github
    nix-packages.url = "github:DanielTallon/nix-packages"; # plymouth-themes
    nixos-manager.url = "github:icefirex/nixos-manager";   # nixos-manager
  };

  outputs = { self, nixpkgs, lanzaboote, ... }@inputs: {
  nixosConfigurations.nixos = nixpkgs.lib.nixosSystem {
    system = "x86_64-linux";
    specialArgs = { inherit inputs; };
    modules = [
      ./configuration.nix
      lanzaboote.nixosModules.lanzaboote
      ];
    };
  };
}
