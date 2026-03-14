#!/usr/bin/env bash
set -euo pipefail

if ! command -v typst >/dev/null 2>&1; then
  cat <<'EOF'
Typst is not installed.
Run ./install.sh first to install typst-cli.
EOF
  exit 1
fi

typst compile future-of-agentic-ai-software-development.typ future-of-agentic-ai-software-development.pdf
echo "Wrote future-of-agentic-ai-software-development.pdf"
