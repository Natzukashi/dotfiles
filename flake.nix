{
	description = "NixOS btw";
	inputs = {
		nixpkgs.url = "nixpkgs/nixos-26.11";
		home-manager = {
			url = "github:nix-community/home-manager/release-26.11";
			inputs.nixpkgs.follows = "nixpkgs";
		};
	};

	outputs = { self, nixpkgs, home-manager, ... }: {
		nixosConfigurations.tsuwabuki = nixpkgs.lib.nixosSystem {
			system = "x86_64-linux";
			modules = [
				./configuration.nix
				home-manager.nixosModules.home-manager
				{
					home-manager = {
						useGlobalPkgs = true;
						useUserPackages = true;
						users.dog = import ./home.nix;
						backupFileExtension = "backup";
					};
			        }
		        ];
	        };
        };
						
}
