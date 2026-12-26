#!/bin/bash
set -eo pipefail

export NVM_DIR="$HOME/.nvm"
if [ ! -s "$NVM_DIR/nvm.sh" ]; then
  curl -fsSL https://raw.githubusercontent.com/nvm-sh/nvm/v0.42.0/install.sh | PROFILE=/dev/null bash
fi

set +e
. "$NVM_DIR/nvm.sh"
nvm install --lts && nvm alias default 'lts/*'
