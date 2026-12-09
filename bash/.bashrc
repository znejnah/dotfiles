# ==============================================================================
# BASH LINE EDITOR (ble.sh) - EARLY INITIALIZATION
# ==============================================================================
# Must intercept the interactive shell session before any terminal output or rendering
[[ $- == *i* ]] && source ~/.local/share/blesh/ble.sh --noattach


# ==============================================================================
# SYSTEM GLOBALS & DEFAULTS (Arch Linux)
# ==============================================================================
if [ -f /etc/bash.bashrc ]; then
  . /etc/bash.bashrc
fi


# ==============================================================================
# ENVIRONMENT VARIABLES
# ==============================================================================
export COLORTERM="truecolor"
export INFRA_FILE="$HOME/dev/ops/docker-compose.yml"

# Safely prepend local bin directories to PATH without duplication
if ! [[ "$PATH" =~ "$HOME/.local/bin:$HOME/bin:" ]]; then
  PATH="$HOME/.local/bin:$HOME/bin:$PATH"
fi
export PATH


# ==============================================================================
# CLI THEMES (Minimalist Palette)
# ==============================================================================
export BAT_THEME="ansi" # Inherits the 16 ANSI Minimalist colors from Kitty

# FZF Minimalist UI (Matte #121212 bg, #e5e5e5 / #88ab92 / #c7ab7a muted accents)
export FZF_DEFAULT_COMMAND='fd --type f --hidden --exclude .git'
export FZF_DEFAULT_OPTS=" \
  --color=bg+:#1f1f1f,bg:#121212,spinner:#879cb8,hl:#f5f5f5 \
  --color=fg:#d4d4d4,header:#8e8e8e,info:#c7ab7a,pointer:#e5e5e5 \
  --color=marker:#88ab92,fg+:#f5f5f5,prompt:#e5e5e5,hl+:#f5f5f5 \
  --color=selected-bg:#262626,border:#262626,label:#8e8e8e \
  --layout=reverse --height=40% --border=rounded \
  --prompt='❯ ' --pointer='▶' --marker='✓'"

# ==============================================================================
# BASH BEHAVIOR & HISTORY
# ==============================================================================
shopt -s autocd cdspell globstar checkwinsize histappend
set -o ignoreeof

# History limits and duplication control
HISTSIZE=50000
HISTFILESIZE=50000
HISTCONTROL=ignoreboth:erasedups

# Synchronize history across all open terminals in real time
PROMPT_COMMAND="history -a; history -c; history -r; $PROMPT_COMMAND"


# ==============================================================================
# CUSTOM DOTFILES & ALIASES
# ==============================================================================
[ -f ~/.aliases ] && source ~/.aliases


# ==============================================================================
# TOOL INTEGRATIONS (Strict Order Required)
# ==============================================================================
# 1. Node Version Manager
eval "$(fnm env --use-on-cd --shell bash)"

# 2. Navigation & Search
eval "$(fzf --bash)"
eval "$(zoxide init bash --cmd cd)"

# 3. Prompt
eval "$(starship init bash)"

# 4. Angular Autocompletion (Fail silently if not installed yet)
command -v ng >/dev/null 2>&1 && source <(ng completion script)


# ==============================================================================
# AUTOSTART HYPRLAND (TTY1)
# ==============================================================================
# Start GUI on first screen only
if [ -z "$WAYLAND_DISPLAY" ] && [ "$XDG_VTNR" -eq 1 ]; then
    exec start-hyprland
fi


# ==============================================================================
# BASH LINE EDITOR (ble.sh) - FINAL ATTACH
# ==============================================================================
# Must ALWAYS remain the very last line
[[ ${BLE_VERSION-} ]] && ble-attach
