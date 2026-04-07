#!/bin/bash
set -e

SCRIPT_DIR="$(dirname "$0")"
CONFIG_FILE="$SCRIPT_DIR/config.sh"

echo "=== Weekly Worklog Setup ==="
echo ""

# Check: claude CLI
if ! command -v claude &>/dev/null; then
  echo "[MISSING] claude CLI not found."
  echo "  Install it from: https://claude.ai/code"
  echo "  Then re-run this script."
  exit 1
else
  echo "[OK] claude CLI found"
fi

# Check: gh CLI
if ! command -v gh &>/dev/null; then
  echo "[MISSING] GitHub CLI (gh) not found."
  echo "  macOS:  brew install gh"
  echo "  Others: https://cli.github.com/manual/installation"
  echo "  Then re-run this script."
  exit 1
else
  echo "[OK] gh CLI found"
fi

# Check: gh auth
if ! gh auth status &>/dev/null; then
  echo ""
  echo "[ACTION NEEDED] gh is not authenticated."
  echo "  Run:  gh auth login"
  echo "  Then re-run this script."
  exit 1
else
  echo "[OK] gh authenticated"
fi

# Config
echo ""
if [ -f "$CONFIG_FILE" ]; then
  echo "Config already exists at config.sh — skipping issue number prompt."
  echo "Edit config.sh directly if you need to change your issue number."
else
  read -rp "Enter your issue number (from https://github.com/fplaunchpad/project-management/issues): " ISSUE_NUM
  if [[ -z "$ISSUE_NUM" || ! "$ISSUE_NUM" =~ ^[0-9]+$ ]]; then
    echo "Invalid issue number. Please enter a number."
    exit 1
  fi
  sed "s/\"25\"/\"$ISSUE_NUM\"/" "$SCRIPT_DIR/config.sh.example" > "$CONFIG_FILE"
  echo "Created config.sh with issue number $ISSUE_NUM"
fi

chmod +x "$SCRIPT_DIR/post_worklog.sh"

echo ""
echo "Setup complete! Usage:"
echo "  1. Add your bullets to weekly_todo.txt"
echo "  2. Run ./post_worklog.sh to polish and post"
