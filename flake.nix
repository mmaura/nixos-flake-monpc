{
  description = "A very basic flake";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs?ref=nixos-25.05";
    home-manager = { 
      url = "github:nix-community/home-manager/release-25.05";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = { self, nixpkgs, home-manager, ... } @ inputs: 
  # let 
  #   pkgs = nixpkgs.legacyPackages.x86_64-linux; 
  # in
  {
    nixosConfigurations.PCMathieu = nixpkgs.lib.nixosSystem {
      system = "x86_64-linux";
      #cpu = "x86_64-v3";
      specialArgs = {inherit inputs; };
      modules = [
        ./configuration.nix
        home-manager.nixosModules.home-manager
        {
          home-manager = {
            useGlobalPkgs = true;
            useUserPackages = true;
            users.mathieu = import ./home.nix;
            backupFileExtension = "backup";
          };
        }
      ];
    };
  };
}
