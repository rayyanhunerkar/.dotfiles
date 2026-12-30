{
  description = "rayyan's mac";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
    nix-darwin = {
      url = "github:nix-darwin/nix-darwin/master";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    rakplayer = {
      url = "git+ssh://git@github.com-rayyanhunerkar/rayyanhunerkar/rakplayer";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    {
      nix-darwin,
      home-manager,
      rakplayer,
      ...
    }:
    {
      darwinConfigurations."Rayyans-MacBook-Pro-2" = nix-darwin.lib.darwinSystem {
        modules = [
          ./nix/darwin.nix
          home-manager.darwinModules.home-manager
          {
            home-manager.useGlobalPkgs = true;
            home-manager.useUserPackages = true;
            home-manager.backupFileExtension = "hm-bak";
            home-manager.users.rayyanhunerkar = import ./nix/home.nix;
            environment.systemPackages = [ rakplayer.packages.aarch64-darwin.default ];
          }
        ];
      };
    };
}
