#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SKILL_NAME="solana-launchops"

printf "\nSolana LaunchOps Skill installer\n\n"
printf "1) Personal skills (~/.claude/skills)\n"
printf "2) Current project (./.claude/skills)\n"
printf "3) Custom directory\n"
printf "4) Cancel\n\n"
read -r -p "Select install location [1-4]: " choice

case "$choice" in
  1) target_base="$HOME/.claude/skills" ;;
  2) target_base="./.claude/skills" ;;
  3)
    read -r -p "Enter target directory: " target_base
    if [[ -z "$target_base" ]]; then
      echo "No target directory provided." >&2
      exit 1
    fi
    ;;
  4)
    echo "Installation cancelled."
    exit 0
    ;;
  *)
    echo "Invalid choice." >&2
    exit 1
    ;;
esac

target="$target_base/$SKILL_NAME"
case "$target_base" in
  */skills|*\\skills) claude_root="$(dirname "$target_base")" ;;
  *) claude_root="$target_base" ;;
esac

mkdir -p "$target"
cp -R "$SCRIPT_DIR/skill/." "$target/"

read -r -p "Install optional agents, commands, and rules too? [Y/n]: " optional_choice
case "$optional_choice" in
  n|N|no|NO)
    install_optional="false"
    ;;
  *)
    install_optional="true"
    ;;
esac

if [[ "$install_optional" == "true" ]]; then
  mkdir -p "$claude_root/agents" "$claude_root/commands" "$claude_root/rules/$SKILL_NAME"
  cp -R "$SCRIPT_DIR/agents/." "$claude_root/agents/"
  cp -R "$SCRIPT_DIR/commands/." "$claude_root/commands/"
  cp -R "$SCRIPT_DIR/rules/." "$claude_root/rules/$SKILL_NAME/"
fi

printf "\nInstalled %s to %s\n" "$SKILL_NAME" "$target"
printf "Entry point: %s/SKILL.md\n" "$target"
if [[ "$install_optional" == "true" ]]; then
  printf "Agents: %s/agents\n" "$claude_root"
  printf "Commands: %s/commands\n" "$claude_root"
  printf "Rules: %s/rules/%s\n" "$claude_root" "$SKILL_NAME"
fi
