typeset -U path fpath

path=(
  ~/.local/bin
  /opt/homebrew/bin
  /opt/homebrew/sbin
  /opt/homebrew/opt/libpq/bin # psql
  ~/go/bin
  $path
)

# Shims, so apps and scripts find mise tools too. .zshrc activates mise fully.
(($+commands[mise])) && eval "$(mise activate zsh --shims)"
