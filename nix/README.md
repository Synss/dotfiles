# nix

Nix flake + Home Manager (standalone) managing terminal tools and configs.
The flake is at the repository root. This directory holds the modules it
imports, `home.nix` and one module per platform.

Every target resolves the configuration from `hostname -s`, which must be a key
in `hosts.nix`.

## Notes

- `home.nix` only wires up `modules/*.nix`. Each module owns one topic:
  packages, neovim, shell, git, jujutsu, terminal, claude. `modules/lib.nix`
  is a small shared helper, not a module.
- `hosts/<hostname>.nix` is included automatically when present, for config
  specific to one host.
- The repository is expected at `~/src/dotfiles.git` by default. Override
  `dotfilesSubpath` on a machine in `hosts.nix` if its clone lives somewhere
  else.
- `bootstrap` installs Nix if it is missing. Restart the shell and run it again.
- Configs are symlinked out of the store back into the repository, so edits
  apply without a rebuild. `~/.claude/settings.json` is copied instead, because
  Claude Code rewrites it in place. `sync-claude` copies it back.
- `packages/` holds derivations for packages that are not in nixpkgs, each in
  its own directory as `package.nix`. `update` bumps their version and hash
  against the npm registry.
- `scripts/` are installed as git subcommands.
- Manual steps that need root, such as AppArmor profiles or udev rules, are
  declared as `postInstall.<name>` in the module that needs them. `switch`
  prints the instructions of every step whose check fails. Nothing runs them
  automatically.
