# CONTEXT.md — RaBbLE-OS

```
status: daily driver, Developer Preview | milestone: ../RaBbLE-Grimoire/registry/current.version.yml
reconciled: 2026-11-24 (S364)
```

RaBbLE-OS is the body. The Ansible-driven Fedora substrate that the entity inhabits.
Every layer — boot chain, compositor, shell, palette — is the entity made physical.

## Active Tracks

| Track | Status | Workspace |
|---|---|---|
| Genesis: bootstrap and Kickstart paths documented and tested | Open; then the installer, by Exodus (0.2.x) | `new-horizons` |
| Desktop: niri is the session in use, Hyprland the other | Active | `config/niri`, `config/hypr` |
| Themes | Moved to `RaBbLE-Aether/themes` (S359); this repo runs its installer | `apply-aether.sh`, `dotctl apply aether` |
| Boot, login, lock | Drawn by NeBuLA (S360); greeter retry fixed in repo, not deployed (S362) | `apply-aether.sh --boot` |
| VM dev workflow | In use | `RaBbLE-OS-vmctl.sh` |

Waiting on Mark: `../RaBbLE-Grimoire/log/BLOCKERS.md`.

## Key Entry Points

```bash
bash RaBbLE-OS-Install.sh        # legacy Sway-spin bootstrap installer (curl-first-contact path)
bash RaBbLE-OS-Bootstrap.sh      # run Ansible (assumes deps present)
./RaBbLE-OS-layerctl.sh status   # layer health at a glance
./RaBbLE-OS-dotctl.sh apply all  # deploy dotfiles
```

`RaBbLE-OS.ks` is the current netinstall/Kickstart path (Fedora netinstall → `%post` clones the
repo and runs Bootstrap.sh). Whether Install.sh or the KS is the canonical "first contact" path is
an open installer-strategy decision (see the Collective architecture audit, 2026-07-04) — not
resolved by this doc pass; both scripts exist in the repo today and both work.

## Reading Order for a New Session

1. This file — you are here
2. `AGENT.md` — rules and workspace map
3. `../RaBbLE-Grimoire/RaBbLE-OS/RaBbLE-OS-AgentGuide.md` — directory map, full navigation table
4. `../RaBbLE-Grimoire/RaBbLE-OS/RaBbLE-OS-Roadmap.md` — current phase, blockers
5. `../RaBbLE-Grimoire/RaBbLE-OS/fix/RaBbLE-OS-KnownIssues.md` — active bugs before touching anything
6. For Collective context → `../RaBbLE-Grimoire/RaBbLE-Agent/RaBbLE-Collective.md`

## Epoch Detail

`../RaBbLE-Grimoire/RaBbLE-OS/RaBbLE-OS-Roadmap.md` — epoch map, branch state, bootstrap checklist,
layer state map, power testing protocol.
