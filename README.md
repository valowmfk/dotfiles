Shell config, as GNU stow packages: `config` (oh-my-posh themes in ~/.config) and `zsh` (~/.zshrc).

Install: clone to ~/dotfiles, then `cd ~/dotfiles && stow config zsh`.
Do NOT run `stow .` — it folds the whole ~/.config into this repo (private keys included).

Requires zsh, stow, fzf (>= 0.48 for `fzf --zsh`), zoxide; optional oh-my-posh and nvim.
oh-my-posh: https://ohmyposh.dev/docs/installation/linux — Nerd Fonts: https://www.nerdfonts.com

Host-specific settings go in ~/.zshrc.local (sourced by .zshrc, not in this repo).
