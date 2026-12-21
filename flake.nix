{
  description = "Shared Nix setup for new projects: formatting, Git hooks, and a project skeleton";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

    flake-parts = {
      url = "github:hercules-ci/flake-parts";
      inputs.nixpkgs-lib.follows = "nixpkgs";
    };

    treefmt-nix = {
      url = "github:numtide/treefmt-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    git-hooks-nix = {
      url = "github:cachix/git-hooks.nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = inputs:
    inputs.flake-parts.lib.mkFlake {inherit inputs;} ({flake-parts-lib, ...}: let
      module = flake-parts-lib.importApply ./nix {inherit inputs;};
    in {
      imports = [module];

      flake = {
        flakeModules.default = module;
        templates.default = {
          path = ./project;
          description = "A new project that imports flakeModules.default";
        };
      };

      perSystem = {
        config,
        pkgs,
        ...
      }: {
        devShells.default = pkgs.mkShellNoCC {
          inputsFrom = [config.pre-commit.devShell];
        };
      };
    });
}
