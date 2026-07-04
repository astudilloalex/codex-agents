#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

mkdir -p "$HOME/.codex/agents"
mkdir -p "$HOME/.agents/skills"

cp "$ROOT_DIR/.codex/agents/"*.toml "$HOME/.codex/agents/"
cp -R "$ROOT_DIR/.agents/skills/"* "$HOME/.agents/skills/"

echo "Global Codex agents installed in: $HOME/.codex/agents"
echo "Global skills installed in: $HOME/.agents/skills"