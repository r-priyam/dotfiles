#!/bin/bash
set -euo pipefail

repo=~/Documents/dotfiles
answers=$repo/mise/miserc.local.toml

choose() {
  local question=$1 default=$2 reply i; shift 2
  while true; do
    printf '\n%s\n' "$question" >/dev/tty
    for ((i = 1; i <= $#; i++)); do printf '  %d) %s\n' "$i" "${!i%%=*}" >/dev/tty; done
    printf 'Choice [%d]: ' "$default" >/dev/tty
    read -r reply </dev/tty || exit 1
    reply=${reply:-$default}
    if [[ $reply =~ ^[0-9]$ ]] && ((reply >= 1 && reply <= $#)); then
      choice=${!reply#*=}
      return
    fi
  done
}

main() {
  local ask=no machine use guess=2
  if [ "${1:-}" = --ask ]; then
    ask=yes; shift
  fi

  if [ "$(defaults read com.apple.finder FXICloudDriveDocuments 2>/dev/null)" = 1 ]; then
    echo "iCloud is syncing your Documents folder, where the dotfiles live."
    echo "Turn off Desktop & Documents Folders under iCloud > Drive, then run this again."
    open "x-apple.systempreferences:com.apple.systempreferences.AppleIDSettings:icloud"
    exit 1
  fi

  if ! xcode-select -p >/dev/null 2>&1; then
    xcode-select --install || true
    echo "Click Install in the window that opened. Waiting for it to finish..."
    until xcode-select -p >/dev/null 2>&1; do sleep 5; done
  fi

  [ -d "$repo/.git" ] || git clone https://github.com/r-priyam/dotfiles.git "$repo"
  git -C "$repo" config core.hooksPath .githooks

  export PATH="$HOME/.local/bin:/opt/homebrew/bin:$PATH"
  command -v mise >/dev/null || curl -fsSL https://mise.run | sh

  # mise reads its global config from the repo.
  if [ "$(readlink ~/.config/mise || true)" != "$repo/mise" ]; then
    mkdir -p ~/.config
    if [ -e ~/.config/mise ] || [ -L ~/.config/mise ]; then
      mv ~/.config/mise ~/.config/mise.bak-"$(date +%Y%m%d%H%M%S)"
      echo "Moved your old ~/.config/mise aside."
    fi
    ln -s "$repo/mise" ~/.config/mise
  fi

  if [ "$ask" = yes ] || [ ! -f "$answers" ]; then
    pmset -g batt | grep -q InternalBattery && guess=1
    choose "What kind of Mac is this?" "$guess" "MacBook=macbook" "Desktop Mac (mini, Studio, iMac)=desktop"
    machine=$choice
    choose "What is it for?" 1 "Personal=personal" "Work=work"
    use=$choice
    printf 'env = ["%s", "%s"]\n' "$machine" "$use" >"$answers"
  fi
  echo "Setting up: $(cat "$answers")"
  cd ~ && mise bootstrap "$@" </dev/tty
}

main "$@"
