{
  description = "My slstatus build";
  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
    flake-utils.url = "github:numtide/flake-utils";
  };
  outputs =
    { nixpkgs, flake-utils, ... }:
    flake-utils.lib.eachDefaultSystem (
      system:
      let
        pkgs = import nixpkgs { inherit system; };
      in
      {
        packages.default = pkgs.slstatus.overrideAttrs (old: {
          src = ./.;
        });
        devShells.default = pkgs.mkShell {
          packages = with pkgs; [
            gcc
            gnumake
            pkg-config
            libX11
          ];
        };
        formatter = pkgs.nixfmt-tree;
      }
    );
}
