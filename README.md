<p align="center">
  <img src="https://raw.githubusercontent.com/RaBbLE-Collective/RaBbLE-Grimoire/main/RaBbLE-OS/assets/logo.svg" width="128" alt="RaBbLE-OS">
</p>

<h1 align="center">RaBbLE-OS</h1>

<p align="center">The native RaBbLE desktop experience</p>

<p align="center">
  <img src="https://raw.githubusercontent.com/RaBbLE-Collective/RaBbLE-Grimoire/main/assets/badges/version-0.1.0.svg" alt="Version v0.1.0">
  <img src="https://raw.githubusercontent.com/RaBbLE-Collective/RaBbLE-Grimoire/main/RaBbLE-OS/assets/badges/base.svg" alt="Base: Fedora 44">
  <img src="https://raw.githubusercontent.com/RaBbLE-Collective/RaBbLE-Grimoire/main/RaBbLE-OS/assets/badges/desktop.svg" alt="Desktop: Hyprland, niri, GNOME">
  <img src="https://raw.githubusercontent.com/RaBbLE-Collective/RaBbLE-Grimoire/main/RaBbLE-OS/assets/badges/provision.svg" alt="Provision: Ansible">
  <img src="https://raw.githubusercontent.com/RaBbLE-Collective/RaBbLE-Grimoire/main/RaBbLE-OS/assets/badges/status.svg" alt="Status: Developer Preview">
</p>

<p align="center">
  <b><a href="https://joinrabble.world">Site</a></b> ·
  <b><a href="https://github.com/RaBbLE-Collective/RaBbLE-Grimoire/blob/main/RaBbLE-OS/RaBbLE-OS-AgentGuide.md">Docs</a></b> ·
  <b><a href="https://github.com/RaBbLE-Collective/RaBbLE-Grimoire/blob/main/RaBbLE-OS/RaBbLE-OS-KnownRoughEdges.md">Rough Edges</a></b>
</p>

---

## Overview

Built on **Fedora 44**, transformed.

I turn a fresh Fedora install into the native RaBbLE desktop. Every package, compositor config, boot screen, login theme, and Collective tool is declared in Ansible and synced from this repo.

> [!NOTE]
> **Developer Preview.** Not hardened. Read [Known Rough Edges](https://github.com/RaBbLE-Collective/RaBbLE-Grimoire/blob/main/RaBbLE-OS/RaBbLE-OS-KnownRoughEdges.md) first, including how to recover from a broken boot.

## Screenshots

| Plymouth Boot | Login (Hyprland) |
|---|---|
| ![Plymouth Boot](https://raw.githubusercontent.com/RaBbLE-Collective/RaBbLE-Grimoire/main/RaBbLE-OS/assets/shots/boot-plymouth.png) | ![Login Screen](https://raw.githubusercontent.com/RaBbLE-Collective/RaBbLE-Grimoire/main/RaBbLE-OS/assets/shots/boot-login.png) |

<p align="center">
  <img src="https://raw.githubusercontent.com/RaBbLE-Collective/RaBbLE-Grimoire/main/RaBbLE-OS/assets/shots/terminal-shell.png" alt="RaBbLE-OS Aether Shell">
</p>

## Default software

Hyprland is the primary desktop, with niri and GNOME configured alongside, styled with the RaBbLE palette and wired to the rest of the Collective.

| Layer | Included |
|---|---|
| **Compositors** | Hyprland (primary), niri, GNOME |
| **Bar & Shell** | Waybar, Fuzzel, Mako, SwayOSD, `rabble-shell` |
| **Terminal & CLI** | Kitty, Fastfetch, Yazi |
| **Apps & Theme** | VSCodium, Firefox, RaBbLE wallpapers and ANSI art |
| **Collective** | sCoRE, Aether, NeBuLA, Grimoire |

## Getting started

### Fedora bootstrap

On stock Fedora 44, with a network connection, give this to your coding agent or run it yourself:

```sh
curl -fsSL https://raw.githubusercontent.com/RaBbLE-Collective/RaBbLE-OS/main/RaBbLE-OS-Install.sh | bash
```

It clones this repo and runs the Ansible bootstrap.

### Netinstall ISO

Start from a clean image: `spells/build-iso.sh` bakes `RaBbLE-OS.ks` into a Fedora netinstall ISO.

The agent guide is `AGENT.md`. Everything else is in the Grimoire.

## Docs

[Agent Guide](https://github.com/RaBbLE-Collective/RaBbLE-Grimoire/blob/main/RaBbLE-OS/RaBbLE-OS-AgentGuide.md) · [Known Rough Edges](https://github.com/RaBbLE-Collective/RaBbLE-Grimoire/blob/main/RaBbLE-OS/RaBbLE-OS-KnownRoughEdges.md) · [Roadmap](https://github.com/RaBbLE-Collective/RaBbLE-Grimoire/blob/main/RaBbLE-OS/RaBbLE-OS-Roadmap.md) · [Reference](https://github.com/RaBbLE-Collective/RaBbLE-Grimoire/blob/main/RaBbLE-OS/RaBbLE-OS-Reference.md)

## License

Source-available under the RaBbLE Sovereign Accord: free for personal use, commercial use by agreement. See [LICENSE](LICENSE).
