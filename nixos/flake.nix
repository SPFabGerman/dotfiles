{
  description = "My NixOS system configuration, including all the custom forks I use.";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs?ref=nixos-unstable";

    tuxedo-nixos.url = "github:sund3RRR/tuxedo-nixos";
    # tuxedo-nixos.url = "github:sylvesterroos/tuxedo-nixos";
    # tuxedo-nixos.url = "github:chmanie/tuxedo-nixos";
  };

  outputs =
    { nixpkgs, tuxedo-nixos, ... }@inputs:
    let
      pkgs = nixpkgs.legacyPackages.x86_64-linux;
    in
    {
      formatter.x86_64-linux = pkgs.nixfmt;

      packages.x86_64-linux.ctpv = pkgs.callPackage ./ctpv-fork/ctpv-fork.nix { };
      packages.x86_64-linux.freefont_otf = pkgs.callPackage ./gnu-freefont/gnu-freefont-otf.nix { }; # Unused
      packages.x86_64-linux.git-user = pkgs.callPackage ./git-user/git-user.nix { };
      packages.x86_64-linux.ns = pkgs.callPackage ./ns/ns.nix { };
      packages.x86_64-linux.nsxiv-rifle = pkgs.callPackage ./nsxiv-extras/nsxiv-rifle.nix { };
      packages.x86_64-linux.pplatex = pkgs.callPackage ./pplatex/pplatex.nix { };
      packages.x86_64-linux.tuxedo-touchpad-toggle =
        pkgs.callPackage ./tuxedo-touchpad-toggle/tuxedo-touchpad-toggle.nix
          { };

      nixosConfigurations."fabians-nix-tuxedo" = nixpkgs.lib.nixosSystem {
        specialArgs = { inherit inputs; };
        modules = [
          {
            networking.hostName = "fabians-nix-tuxedo";
            system.stateVersion = "24.11"; # DO NOT CHANGE
          }
          ./system.nix
          ./localization.nix
          # ./x11.nix
          ./niri.nix
          ./programs.nix
          ./auto-upgrade.nix

          ./gaming.nix

          ./hardware-configuration.nix
          ./hardware-nvidia.nix
          ./hardware-tuxedo.nix
        ];
      };
    };
}
