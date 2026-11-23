#!/usr/bin/env bash
# apply-aether.sh: put the current Aether look on this machine. One command, safe to repeat.
#   bash apply-aether.sh              dotfiles (dotctl), then VSCodium, GTK and the text console (Ansible, asks for sudo), then reload
#   bash apply-aether.sh --no-ansible dotfiles and reload only, no sudo
# Everything is in main() so bash has read the whole file before it starts: editing it during a run is harmless.
set -euo pipefail

main() {
  cd "$(dirname "$(readlink -f "${BASH_SOURCE[0]}")")"
  python3 ../RaBbLE-Grimoire/spells/palette.py check
  bash RaBbLE-OS-dotctl.sh apply all
  # in place, so your windows stay; niri notices by itself. Before Ansible, so a failure there cannot skip it
  pkill -USR2 -x waybar || true
  pkill -USR1 -x kitty || true
  makoctl reload 2>/dev/null || true
  if [[ "${1:-}" != --no-ansible ]]; then
    (cd ansible && ansible-playbook -i inventory/hosts.yml site.yml -K --tags vscode,theming,palette) ||
      { echo "Ansible failed above. Dotfiles are applied and reloaded; the rest of the Ansible step is not."; return 1; }
  fi
  echo "Done. Quit VSCodium fully (Ctrl+Q, every window) and start it again: until then it says it is corrupt."
  echo "Restart Firefox and open a new shell (or: exec zsh)."
}

main "$@"
exit
