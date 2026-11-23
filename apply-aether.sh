#!/usr/bin/env bash
# apply-aether.sh: put the current Aether look on this machine. One command, safe to repeat.
#   bash apply-aether.sh              dotfiles (dotctl), then VSCodium, GTK and the text console (Ansible, asks for sudo), then reload
#   bash apply-aether.sh --no-ansible dotfiles and reload only, no sudo
set -euo pipefail
cd "$(dirname "$(readlink -f "$0")")"
python3 ../RaBbLE-Grimoire/spells/palette.py check
bash RaBbLE-OS-dotctl.sh apply all
failed=0   # an Ansible failure must not stop the reload below
[[ "${1:-}" == --no-ansible ]] || (cd ansible && ansible-playbook -i inventory/hosts.yml site.yml -K --tags vscode,theming,palette) || failed=1   # one sudo prompt
# niri and kitty notice by themselves; these are told
pkill -USR2 -x waybar || true
pkill -USR1 -x kitty || true
makoctl reload 2>/dev/null || true
((failed)) && { echo "Ansible failed above. Dotfiles are applied and reloaded; the rest of the Ansible step is not."; exit 1; }
echo "Done. Restart VSCodium, Firefox and open Qt or GTK apps to see them change."
