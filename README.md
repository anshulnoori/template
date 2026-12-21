# template

A starting point for new projects: a Nix flake with a dev shell, formatting, and Git hooks.

## Start a project

```sh
gh repo create my-project --private --template anshulnoori/template --clone
cd my-project
nix develop
```

`nix develop` installs the Git hooks. Then:

1. Set `description` in `flake.nix` and replace this README.
2. Add the project's tools, packages, and checks to `nix/project.nix`.
3. Add formatters for the project's languages to `nix/formatting.nix`.
4. Run `nix flake update` when the inputs should be newer.

## What the hooks check

On commit: conventional commit messages (commitizen), formatting (treefmt with alejandra and shfmt), secrets (gitleaks), shell scripts (shellcheck), and Nix code (statix and deadnix).

On push: branch names such as `feat/x`, `fix/x`, or `refactor/x` (`main` and `renovate/*` also pass), and flake evaluation.

`nix flake check` runs the formatting and hook checks.
