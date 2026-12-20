# Machine differences are profiles, not branches

**Status:** accepted (2026-12-20) — deployment mechanics and the `install.sh` part
superseded by [ADR-0006](0006-no-bulk-installer.md)

`main` is being used by more than one Omarchy 4.x laptop. They share most of the 4.x
config surface, but differ in hardware, channel (`stable` vs `edge`) and local choices.
Keep one 4.x line: each machine is a **machine profile** on `main`, not a branch. A
profile states the machine's hardware, its Omarchy channel, which shared config applies,
its machine-only overlay and its manual steps. Adding a machine or switching channel is
a profile change, not a fork of history. Branches remain for generation cuts
(ADR-0002, ADR-0003) and short-lived work; the `legacy/3.8` branch is keyed to the
Omarchy generation, not to the machine that still runs it.

## Boundaries

**Snapshot — evidence, per machine.** A snapshot is a dated observation of one host:
its captured files, explicit packages, enabled services and environment. It says what
that machine was on that date; it is not a deployment target. The authoritative snapshot
and the ledger of why/rollback stay in that machine's private workspace. This public
repo may hold a sanitised snapshot to document a profile, labelled with the profile and
date; another machine must not install its package list or config tree. Whole-file
capture (see GLOSSARY) is the granularity of a snapshot, not a licence to treat one
host's state as universal.

**Shared config — shared intent.** The portable part of the four trees (`config/`,
`dsh/`, `bin/`, `home/`) is shared intent: no host identity, secrets, sessions or
hardware assumptions. A **module** is a named selection of shared config paths (DSH,
CJK fallback fonts, Clash, CUHK VPN, cliamp, icons, …). It is a selection unit, not a
new deployment primitive: the **tree** remains the deployment unit and `install.sh`
still copies files. How modules are stored — a manifest, path lists, or a directory
grouping — is an implementation detail; this ADR changes neither the directory layout
nor the installer. A profile selects modules or paths and adds its overlay.

**Machine profile — deployment declaration.** A profile is the complete statement of
what that machine deploys: hardware and channel, selected shared modules, the
machine-specific overlay, desired package additions, and manual steps. It is versioned
with `main` and reviewed like config. It is not a snapshot, not the private ledger and
not a branch. (The `dsh/profiles/web` profile is a different thing; say "machine
profile" when the distinction matters.) A snapshot can say what a profile produced on a
given day; a profile says what a new machine should become.

**Private workspace — per-machine authority.** Each machine's private workspace owns
its observed baseline, package versions, whitelist, ledger and rollback notes. It may
reference a public profile; it is not copied into this repository. Secrets, identity,
device serials, health logs, session data and credentials never enter this public repo.
A public profile may stay thin — channel, hardware class, module selection and sanitised
overlay — while host-specific details remain private.

## Considered options

- **A long-lived branch per machine** — rejected: every shared fix would be
  cherry-picked or merged between branches, `docs/` and `install.sh` would drift apart
  silently, and a branch would stop meaning "a different Omarchy generation". Adding a
  machine should not fork history.
- **A branch per Omarchy channel** (`stable`, `edge`) — rejected: the channel belongs to
  the machine profile, a machine can switch channel, and both channels still use the
  4.x config surface. A channel difference that replaces the config surface is a
  generation cut (ADR-0002/0003), not a channel branch.
- **A separate public repo per machine** — rejected for the shared portable bundle: most
  config is shared and a fork would drift exactly like the branches. Each machine
  already has its own private workspace for host-specific facts.
- **Using a snapshot as the new-machine spec** — rejected: it carries the capture
  machine's hardware, channel and local choices. New machines need a profile and a
  desired package list; the snapshot is comparison evidence.

## Consequences

- No long-lived per-machine branches for 4.x. A second 4.x machine adds a profile and
  any profile-specific files on `main`; shared fixes land once.
- `stable` and `edge` 4.x machines share `main`. Edge-only packages and config surfaces
  belong to the edge profile; stable does not inherit them.
- `docs/new-machine.md` is the procedure for standing up a profile, not the ROG machine's
  shopping list. The current document is ROG's inventory in all but name; reorganising
  it under this model is a follow-up. Package snapshots stay evidence and must not be
  used as another profile's install list.
- Each private workspace remains authoritative for its machine's observed baseline and
  ledger; `omarchy-NTE` carries only portable config and sanitised profile material.
- Existing warnings stand until the profile split is implemented: the current tree is
  still a capture of one edge/NVIDIA machine. Do not deploy it wholesale to a second
  laptop.
- `packages/pacman-explicit.txt` is a full explicit-package observation (including
  Omarchy's base packages), not an "extra packages" list. Splitting desired install
  lists from dated snapshots is a follow-up; the installer is untouched by this ADR.
- A future profile implementation should keep the tree as the deploy unit. It may add
  profile declarations and module-to-path declarations, not a second deployment
  mechanism.

## Implementation note (2026-12-20)

- The ROG profile now owns the machine inventory at `profiles/rog-m16-edge/` and the
  dated package observation at `profiles/rog-m16-edge/snapshot/2026-12-16/`. The root
  `packages/` directory no longer exists.
- The T480s profile is registered at `profiles/t480s-stable/` as a thin profile; its full
  config and ledger stay in its private workspace.
- `docs/new-machine.md` is now the profile chooser; each profile has its own
  `new-machine.md`.
- The bulk installer was later retired by ADR-0006; the four trees still describe the ROG
  profile. Module selection remains declarative.
