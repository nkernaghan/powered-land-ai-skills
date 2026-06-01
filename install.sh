#!/usr/bin/env bash
# Powered Land — AI Stack installer
# Copies every skill and agent in this repo into your Claude Code config.
# MCPs need API keys, so they're a separate manual step (see README).

set -e
HERE="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SKILLS_DIR="$HOME/.claude/skills"
AGENTS_DIR="$HOME/.claude/agents"

mkdir -p "$SKILLS_DIR" "$AGENTS_DIR"

echo "Installing skills -> $SKILLS_DIR"
for s in "$HERE"/skills/*/; do
  name="$(basename "$s")"
  rm -rf "$SKILLS_DIR/$name"
  cp -r "$s" "$SKILLS_DIR/$name"
  echo "  + $name"
done

echo "Installing agents -> $AGENTS_DIR"
for a in "$HERE"/agents/*.md; do
  name="$(basename "$a")"
  cp "$a" "$AGENTS_DIR/$name"
  echo "  + $name"
done

echo ""
echo "Done. Restart Claude Code so it picks up the new skills and agents."
