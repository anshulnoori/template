# template

Shared Nix setup for new projects: a flake-parts module with formatting and Git hooks, and a project skeleton that imports it.

## Start a project

```sh
mkdir my-project && cd my-project && git init
nix flake init -t github:anshulnoori/template
git add -A
nix develop
```

`nix develop` locks the flake and installs the Git hooks. Then set `description` in `flake.nix`, and add the project's tools, packages, and checks to `nix/project.nix`. Add formatters for the project's languages there too, such as `treefmt.programs.ruff-format.enable = true;` inside `perSystem`.

## Stay in sync

Projects import `inputs.template.flakeModules.default`, so a change here reaches them with:

```sh
nix flake update template
```

To use it in an existing flake-parts project, add the `template` input (see `project/flake.nix`), import the module, and remove the project's own copies of these files.

## What the module provides

On commit: conventional commit messages (commitizen), formatting (treefmt with alejandra and shfmt), secrets (gitleaks), shell scripts (shellcheck), and Nix code (statix and deadnix).

On push: branch names such as `feat/x`, `fix/x`, or `refactor/x` (`main` and `renovate/*` also pass), and flake evaluation for all systems.

`nix flake check` runs the formatting and hook checks. The module lives in `nix/`; the skeleton lives in `project/`.
