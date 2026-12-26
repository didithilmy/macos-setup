#!/bin/bash
set -eo pipefail

repo_url="https://github.com/didithilmy/macos-setup"

load_brew() {
  for brew_path in /opt/homebrew/bin/brew /usr/local/bin/brew; do
    if [ -x "$brew_path" ]; then
      eval "$("$brew_path" shellenv)"
      return 0
    fi
  done
  return 1
}

install_homebrew() {
  load_brew && return
  local installer
  installer="$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
  /bin/bash -c "$installer" </dev/tty
  load_brew
}

backup_dotfiles() {
  local suffix file
  suffix="backup-$(date +%Y%m%d%H%M%S)"
  for file in "$HOME/.zshrc" "$HOME/.gitconfig"; do
    if [ -f "$file" ]; then
      cp "$file" "$file.$suffix"
    fi
  done
}

apply_dotfiles() {
  if [ -d "$HOME/.local/share/chezmoi/.git" ]; then
    chezmoi update --init </dev/tty
  else
    chezmoi init --apply "$repo_url" </dev/tty
  fi
}

main() {
  [ "$(uname -s)" = Darwin ] || { echo "This script is for macOS only." >&2; exit 1; }
  export HOMEBREW_CASK_OPTS="--adopt"
  install_homebrew
  brew install chezmoi
  backup_dotfiles
  apply_dotfiles
  echo "Done. Open a new terminal."
}

main "$@"
