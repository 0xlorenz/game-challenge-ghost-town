#!/usr/bin/env bash
set -euo pipefail
export PATH="$HOME/.vman/bin:$HOME/.local/bin:$PATH"
if ! command -v valk >/dev/null 2>&1; then
    curl -sSL https://valk-lang.dev/install.sh | bash
    export PATH="$HOME/.vman/bin:$HOME/.local/bin:$PATH"
fi
cp -f terrain.txt web/terrain.txt
valk build ./src --release -o ./ghost-town-server
