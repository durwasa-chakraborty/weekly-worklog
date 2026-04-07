# Weekly Worklog

Writes your rough weekly bullets to a polished GitHub comment using Claude.

## Setup (one time)

**Prerequisites:**
- [Claude Code CLI](https://claude.ai/code) — for polishing the notes
- [GitHub CLI](https://cli.github.com) — for posting (`brew install gh` on macOS)
- Authenticate gh: `gh auth login`

**Then:**

```bash
./setup.sh
```

This checks dependencies and asks for your issue number from [fplaunchpad/project-management](https://github.com/fplaunchpad/project-management/issues).

## Every week

1. Add your bullets to `weekly_todo.txt` (rough notes are fine):
   ```
   - worked on the auth refactor, figured out the token expiry edge case
   - read through the reagents paper section 3
   ```

2. Post it:
   ```bash
   ./post_worklog.sh
   ```

Claude polishes the bullets and posts them as a comment on your issue.
