# Dotfiles contributor instructions

## Scope and sources

- Establish the checkout, branch, revision, working-tree changes and relevant
  submodule pins. The main worktree at `~/.dotfiles` supplies the installed
  configuration; agent worktrees and temporary clones are separate. Verify
  the installed target when investigating live behavior.
- [README.md](README.md) defines the layout, installation and symlink
  contract. [docs/DEPENDENCIES.md](docs/DEPENDENCIES.md) lists prerequisites.
  [docs/MODULES.md](docs/MODULES.md) describes the configuration of individual
  tools. Check the effective code and configuration, and consult shared Notion
  project context for decisions and rationale when available.
- The `main` branch contains dotfiles. The `site` branch has its own website
  checkout and development scope. Keep changes in the repository and branch
  that own them.

## Preserve the installed environment

- `home/` mirrors paths under the user's home directory. Keep `~/.config`
  a real directory and manage its children individually. Preserve unrelated
  files, existing links and personal configuration.
- `scripts/dot.sh` owns symlink installation. Keep `plan` and `conflicts`
  read-only, `apply` conservative and repeatable, and adoption or replacement
  explicit. Preserve the existing backup behavior of `replace`. Test with a
  temporary home, including conflicting paths, dangling links and spaces.
  Apply changes to the installed home within the user's authorized scope.
- `home/.config/scripts/` is exposed through the `PATH` setup in
  `home/.zprofile`. Zsh loads `home/.zsh/integrations/` before initializing
  completion. Keep bridges thin and load executables and completions from
  the same component revision.
- Shared color tokens live in `home/.config/theme/colors.env`. Reuse the
  existing shell and Lua loaders, and preserve the distinction between global
  and per-tab or per-pane theme state when changing runtime behavior.

## Ownership and submodules

- `home/.config/nvim/` belongs to the Neovim repository. Use its README
  and applicable contributor instructions for changes to Neovim.
- `tools/backupkit/` belongs to BackupKit. Consult [its AGENTS.md](tools/backupkit/AGENTS.md)
  and the relevant [localbackup](tools/backupkit/localbackup/AGENTS.md) or
  [macbackup](tools/backupkit/macbackup/AGENTS.md) instructions. The latter belongs to the standalone macbackup
  repository nested in BackupKit.
- The dotfiles own personal configuration, the launcher and Zsh bridges,
  and the selected submodule revisions. Keep the existing paths
  `~/.config/scripts/localbackup` (used by Alfred and LaunchAgents) and
  `~/.config/scripts/macbackup` usable across integration updates. Preserve
  local backup policies, configurations, credentials, archives and scheduling
  state. Keep them in their intended local locations, outside component sources.
- Make component changes in the owning repository. Publish the component
  revision before the parent gitlink when publication is authorized. Pin
  tested, fetchable commits and verify recursive submodule initialization
  and installed launchers when updating an integration.

## Verification and changes

- Preserve unrelated and concurrent work. Review the staged diff, use scoped
  Conventional Commit subjects, sign new commits and respect the user's
  requested commit, branch and publication scope.
- Test affected entry points at the appropriate scope: shell syntax for
  script changes, interactive Tab for completion changes, disposable
  configuration and data for backup or symlink tests. Consult the component
  instructions for its tests and compatibility requirements. Establish the
  limits of the checks before drawing conclusions about installed behavior.
- Update the relevant dotfiles documentation when its installation or setup
  contract changes. Maintain component manuals, guides, changelogs and
  roadmaps in their owning repositories. Keep credentials and other sensitive
  personal data out of examples, fixtures and release artifacts. Run
  `git diff --check` and report meaningful verification limits.
