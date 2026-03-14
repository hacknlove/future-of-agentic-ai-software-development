#!/usr/bin/env bash
set -euo pipefail

if command -v typst >/dev/null 2>&1; then
  echo "Typst is already installed."
  exit 0
fi

if command -v snap >/dev/null 2>&1; then
  echo "Installing Typst via snap..."
  sudo snap install typst
  exit 0
fi

if command -v cargo >/dev/null 2>&1; then
  echo "Installing typst-cli via cargo..."
  cargo install typst-cli
  exit 0
fi

cat <<'EOF'
Typst is not installed and no installer was found.

Install a Typst binary for your platform, then retry:
https://github.com/typst/typst/releases

If you have Rust installed, you can also run:
  cargo install typst-cli
EOF
exit 1
