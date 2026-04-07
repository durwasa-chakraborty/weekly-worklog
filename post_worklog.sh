#!/bin/bash

SCRIPT_DIR="$(dirname "$0")"
TODO_FILE="$SCRIPT_DIR/weekly_todo.txt"
CONFIG_FILE="$SCRIPT_DIR/config.sh"

if [ ! -f "$CONFIG_FILE" ]; then
  echo "Error: config.sh not found. Run ./setup.sh first."
  exit 1
fi
# shellcheck source=config.sh
source "$CONFIG_FILE"

if [ ! -f "$TODO_FILE" ]; then
  echo "Error: $TODO_FILE not found"
  exit 1
fi

# Calculate week number and year
WEEK=$(date +%V | sed 's/^0//')
YEAR=$(date +%Y)

# Read raw bullets (skip empty lines and comments)
RAW_BULLETS=""
while IFS= read -r line; do
  [[ -z "$line" || "$line" == \#* ]] && continue
  RAW_BULLETS+="${line}
"
done < "$TODO_FILE"

echo "Polishing worklog with Claude..."

# Use Claude CLI to polish the raw notes into professional worklog entries
POLISHED=$(echo "$RAW_BULLETS" | claude -p "You are formatting a developer's weekly worklog.
The user has written crude, informal bullet points about what they did this week.
Rewrite each bullet as a concise, professional worklog entry.
Rules:
- Keep one bullet per input line
- Start each with a short project/topic label followed by a colon (e.g. 'Reagents Paper:', 'CQS Project:')
- Make it sound like a professional update, not a stream of consciousness
- Preserve technical terms and specifics exactly
- Do NOT add extra bullets or merge lines
- Output ONLY the bullets, one per line, starting with '- '
- No preamble, no summary, no extra text

Raw bullets:
${RAW_BULLETS}")

BODY="**Worklog**
**Week ${WEEK}, ${YEAR}**

${POLISHED}"

echo ""
echo "---"
echo "$BODY"
echo "---"
echo ""

# Post to GitHub issue
if command -v gh &>/dev/null; then
  gh issue comment "$GITHUB_ISSUE" --repo fplaunchpad/project-management --body "$BODY"
  echo "Posted to GitHub issue fplaunchpad/project-management#${GITHUB_ISSUE}"
else
  echo "gh CLI not found — worklog printed above only."
fi
