export GLOW_STYLE="$HOME/dotfiles/theme/glow.json"

md() {
  glow -p -w "$(tput cols)" "$@"
}
