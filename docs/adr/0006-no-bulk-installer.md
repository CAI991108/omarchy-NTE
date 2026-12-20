# No bulk config installer; only the wallpaper pull survives

**Status:** accepted (2026-12-20) — supersedes the deployment mechanics of
[ADR-0005](0005-machine-profiles-not-branches.md) and the installer interface of
[ADR-0001](0001-wallpaper-pull-contract.md)

`install.sh` copied the four trees over `$HOME`, with backups and an identical-file skip,
but it was still a whole-tree snapshot restore. It overwrote newer live choices (git
identity, `mimeapps.list`, `shell.json`, Hyprland bindings, DSH units, dotfiles) and
could not distinguish a ROG machine from a T480s. For two long-lived, already configured
laptops with private ledgers it has no role; giving it machine profiles would rebuild a
dotfiles manager that Omarchy's own `omarchy-refresh-config` fights.

The repository therefore has no bulk installer. Profiles and module selections are
declarations; copying files is explicit and per machine. `install.sh` and
`docs/install.md` are removed. The wallpaper pull, which is independent of config
deployment, moves to `scripts/wallpapers.sh` and keeps the manifest/sha256 contract. DSH
dependency installation and service enablement become manual steps.

## Considered options

- **Make `install.sh` profile-aware** — rejected: it would still overwrite live files, and
  the profile model does not need an executable apply path.
- **Keep `install.sh` as a legacy ROG fresh-machine helper** — rejected: it is still a
  footgun in a repo whose main machines are already configured, and it obscures that the
  trees are source snapshots.
- **Delete the wallpaper pull too** — rejected: it is the one piece that does not overwrite
  live config, has a tested manifest/checksum contract, and the wallpaper collection is a
  separate repository.

## Consequences

- `config/`, `dsh/`, `bin/` and `home/` remain source trees; applying them is manual (or
  via a machine's private recipes). No executable profile or module apply path exists.
- `scripts/wallpapers.sh` is the only executable helper. It installs images flat into
  `~/.config/omarchy/backgrounds/<theme>/`, with per-image backups and sha256 checks.
- ADR-0005's tree/`install.sh` deployment mechanics are superseded; the profile model,
  snapshot boundary and module vocabulary stay.
- The 3.8 branch `legacy/3.8` still has its own historical `install.sh`; this decision
  applies to `main`.
- References to `install.sh` in older ADRs (0002–0004) describe the history; they do not
  reinstate it on `main`.
- Any future automated apply path must start from explicit per-module paths, never a
  whole-tree restore.
