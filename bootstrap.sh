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

enable_touch_id_for_sudo() {
  local pam_file="/etc/pam.d/sudo_local" answer
  [ -f "$pam_file.template" ] && [ ! -e "$pam_file" ] || return 0
  read -r -p "Use Touch ID for sudo on this Mac? [y/N] " answer </dev/tty
  [[ "$answer" =~ ^[Yy]$ ]] || return 0
  sed 's/^#auth/auth/' "$pam_file.template" | sudo tee "$pam_file" >/dev/null \
    || echo "Could not enable Touch ID; continuing without it." >&2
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
    chezmoi update </dev/tty
  else
    chezmoi init --apply "$repo_url" </dev/tty
  fi
}

main() {
  [ "$(uname -s)" = Darwin ] || { echo "This script is for macOS only." >&2; exit 1; }
  export HOMEBREW_CASK_OPTS="--adopt"
  enable_touch_id_for_sudo
  install_homebrew
  brew install chezmoi
  backup_dotfiles
  apply_dotfiles
  echo "Done. Open a new terminal."
  echo "Install Proton Authenticator from the App Store: https://apps.apple.com/app/id6741758667"
}

main "$@"
