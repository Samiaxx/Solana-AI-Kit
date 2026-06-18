#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SKILL_NAME="solana-launchops"
TARGET_BASE="$HOME/.claude/skills"

usage() {
  cat <<'HELP'
Solana LaunchOps Skill installer

Usage:
  ./install.sh [--personal | --project | --path PATH]

Options:
  --personal   Install to ~/.claude/skills/ (default)
  --project    Install to ./.claude/skills/
  --path PATH  Install skill into PATH/solana-launchops
  -h, --help   Show this help
HELP
}

while [[ $# -gt 0 ]]; do
  case "$1" in
    --personal)
      TARGET_BASE="$HOME/.claude/skills"
      shift
      ;;
    --project)
      TARGET_BASE="./.claude/skills"
      shift
      ;;
    --path)
      TARGET_BASE="${2:?missing path after --path}"
      shift 2
      ;;
    -h|--help)
      usage
      exit 0
      ;;
    *)
      echo "Unknown option: $1" >&2
      usage
      exit 1
      ;;
  esac
done

TARGET="$TARGET_BASE/$SKILL_NAME"
case "$TARGET_BASE" in
  */skills|*\\skills) CLAUDE_ROOT="$(dirname "$TARGET_BASE")" ;;
  *) CLAUDE_ROOT="$TARGET_BASE" ;;
esac

mkdir -p "$TARGET"
cp -R "$SCRIPT_DIR/skill/." "$TARGET/"

install_optional_surfaces() {
  mkdir -p "$CLAUDE_ROOT/agents" "$CLAUDE_ROOT/commands" "$CLAUDE_ROOT/rules/$SKILL_NAME"
  cp -R "$SCRIPT_DIR/agents/." "$CLAUDE_ROOT/agents/"
  cp -R "$SCRIPT_DIR/commands/." "$CLAUDE_ROOT/commands/"
  cp -R "$SCRIPT_DIR/rules/." "$CLAUDE_ROOT/rules/$SKILL_NAME/"
}

install_optional_surfaces

echo "Installed $SKILL_NAME to $TARGET"
echo "Entry point: $TARGET/SKILL.md"
echo "Installed agents to $CLAUDE_ROOT/agents"
echo "Installed commands to $CLAUDE_ROOT/commands"
echo "Installed rules to $CLAUDE_ROOT/rules/$SKILL_NAME"
