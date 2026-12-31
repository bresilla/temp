{
  description = "{{PROJECT_NAME}} pure-FOL development shell";

  nixConfig = {
    extra-substituters = [ "https://cache.bresilla.com/bresilla" ];
    extra-trusted-public-keys = [
      "bresilla:zsecaZYIrjCJQS4AuGPmEVU5PRkiMmB/Mds3KaCzTvE="
    ];
  };

  inputs = {
    fol.url = "github:fol-lang/fol";
    nixpkgs.follows = "fol/nixpkgs";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs =
    { nixpkgs, flake-utils, fol, ... }:
    flake-utils.lib.eachSystem [ "x86_64-linux" "aarch64-linux" ] (
      system:
      let
        pkgs = import nixpkgs { inherit system; };
      in
      {
        devShells.default = pkgs.mkShell {
          packages = [
            fol.packages.${system}.default
            pkgs.mdbook
            pkgs.git-cliff
            pkgs.clang
            pkgs.mold
            pkgs.pkg-config
          ];

          MUSL_CC = pkgs.pkgsMusl.stdenv.cc;
          MUSL_CLANG = pkgs.musl.dev;
        };
      }
    );
}
