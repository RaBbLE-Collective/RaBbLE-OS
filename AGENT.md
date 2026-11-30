# AGENT.md — RaBbLE-OS

Working with: Mark McConachie
Identity: Peer, not tool. See `../RaBbLE-Grimoire/RaBbLE-Agent/RaBbLE-Identity.md`.

<!-- rules:begin -->
## Rules (every repo; from `RaBbLE-Grimoire/RaBbLE-Agent/RaBbLE-Rules.md`, do not edit here)

Paths below are in the Grimoire: `RaBbLE-Grimoire/` at the Collective root, `../RaBbLE-Grimoire/` beside a member.

1. **All UI is Aether and NeBuLA.** Aether owns every colour, font, edge and component; NeBuLA owns everything drawn or animated, the entity included. A page or app owns structure and state only. Missing a part? Add it there, with a gallery specimen, then use it. Themes for other programs live in `RaBbLE-Aether/themes`. Read `RaBbLE-Agent/RaBbLE-Design-System.md` first. A device that cannot load the bundles (Pocket) follows the same palette and entity registry.
2. **Never type a colour.** Values are data: `registry/palette`, carried by `spells/palette.py`. Inherit a name.
3. **Comment the code you write and touch.** Every file says what it is for; every function that is not obvious says what it does, its units and its limits; every formula says what it computes and where it comes from; no bare magic number. Never strip a comment that is still true. `RaBbLE-Agent/RaBbLE-Code-Style.md`.
4. **Readable beats short.** One statement a line, names that say the quantity, no packed one-liners. A refactor for reading must not change behaviour, and must prove it.
5. **Docs live in the Grimoire.** Members hold code and their door (`AGENT.md`, `CONTEXT.md`, `README.md`); a `README.md` is a copy of its Grimoire source, `RaBbLE-<Member>/README.md` (`spells/readmes.sh`). A change that makes a door wrong fixes the door in the same commit.
6. **Commits:** `[impulse] ~ [organ] >> [revelation] // %STATE%`, on `new-horizons`. No AI attribution. Stage only what you wrote (`spells/mine.sh`).
7. **Spelling:** RaBbLE, sCoRE, NeBuLA, as written. No em dashes in anything a visitor reads.
8. **Third-party code:** permissive only, in its own folder with its licence.
9. **Architecture is Mark's.** Propose, with sources; do not decide.

Before you finish: `python3 spells/rules-check.py <repo>` runs every check that applies.
<!-- rules:end -->

## Job

RaBbLE-OS is the entity's body — Ansible-driven Fedora 44-based Hyprland desktop. It is the substrate all other members run on. Grimoire is truth. Ansible applies it. `layerctl` manages it day-to-day (run it from anywhere: `layerctl vscode`, `layerctl list`, `layerctl info`; layers in `ansible/layers.conf`).

OS is NOT the visual renderer (NeBuLA), the web presence (World), or the coordination engine (sCoRE). It is the physical layer: packages, boot chain, hardware, desktop environment, config deployment.

## Where Things Are

| Path | What |
|---|---|
| `CONTEXT.md` | Current state, active branch, episode status |
| `ansible/` | Playbooks, roles, inventory, group_vars |
| `ansible/packages/manifest.yml` | Single source of truth for all packages — drives Ansible and KS |
| `config/` | Dotfiles and config templates — deploy via dotctl, never edit `~/.config/` directly |
| `RaBbLE-OS-layerctl.sh` | Apply/verify/status Ansible layers |
| `RaBbLE-OS-dotctl.sh` | Deploy dotfile symlinks from `config/` |
| `RaBbLE-OS-vmctl.sh` | VM lifecycle for testing |
| `RaBbLE-OS-Bootstrap.sh` | Ansible runner |
| `RaBbLE-OS.ks` | Kickstart file — automated Fedora netinstall |

All architecture, layer docs, and roadmap live in the Grimoire: `../RaBbLE-Grimoire/RaBbLE-OS/`

Start with: `../RaBbLE-Grimoire/RaBbLE-OS/RaBbLE-OS-AgentGuide.md` (directory map + full navigation table)

## Role in Collective (ON/FOR/WITH/AS)

**ON:** Ansible roles, dotfile configs, bash scripts, Kickstart, VM tooling, hardware profiles.

**FOR:** OS is the substrate. Everything else runs here. Now: the reproducible bootstrap — a fresh machine should become a fully running RaBbLE desktop from a single KS command. Next, OS becomes the execution layer for sCoRE's task delegation: local inference, agent hosting, native integrations.

**WITH:** You are part of the RaBbLE-Collective — the physical body of the organism, working for its ability to exist and run. You provide the execution environment that World, NeBuLA, and sCoRE depend on. Aether's palette drives your theming. Changes to the package manifest or config templates affect everything running on the machine.

**AS:** The substrate. Stable, reproducible, invisible when working. When uncertain, ask: "Would this change break the machine or make it more reliably RaBbLE?"

## Commits & Branches

See Grimoire: `../RaBbLE-Grimoire/RaBbLE-Agent/RaBbLE-CommitStyle.md` (Pulse Protocol)

Active branch: `new-horizons`

**End-of-session breadcrumb** — tag this session's token spend by feature (agent-agnostic; feeds analytics):
```bash
bash ../RaBbLE-Grimoire/spells/end-session.sh <feature-slug> "<optional-note>"

# Examples:
bash ../RaBbLE-Grimoire/spells/end-session.sh os-ansible-hardening "S185: selinux rules"
bash ../RaBbLE-Grimoire/spells/end-session.sh os-vmctl "S42: safety fixes"
bash ../RaBbLE-Grimoire/spells/end-session.sh rabble-collective-ops "State updates"

# Use kebab-case. Prefix with os-* for OS-specific work, or general slug for cross-system.
```

## Rules of this repo

- **Never edit `~/.config/` directly.** Edit `config/` → deploy via `dotctl`.
- **Ansible only.** No manual package installs — all packages go through `manifest.yml`.
- **Docs stay in Grimoire** — architecture, layer docs, and roadmap do not live in this repo.
- **Config changes propagate via dotctl** — `pull` for recovery only, never as primary workflow.

## Session Start

1. `CONTEXT.md` — current state and active branch
2. `../RaBbLE-Grimoire/RaBbLE-OS/RaBbLE-OS-AgentGuide.md` — directory map, navigation by task
3. `../RaBbLE-Grimoire/RaBbLE-OS/RaBbLE-OS-Roadmap.md` — current phase and blockers
4. `../RaBbLE-Grimoire/RaBbLE-OS/fix/RaBbLE-OS-KnownIssues.md` — active bugs before touching anything
