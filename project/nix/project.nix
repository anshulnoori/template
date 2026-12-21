# The project's packages, checks, and tools.
_: {
  perSystem = {
    config,
    pkgs,
    ...
  }: {
    # pre-commit.devShell installs the Git hooks and their tools.
    devShells.default = pkgs.mkShellNoCC {
      inputsFrom = [config.pre-commit.devShell];
      packages = [];
    };
  };
}
