# AGENTS.md

Agent-facing notes for `omarchy-NTE` — a personal Omarchy (Arch + Hyprland) desktop
configuration. The tracked content is four **trees**, each mirroring one directory in
`$HOME`: `config/` → `~/.config`, `dsh/` → `~/.dsh`, `bin/` → `~/.local/bin`, and
`home/` → `~/` for top-level dotfiles. Plus the machine profile registry under
`profiles/`, their desired package lists and dated snapshots, the T480s-only Elyms
theme/image assets under `profiles/t480s-stable/assets/elyms/`, and `scripts/wallpapers.sh`
for the wallpaper pull. There is **no whole-tree installer**: the trees are a source to
copy from, not a deploy target.

`main` tracks the 4.x line. Machine differences are **machine profiles** under `profiles/`
(see ADR-0005); the four trees currently describe the `rog-m16-edge` profile.
The 3.8 machine is still current somewhere, so the 3.8 line is a long-lived branch
`legacy/3.8` (the tag `omarchy-3.8.2` is the cut-day snapshot). Fixes for that machine go
on `legacy/3.8` only; nothing is merged across the cut.
4.0 replaced the Hyprland `.conf` files with Lua, `waybar`/`mako`/`walker`/`hypridle`
with one Quickshell process, and moved theme state to `~/.local/state/omarchy/current/`.
`docs/omarchy-4.md` holds the mapping and the capture procedure; `docs/adr/0002-omarchy-4-cut.md`
holds the reasoning.
`docs/new-machine.md` chooses a machine profile; each `profiles/<name>/new-machine.md` holds
the inventory for standing up that machine: packages to add, what to copy from this repo,
what is machine-specific, and the manual steps. Desired package lists and dated observation
snapshots live in the profile directory; do not treat a snapshot as another machine's
install list.

There is no bulk installer. Applying config is a manual operation: compare the file you
want, copy only that file (or use that machine's private recipe), and keep this source
snapshot untouched. Do not reintroduce a script that copies the whole trees. Omarchy's
`omarchy-refresh-config` runs `cp -f` without `--remove-destination`, so it writes
*through* symlinks; copy files rather than symlinking them into this repo.

**The four trees are a snapshot of the ROG profile; do not copy them wholesale onto an
existing machine.** That would overwrite live state with snapshot values: it strips the
`[user]`/`[credential]` sections out of `~/.config/git/config`, replaces `mimeapps.list`
with this snapshot, installs the repo-only `lazydocker/config.yml` and `bin/dsh-doctor`,
and overwrites `~/.XCompose` with the placeholder identity. There is no script enforcing
safety — compare file by file. A **fresh ROG-profile machine** is the only case where a
broad copy could make sense, and it is still a manual choice.

Extra wallpapers are **pulled, not captured**: `scripts/wallpapers.sh [theme|all]`
reads `manifests/wallpapers.tsv` from
[`omarchy-NTE-wallpaper`](https://github.com/CAI991108/omarchy-NTE-wallpaper), verifies
each sha256, and installs flat into `~/.config/omarchy/backgrounds/<theme>/`. The one
bundled wallpaper stays in `config/omarchy/backgrounds/catppuccin/` so a fresh machine
still has a working desktop offline. `--dry-run` fetches nothing; the helper is the only
setup helper and it never touches config trees.

## What belongs in `config/`

A file belongs here when it **differs from `$OMARCHY_PATH/config/<same path>`**, or when
no shipped template exists and the file is deliberately maintained (`systemd/user/`,
`bin/`, `fontconfig/`). Two consequences worth stating outright:

- Anything that only reproduces a shipped default is **dropped** — `nvim/` (owned by the
  `omarchy-nvim` package), `btop.conf`, `herdr`'s upstream sample, `monitors.lua`
  (per-machine), `extensions/omarchy-menu.jsonc` while it matches the default.
- Runtime state written by an application is **never captured**: `user-dirs.*`,
  fcitx5's `cached_layouts`. `mimeapps.list` is snapshotted whole, so the current
  browser/editor defaults survive a whole-file copy.

Capture is a whole-file **snapshot**; templates are not merged. That is what lets
`shell.json` — which `omarchy bar` rewrites wholesale — be restored, and it keeps the
repo a snapshot rather than a merged template.

**Secrets never enter the repo.** `~/.config/mihomo/config.yaml` (the Clash subscription
and controller secret, mode 600) is deliberately untracked even though no shipped
template exists for it; `bin/clash-vpn` reads the secret from there at runtime.

**Home dotfiles are captured sanitised.** `home/` holds `~/.bashrc`, `~/.bash_profile` and
`~/.XCompose`. `~/.XCompose` identifies the user, so the repo copy carries placeholders
(`Your Name` / `you@example.com`); the real values stay on the machine only.

## Capture convention: no absolute home paths

When capturing a config file, store home-relative paths as `~` (or `$HOME`), never
`/home/<user>/...`. File contents are stored verbatim, so a hard-coded home path would
break for any other username. Example: the `SUPER+D` DSH binding is stored as
`~/.local/bin/dsh-web-open`; tilde expansion in Hyprland's `exec` is verified.
The one symlink in `config/` (btop's `current.theme`) is stored with a relative target
so a manual copy still resolves inside the new home.

One deliberate deviation follows from Omarchy's own template: `config/git/config`
omits the `[user]` and `[credential]` sections (real name, school email, gh helper)
because the repo is public. Copying it over a machine that already has them will strip
that identity — set it again after copying. The same rule applies to capture: never
copy the live `git/config` back into the repo.

## DSH

`dsh/` mirrors `~/.dsh` so the profile's relative `link:` and `file:` specs resolve
after copying. The deck Gitea enhancement needs `gt` 1.2.0 and `gt auth login` on each
machine; the instance, user, and token stay local. Install the profile's dependencies
manually with
`cd ~/.dsh/profiles/web && pnpm install --frozen-lockfile`; there is no automatic step.
The model provider in
`cordis.patch.yml` defaults to `deepseek-account` (the logged-in flow) — switching to an
API key means `deepseek-official`. `SUPER+D` runs `bin/dsh-web-open`, which starts the
headless `dsh-web.service` and opens the UI; see `dsh/README.md`.

## Agent skills

### Issue tracker

Issues and specs live as GitHub issues in this repo (via the `gh` CLI). See `docs/agents/issue-tracker.md`.

### Triage labels

Five triage state roles (`needs-triage`, `needs-info`, `ready-for-agent`, `ready-for-human`, `wontfix`), each label string equal to its role name; `bug` and `enhancement` come from GitHub's defaults. See `docs/agents/triage-labels.md`.

### Domain docs

Domain docs use a **single-context** layout: one root `GLOSSARY.md` plus `docs/adr/`. See `docs/agents/domain.md`.
