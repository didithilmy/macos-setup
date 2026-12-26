# macos-setup

## New Mac

    curl -fsSL https://raw.githubusercontent.com/didithilmy/macos-setup/main/bootstrap.sh | bash

It installs Homebrew and chezmoi, then installs everything.
On macOS 14 or later it first offers to use Touch ID for sudo. This applies to all sudo
commands on that Mac. To undo it, delete /etc/pam.d/sudo_local with sudo.
It replaces ~/.zshrc and ~/.gitconfig, after saving a timestamped backup of each.
Keep machine-only settings in ~/.zshrc.local and ~/.gitconfig.local.

To preview changes later, run `chezmoi diff`.

Install Proton Authenticator by hand from the App Store, as it cannot be scripted:
https://apps.apple.com/app/id6741758667

## Changing things

- Apps and tools: `chezmoi cd`, edit `Brewfile`, `exit`, then `chezmoi apply`.
- Shell or Git config: `chezmoi edit ~/.zshrc`, then `chezmoi apply`.
- Java version: change `java_major` in `run_onchange_after_20-java.sh`.
- Share changes: commit and push from `chezmoi cd`. On another Mac, `chezmoi update`.
