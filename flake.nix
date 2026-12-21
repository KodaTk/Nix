{
  description = "Konix Confs";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";

    home-manager = {
      url = "github:nix-community/home-manager/release-26.11";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    noctalia = {
      url = "github:noctalia-dev/noctalia";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    disko = {
      url = "github:nix-community/disko";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    nix-flatpak = {
      url = "github:gmodena/nix-flatpak/?ref=v0.8.0";
    };
  };

  outputs = inputs@{ self, nixpkgs, home-manager, ... }: {
    nixosConfigurations = {
      pc = nixpkgs.lib.nixosSystem {
        system = "x86_64-linux";

        specialArgs = {
            inherit inputs;
        };

        modules = [
          ./hosts/pc/pc.nix
          home-manager.nixosModules.home-manager
          {
          home-manager.useGlobalPkgs = true;
          home-manager.useUserPackages = true;

          home-manager.extraSpecialArgs = {
              inherit inputs;
          };

          home-manager.users.koda = import ./home/home_pc.nix;
          }
                    ];
      };

      vm = nixpkgs.lib.nixosSystem {
        system = "x86_64-linux";

        specialArgs = {
            inherit inputs;
        };
        modules = [
          ./hosts/vm/vm.nix
          home-manager.nixosModules.home-manager
          {
          home-manager.useGlobalPkgs = true;
          home-manager.useUserPackages = true;

          home-manager.extraSpecialArgs = {
              inherit inputs;
          };

          home-manager.users.koda = import ./home/home_vm.nix;
          }
        ];
      };
    };
  };
}