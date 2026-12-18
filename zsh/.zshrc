# Shared zsh config (stowed onto every host by Perimeter's bootstrap).
# Host-specific settings go in ~/.zshrc.local (not in git), sourced near the end.

# ── Plugin manager: zinit (self-installs on first shell) ────────────────────
ZINIT_HOME="${XDG_DATA_HOME:-${HOME}/.local/share}/zinit/zinit.git"
if [ ! -d "$ZINIT_HOME" ]; then
   mkdir -p "$(dirname $ZINIT_HOME)"
   git clone https://github.com/zdharma-continuum/zinit.git "$ZINIT_HOME"
fi
source "${ZINIT_HOME}/zinit.zsh"

# Plugins
zinit light zsh-users/zsh-syntax-highlighting
zinit light zsh-users/zsh-completions
zinit light zsh-users/zsh-autosuggestions

# Oh My Zsh snippets
zinit snippet OMZP::git
zinit snippet OMZP::sudo
zinit snippet OMZP::aws
zinit snippet OMZP::kubectl
zinit snippet OMZP::kubectx
zinit snippet OMZP::command-not-found

# Completions
autoload -Uz compinit && compinit
zinit cdreplay -q

# ── PATH (before anything that looks tools up) ──────────────────────────────
path=("$HOME/.local/bin" $path)

# ── Prompt: oh-my-posh, only if installed ───────────────────────────────────
if command -v oh-my-posh >/dev/null && [[ -f "$HOME/.config/slim-fat.omp.json" ]]; then
  eval "$(oh-my-posh init zsh --config "$HOME/.config/slim-fat.omp.json")"
fi

# ── Keybindings ─────────────────────────────────────────────────────────────
bindkey -e
bindkey '^p' history-search-backward
bindkey '^n' history-search-forward
bindkey '^[w' kill-region

# ── History ─────────────────────────────────────────────────────────────────
HISTSIZE=5000
HISTFILE=~/.zsh_history
SAVEHIST=$HISTSIZE
setopt appendhistory
setopt sharehistory
setopt hist_ignore_space
setopt hist_ignore_all_dups
setopt hist_save_no_dups
setopt hist_ignore_dups
setopt hist_find_no_dups

# ── Completion styling ──────────────────────────────────────────────────────
zstyle ':completion:*' matcher-list 'm:{a-z}={A-Za-z}'
zstyle ':completion:*' list-colors "${(s.:.)LS_COLORS}"
zstyle ':completion:*' menu no

# ── Aliases ─────────────────────────────────────────────────────────────────
alias ls='ls -lah --color'
alias la='ls -al --color'
alias vim='nvim'
alias c='clear'
alias dnfup='sudo dnf upgrade'

# ── Host-specific settings (not in git) ─────────────────────────────────────
[[ -f "$HOME/.zshrc.local" ]] && source "$HOME/.zshrc.local"

# ── Shell integrations: keep LAST (zoxide must initialise at the very end) ──
if command -v fzf >/dev/null && fzf --zsh >/dev/null 2>&1; then  # --zsh needs fzf >= 0.48
  eval "$(fzf --zsh)"
fi
# Skipped in Claude Code shells: their snapshots copy zoxide's `cd` function but
# not its hook, so zoxide would print a configuration warning on every command.
if command -v zoxide >/dev/null && [[ -z "$CLAUDECODE" ]]; then
  eval "$(zoxide init --cmd cd zsh)"
fi
