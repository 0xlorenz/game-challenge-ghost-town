#!/usr/bin/env bash
set -euo pipefail
apt-get update
apt-get install -y --no-install-recommends curl ca-certificates lld
curl -sSL https://valk-lang.dev/install.sh | bash
