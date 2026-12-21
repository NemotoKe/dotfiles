#!/usr/bin/env bash
set -e

DOTFILES="$HOME/dotfiles"

python3 "$DOTFILES/scripts/generate-theme.py"

mkdir -p "$HOME/.config/nvim"
mkdir -p "$HOME/.config/ghostty"
mkdir -p "$HOME/.config/karabiner"
mkdir -p "$HOME/.hammerspoon"

cp "$DOTFILES/vim/.vimrc" \
   "$HOME/.vimrc"

cp "$DOTFILES/nvim/init.vim" \
   "$HOME/.config/nvim/init.vim"

rsync -a --delete \
  "$DOTFILES/ghostty/" \
  "$HOME/.config/ghostty/"

cp "$DOTFILES/karabiner/karabiner.json" \
   "$HOME/.config/karabiner/karabiner.json"

# Enable vi editing in interactive Bash without replacing the user's .bashrc.
bash_vi='if [[ $- == *i* ]]; then set -o vi; fi'
if ! grep -Fqx -- "$bash_vi" "$HOME/.bashrc" 2>/dev/null; then
  printf '\n%s\n' "$bash_vi" >> "$HOME/.bashrc"
fi

# Cycle through completions with Tab in vi insert mode.
bash_tab='if [[ $- == *i* ]]; then bind -m vi-insert "TAB: menu-complete"; fi'
if ! grep -Fqx -- "$bash_tab" "$HOME/.bashrc"; then
  printf '\n%s\n' "$bash_tab" >> "$HOME/.bashrc"
fi

bash_glow='if [ -r "$HOME/dotfiles/scripts/glow.sh" ]; then . "$HOME/dotfiles/scripts/glow.sh"; fi'
if ! grep -Fqx -- "$bash_glow" "$HOME/.bashrc"; then
  printf '\n%s\n' "$bash_glow" >> "$HOME/.bashrc"
fi

cp "$DOTFILES/zsh/.zshrc" \
   "$HOME/.zshrc"

rsync -a --delete \
  "$DOTFILES/hammerspoon/" \
  "$HOME/.hammerspoon/"

echo "dotfiles applied"
