# colors.zsh — RaBbLE palette terminal color environment
# Sourced by both .zshrc and .bashrc (POSIX-compatible sh syntax)
# Palette source: grimoire/RaBbLE-Palette.md

# Colours by name: RaBbLE-Grimoire/spells/palette.py writes rabble-palette.sh
. "${ZDOTDIR:-$HOME/.config/zsh}/rabble-palette.sh"

# ── LS_COLORS ─────────────────────────────────────────────────────────────────
LS_COLORS='rs=0'
LS_COLORS+=":di=38;2;${RABBLE_RGB_VIOLET}"          # directory        → violet
LS_COLORS+=":ln=38;2;${RABBLE_RGB_CYAN}"           # symlink          → cyan
LS_COLORS+=':mh=00'                # hard link
LS_COLORS+=":pi=38;2;${RABBLE_RGB_YELLOW}"          # named pipe       → yellow
LS_COLORS+=":so=38;2;${RABBLE_RGB_MAGENTA}"          # socket           → magenta
LS_COLORS+=":do=38;2;${RABBLE_RGB_VIOLET}"          # door             → violet
LS_COLORS+=":bd=38;2;${RABBLE_RGB_YELLOW};01"       # block device     → yellow bold
LS_COLORS+=":cd=38;2;${RABBLE_RGB_YELLOW};01"       # char device      → yellow bold
LS_COLORS+=":or=38;2;${RABBLE_RGB_RED};01"       # orphan symlink   → red bold
LS_COLORS+=':mi=00'                # missing target
LS_COLORS+=":su=48;2;${RABBLE_RGB_MAGENTA};38;2;${RABBLE_RGB_TEXT}"  # setuid           → magenta bg
LS_COLORS+=":sg=48;2;${RABBLE_RGB_YELLOW};38;2;${RABBLE_RGB_BG}"   # setgid           → yellow bg
LS_COLORS+=':ca=00'                # capability
LS_COLORS+=":tw=38;2;${RABBLE_RGB_VIOLET};04"       # sticky + writable → violet underline
LS_COLORS+=":ow=38;2;${RABBLE_RGB_VIOLET}"          # other-writable   → violet
LS_COLORS+=":st=48;2;${RABBLE_RGB_CYAN};38;2;${RABBLE_RGB_BG}"    # sticky           → cyan bg
LS_COLORS+=":ex=38;2;${RABBLE_RGB_MAGENTA}"          # executable       → magenta
# Archives
LS_COLORS+=":*.tar=38;2;${RABBLE_RGB_YELLOW}:*.tgz=38;2;${RABBLE_RGB_YELLOW}:*.zip=38;2;${RABBLE_RGB_YELLOW}:*.gz=38;2;${RABBLE_RGB_YELLOW}"
LS_COLORS+=":*.bz2=38;2;${RABBLE_RGB_YELLOW}:*.xz=38;2;${RABBLE_RGB_YELLOW}:*.zst=38;2;${RABBLE_RGB_YELLOW}:*.7z=38;2;${RABBLE_RGB_YELLOW}"
LS_COLORS+=":*.rar=38;2;${RABBLE_RGB_YELLOW}:*.deb=38;2;${RABBLE_RGB_YELLOW}:*.rpm=38;2;${RABBLE_RGB_YELLOW}"
# Media
LS_COLORS+=":*.mp3=38;2;${RABBLE_RGB_VIOLET}:*.flac=38;2;${RABBLE_RGB_VIOLET}:*.wav=38;2;${RABBLE_RGB_VIOLET}:*.ogg=38;2;${RABBLE_RGB_VIOLET}"
LS_COLORS+=":*.mp4=38;2;${RABBLE_RGB_VIOLET}:*.mkv=38;2;${RABBLE_RGB_VIOLET}:*.avi=38;2;${RABBLE_RGB_VIOLET}:*.mov=38;2;${RABBLE_RGB_VIOLET}"
LS_COLORS+=":*.webm=38;2;${RABBLE_RGB_VIOLET}"
# Images
LS_COLORS+=":*.png=38;2;${RABBLE_RGB_CYAN}:*.jpg=38;2;${RABBLE_RGB_CYAN}:*.jpeg=38;2;${RABBLE_RGB_CYAN}:*.gif=38;2;${RABBLE_RGB_CYAN}"
LS_COLORS+=":*.svg=38;2;${RABBLE_RGB_CYAN}:*.webp=38;2;${RABBLE_RGB_CYAN}:*.ico=38;2;${RABBLE_RGB_CYAN}"
# Docs/data
LS_COLORS+=":*.pdf=38;2;${RABBLE_RGB_YELLOW}:*.md=38;2;${RABBLE_RGB_GREEN}:*.txt=38;2;${RABBLE_RGB_GREEN}"
LS_COLORS+=":*.yml=38;2;${RABBLE_RGB_GREEN}:*.yaml=38;2;${RABBLE_RGB_GREEN}:*.json=38;2;${RABBLE_RGB_GREEN}:*.toml=38;2;${RABBLE_RGB_GREEN}"
LS_COLORS+=":*.xml=38;2;${RABBLE_RGB_GREEN}:*.csv=38;2;${RABBLE_RGB_GREEN}"
# Code
LS_COLORS+=":*.py=38;2;${RABBLE_RGB_MAGENTA}:*.sh=38;2;${RABBLE_RGB_MAGENTA}:*.zsh=38;2;${RABBLE_RGB_MAGENTA}:*.bash=38;2;${RABBLE_RGB_MAGENTA}"
LS_COLORS+=":*.rs=38;2;${RABBLE_RGB_MAGENTA}:*.go=38;2;${RABBLE_RGB_MAGENTA}:*.js=38;2;${RABBLE_RGB_MAGENTA}:*.ts=38;2;${RABBLE_RGB_MAGENTA}"
export LS_COLORS

