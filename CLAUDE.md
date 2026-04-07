# Weekly Worklog Automation

## What this does
Every Saturday, reads `weekly_todo.txt`, polishes the raw notes into a professional worklog using Claude, and posts it as a comment on GitHub issue `fplaunchpad/project-management#25`.

## Folder structure
```
weekly_logs/
├── weekly_todo.txt   ← user writes raw bullets here each week
├── post_worklog.sh   ← formats, polishes, and posts
└── CLAUDE.md         ← this file
```

## Input format (weekly_todo.txt)
Write one bullet per line, crude notes are fine — Claude will polish them:
```
- Reagents paper: trying to understand the >> operator and how combinators expand
- CQS project: implemented the command/query separation layer for the CP coursework
```

## Output format (posted to GitHub)
```
**Worklog**
**Week 15, 2026**

- Reagents Paper: Studied the `>>` sequence operator, investigating how combinators are expanded and flattened at the language level.
- CQS Project: Implemented the command/query separation layer as part of the Concurrent Programming coursework.
```

## Ideas / Future work
- [ ] Clear `weekly_todo.txt` automatically after posting (or archive to `archive/YYYY-WW.txt`)
- [ ] Add a dry-run flag (`--dry-run`) to preview without posting
- [ ] Set up a Saturday cron via Claude Code's schedule system
- [ ] Support multiple sections (e.g. `## Work`, `## Learning`, `## Misc`) in the input
- [ ] Send a desktop notification on macOS after posting (via `osascript`)
- [ ] Weekly summary email in addition to GitHub comment
