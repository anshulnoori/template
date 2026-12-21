# The project's packages, checks, and tools. `nix develop` includes this shell.
_: {
  perSystem = {pkgs, ...}: {
    devShells.project = pkgs.mkShellNoCC {
      packages = [];
    };
  };
}
