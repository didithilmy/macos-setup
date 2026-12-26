#!/bin/bash
set -eo pipefail

java_major=21

for brew_path in /opt/homebrew/bin/brew /usr/local/bin/brew; do
  [ -x "$brew_path" ] && eval "$("$brew_path" shellenv)" && break
done

if [ ! -d "$HOME/.sdkman" ]; then
  curl -fsSL "https://get.sdkman.io?rcupdate=false" | "$(brew --prefix)/bin/bash"
fi

"$(brew --prefix)/bin/bash" -s "$java_major" <<'SDK'
set -eo pipefail
platform=darwinx64
[ "$(uname -m)" = arm64 ] && platform=darwinarm64
version=$(curl -fsSL "https://api.sdkman.io/2/candidates/java/$platform/versions/all" \
  | tr -s ', \r' '\n' | grep -E "^$1(\.[0-9]+)*(\+[0-9]+)?-tem$" | sort -V | tail -1) \
  || { echo "No Temurin JDK $1 found in SDKMAN for $platform" >&2; exit 1; }
set +e
source "$HOME/.sdkman/bin/sdkman-init.sh"
sdkman_auto_answer=true
sdk install java "$version" && sdk default java "$version" || exit 1
sdk install maven || exit 1
sdk install gradle || exit 1
SDK
