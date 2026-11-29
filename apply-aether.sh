#!/usr/bin/env bash
# apply-aether.sh: put the current Aether look on this machine. One command, safe to repeat.
#   bash apply-aether.sh              dotfiles (dotctl), then VSCodium, GTK and the text console (Ansible, asks for sudo), then reload
#   bash apply-aether.sh --no-ansible dotfiles and reload only, no sudo
#   bash apply-aether.sh --boot       all of it, and the boot chain: GRUB, Plymouth (rebuilds every initramfs), login, Quickshell for the lock
# Everything is in main() so bash has read the whole file before it starts: editing it during a run is harmless.
set -euo pipefail

main() {
  cd "$(dirname "$(readlink -f "${BASH_SOURCE[0]}")")"
  python3 ../RaBbLE-Grimoire/spells/palette.py check
  bash ../RaBbLE-Grimoire/spells/boot-art.sh check || [[ "${1:-}" != --boot ]] || { echo "Redraw them first (line above)."; return 1; }
  bash RaBbLE-OS-dotctl.sh apply all
  # in place, so your windows stay; niri notices by itself. Before Ansible, so a failure there cannot skip it
  pkill -USR2 -x waybar || true
  pkill -USR1 -x kitty || true
  makoctl reload 2>/dev/null || true
  if [[ "${1:-}" != --no-ansible ]]; then
    local tags=vscode,theming,palette; [[ "${1:-}" == --boot ]] && tags+=,grub,plymouth,sddm,quickshell
    (cd ansible && ansible-playbook -i inventory/hosts.yml site.yml -K --tags "$tags") ||
      { echo "Ansible failed above. Dotfiles are applied and reloaded; the rest of the Ansible step is not."; return 1; }
  fi
  echo "Done. Quit VSCodium fully (Ctrl+Q, every window) and start it again: until then it says it is corrupt."
  echo "Restart Firefox and open a new shell (or: exec zsh)."
}

main "$@"
exit