# ── bat ───────────────────────────────────────────────────────────────────────
export BAT_THEME="Dracula"

# ── fzf ───────────────────────────────────────────────────────────────────────
export FZF_DEFAULT_OPTS="
  --color=bg:#0a0010,bg+:#12132a,fg:#e8e6f0,fg+:#e8e6f0
  --color=hl:#ff2d9b,hl+:#ff2d9b,border:#2a2840,header:#6b6880
  --color=info:#bf5fff,prompt:#ff2d9b,pointer:#00f5ff
  --color=marker:#50fa7b,spinner:#00f5ff
  --height=40% --layout=reverse --border=rounded
"

# ── man/less colors ───────────────────────────────────────────────────────────
export LESS_TERMCAP_mb=$'\e['"38;2;${RABBLE_RGB_MAGENTA}m"         # begin blink    magenta
export LESS_TERMCAP_md=$'\e['"38;2;${RABBLE_RGB_MAGENTA}m"         # begin bold     magenta
export LESS_TERMCAP_me=$'\e[0m'                # reset
export LESS_TERMCAP_se=$'\e[0m'                # reset standout
export LESS_TERMCAP_so=$'\e['"48;2;${RABBLE_RGB_MAGENTA};38;2;${RABBLE_RGB_BG}m"  # standout       magenta bg
export LESS_TERMCAP_ue=$'\e[0m'                # reset underline
export LESS_TERMCAP_us=$'\e['"38;2;${RABBLE_RGB_CYAN}m"          # underline       cyan

# ── grep ──────────────────────────────────────────────────────────────────────
export GREP_COLORS="ms=38;2;${RABBLE_RGB_MAGENTA}:mc=38;2;${RABBLE_RGB_MAGENTA}:sl=:cx=:fn=38;2;${RABBLE_RGB_CYAN}:ln=38;2;${RABBLE_RGB_VIOLET}:bn=38;2;${RABBLE_RGB_VIOLET}:se=38;2;${RABBLE_RGB_MUTED}"
