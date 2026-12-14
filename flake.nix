{
  description = "Home Manager configuration";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/04906337b6d53e8bb0eaf0470ae9f070a4d4eb55";

    # Separate pin used only for pi-coding-agent, so pi can be bumped
    # without updating the rest of nixpkgs.
    nixpkgs-pi.url = "github:NixOS/nixpkgs/d7b359e883fdb05ec71daf77bb6b411607564dfd";

    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    {
      nixpkgs,
      nixpkgs-pi,
      home-manager,
      ...
    }:
    let
      host = import ./host.nix;

      pkgs = import nixpkgs {
        system = host.system;
        # Allow only these unfree packages.
        config.allowUnfreePredicate = pkg: builtins.elem (nixpkgs.lib.getName pkg) [ "antigravity-cli" ];
        overlays = [
          (final: prev: {
            pi-coding-agent = nixpkgs-pi.legacyPackages.${host.system}.pi-coding-agent;
          })
        ];
      };
    in
    {
      homeConfigurations.default = home-manager.lib.homeManagerConfiguration {
        inherit pkgs;

        extraSpecialArgs = {
          inherit host;
        };

        modules = [
          ./home.nix

          {
            home.username = host.username;
            home.homeDirectory = host.homeDirectory;
          }
        ];
      };
    };
}
