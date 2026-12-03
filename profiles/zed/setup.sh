#!/usr/bin/env bash
# Install the Zed editor (user-level, in ~/.local/zed.app and ~/.local/bin/zed).
set -euo pipefail
if [[ -x "$HOME/.local/bin/zed" ]]; then
	echo "zed already installed, skipping"
else
	curl -fsSL https://zed.dev/install.sh | sh
fi
