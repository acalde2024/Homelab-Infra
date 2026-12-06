#!/usr/bin/env bash
set -euo pipefail

# Run as root inside the Debian Codex container.
apt-get update
apt-get install -y --no-install-recommends bubblewrap ca-certificates curl git

if ! id codex >/dev/null 2>&1; then
  useradd --create-home --shell /bin/bash codex
fi

runuser -u codex -- bash -euo pipefail -c '
  cd "$HOME"
  curl -fsSL https://chatgpt.com/codex/install.sh | sh
  "$HOME/.local/bin/codex" --version
'
