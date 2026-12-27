{
  description = "Moja NixOS konfiguracija";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";
    lanzaboote.url = "github:nix-community/lanzaboote";
    lanzaboote.inputs.nixpkgs.follows = "nixpkgs";
    ### --- Github
    nix-packages.url = "github:DanielTallon/nix-packages"; # plymouth-theme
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
