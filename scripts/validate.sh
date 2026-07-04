#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

AGENTS_DIR="$ROOT_DIR/.codex/agents"
SKILLS_DIR="$ROOT_DIR/.agents/skills"

if [ ! -d "$AGENTS_DIR" ]; then
  echo "Missing directory: .codex/agents"
  exit 1
fi

if [ ! -d "$SKILLS_DIR" ]; then
  echo "Missing directory: .agents/skills"
  exit 1
fi

missing=0

for file in "$AGENTS_DIR"/*.toml; do
  [ -e "$file" ] || continue

  grep -q '^name = ' "$file" || { echo "Missing name in $file"; missing=1; }
  grep -q '^description = ' "$file" || { echo "Missing description in $file"; missing=1; }
  grep -q '^developer_instructions = ' "$file" || { echo "Missing developer_instructions in $file"; missing=1; }
done

for skill in "$SKILLS_DIR"/*; do
  [ -d "$skill" ] || continue

  if [ ! -f "$skill/SKILL.md" ]; then
    echo "Missing SKILL.md in $skill"
    missing=1
    continue
  fi

  grep -q '^name:' "$skill/SKILL.md" || { echo "Missing name metadata in $skill/SKILL.md"; missing=1; }
  grep -q '^description:' "$skill/SKILL.md" || { echo "Missing description metadata in $skill/SKILL.md"; missing=1; }
done

if [ "$missing" -ne 0 ]; then
  echo "Validation failed."
  exit 1
fi

echo "Validation passed."