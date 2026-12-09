# ==========================
# ENVIRONMENT VARIABLES & TERMINAL
# ==========================
export COLORTERM="truecolor"
export BAT_THEME="ansi"
export PATH="$HOME/.local/bin:$PATH"
export INFRA_FILE="$HOME/dev/ops/docker-compose.yml"

# ==========================
# HISTORY MANAGEMENT
# ==========================
HISTSIZE=50000
SAVEHIST=50000
HISTFILE=~/.zsh_history

setopt HIST_IGNORE_SPACE         # Do not record commands starting with a space
setopt HIST_IGNORE_DUPS          # Do not record consecutive duplicate commands
setopt HIST_IGNORE_ALL_DUPS      # Remove older duplicates if a command is re-executed
setopt HIST_REDUCE_BLANKS        # Remove superfluous blanks
setopt HIST_SAVE_NO_DUPS         # Do not write duplicate entries to .zsh_history

# ==========================
# CUSTOM ALIASES
# ==========================
[ -f ~/.aliases ] && source ~/.aliases

# ==========================
# ZSH COMPLETION INITIALIZATION
# ==========================
autoload -Uz compinit
if [[ -n ${ZDOTDIR:-$HOME}/.zcompdump(#qN.mh+24) ]]; then
  compinit
else
  compinit -C
fi

# ==========================
# NODE VERSION MANAGER (fnm)
# ==========================
if command -v fnm >/dev/null 2>&1; then
  eval "$(fnm env --use-on-cd --shell zsh)"
fi

# ==========================
# FUZZY SEARCH & NAVIGATION (FZF & ZOXIDE)
# ==========================
export FZF_DEFAULT_COMMAND='fd --type f --hidden --exclude .git'

# Minimalist palette (#121212 bg, neutral & muted accents)
export FZF_DEFAULT_OPTS=" \
  --color=bg+:#1f1f1f,bg:#121212,spinner:#879cb8,hl:#f5f5f5 \
  --color=fg:#d4d4d4,header:#8e8e8e,info:#c7ab7a,pointer:#e5e5e5 \
  --color=marker:#88ab92,fg+:#f5f5f5,prompt:#e5e5e5,hl+:#f5f5f5 \
  --color=selected-bg:#262626,border:#262626,label:#8e8e8e \
  --layout=reverse \
  --border=rounded \
  --height=40% \
  --prompt='❯ ' \
  --pointer='▶' \
  --marker='✓'"

# fzf keybindings (Ctrl+R for history, Alt+C for directory navigation)
command -v fzf >/dev/null 2>&1 && source <(fzf --zsh)

# zoxide mapped to `cd`
command -v zoxide >/dev/null 2>&1 && eval "$(zoxide init zsh --cmd cd)"

# ==========================
# STARSHIP & PLUGINS (Cross-Platform: Arch Linux / macOS)
# ==========================
command -v starship >/dev/null 2>&1 && eval "$(starship init zsh)"

# Autosuggestions styled with Minimalist muted gray (#666666)
ZSH_AUTOSUGGEST_HIGHLIGHT_STYLE="fg=#666666"

for plugin_dir in \
  "/usr/share/zsh/plugins" \
  "/opt/homebrew/share" \
  "/usr/local/share"; do
  [ -f "$plugin_dir/zsh-autosuggestions/zsh-autosuggestions.zsh" ] && \
    source "$plugin_dir/zsh-autosuggestions/zsh-autosuggestions.zsh"
  [ -f "$plugin_dir/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh" ] && \
    source "$plugin_dir/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh"
done
unset plugin_dir

# Angular CLI
command -v ng >/dev/null 2>&1 && source <(ng completion script)
