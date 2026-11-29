# RaBbLE-OS

A Fedora 44 setup that turns a fresh install into the RaBbLE desktop: Hyprland (niri and GNOME are also configured), the RaBbLE theme, boot and login screens, and the tools for the rest of the Collective. Built with Ansible, so every package and config file comes from this repo.

**Developer Preview.** It targets generic x86_64 PCs and is the author's daily driver, but it is not hardened. Read [Known Rough Edges](https://github.com/RaBbLE-Collective/RaBbLE-Grimoire/blob/main/RaBbLE-OS/RaBbLE-OS-KnownRoughEdges.md) first, including how to recover from a broken boot.

## Quickstart

**Human.** On a spare machine or VM running stock Fedora 44 (Sway spin), with a network connection:

```sh
curl -fsSL https://raw.githubusercontent.com/RaBbLE-Collective/RaBbLE-OS/main/RaBbLE-OS-Install.sh | bash
```

It clones this repo to `~/RaBbLE-OS` and runs the Ansible bootstrap. A netinstall ISO route (Kickstart) is in the reference below.

**Agent.** Read `RaBbLE-Grimoire/RaBbLE-OS/RaBbLE-OS-AgentGuide.md`, then `AGENT.md`. Edit `config/` and deploy with `RaBbLE-OS-dotctl.sh apply`; add packages in `ansible/packages/manifest.yml`.

## Docs

All documentation is in the [Grimoire](https://github.com/RaBbLE-Collective/RaBbLE-Grimoire/blob/main/RaBbLE-OS/RaBbLE-OS-AgentGuide.md): [Agent Guide](https://github.com/RaBbLE-Collective/RaBbLE-Grimoire/blob/main/RaBbLE-OS/RaBbLE-OS-AgentGuide.md) · [Known Rough Edges](https://github.com/RaBbLE-Collective/RaBbLE-Grimoire/blob/main/RaBbLE-OS/RaBbLE-OS-KnownRoughEdges.md) · [Roadmap](https://github.com/RaBbLE-Collective/RaBbLE-Grimoire/blob/main/RaBbLE-OS/RaBbLE-OS-Roadmap.md) · [Commands and layout](https://github.com/RaBbLE-Collective/RaBbLE-Grimoire/blob/main/RaBbLE-OS/RaBbLE-OS-Reference.md)

## Licence

Source-available under the RaBbLE Sovereign Accord: free for personal use, commercial use by agreement. See [LICENSE](LICENSE).
