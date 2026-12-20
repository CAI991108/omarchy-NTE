# Wallpapers are pulled from `omarchy-NTE-wallpaper` by manifest

**Status:** accepted (2026-10-27) — pull interface moved to `scripts/wallpapers.sh` by
[ADR-0006](0006-no-bulk-installer.md)

`omarchy-NTE` must stay a small config repo, while the wallpaper
collection should grow independently. `scripts/wallpapers.sh` therefore pulls images
from the separate `omarchy-NTE-wallpaper` repo through one manifest
(`manifests/wallpapers.tsv`): `<base>/<file>` is downloaded, verified with sha256, and
installed flat into `~/.config/omarchy/backgrounds/<theme>/`. The helper runs only
when called; a plain clone/read of the repo never touches the network. Exactly one
wallpaper stays bundled here so a fresh machine has a desktop wallpaper offline.

## Considered options

- **Bundle every wallpaper here** — rejected: each clone grows by the full collection,
  and git history cannot shrink when images are replaced.
- **Git LFS** — rejected: clients need `git-lfs`, and other people's downloads count
  against the owner's free bandwidth quota.
- **A manual download page only** — rejected: no idempotent, verifiable install path.
- **A separate config file listing URLs** — rejected: the manifest already carries
  paths, sizes and checksums, so a second list would drift.

## Consequences

- The manifest columns and paths are a public interface: changing them is a two-repo
  change (`omarchy-NTE/scripts/wallpapers.sh` in the same session).
- The helper is opt-in and network-only: `--dry-run` fetches nothing, and network or
  checksum failures are reported and exit non-zero after the run summary.
- Moving images to GitHub Releases later only changes the base URL, not the manifest
  shape.
- Omarchy scans `backgrounds/<theme>/` with `find -maxdepth 1`, so installs stay flat
  and are indexed by `basename(file)`.
