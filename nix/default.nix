# The module that projects import as inputs.template.flakeModules.default.
# It closes over this flake's inputs, so projects need not declare them.
{inputs}: {
  imports = [
    inputs.git-hooks-nix.flakeModule
    inputs.treefmt-nix.flakeModule
    ./systems.nix
    ./formatting.nix
    ./hooks.nix
  ];
}
