# cc-commitely

A Claude Code plugin that automatically creates git commits after each session ends.

## How It Works

When Claude Code finishes a response (`Stop` event), the `auto-committer` agent is triggered. It inspects the working directory for uncommitted changes, classifies them by type, and creates a properly formatted commit.

```
Claude finishes responding
  └─ Stop hook fires
       └─ auto-committer agent starts
            ├─ git status (any changes?)
            ├─ git diff (what changed?)
            ├─ classify changes (feat / fix / refactor / ...)
            ├─ git add -A
            └─ git commit -m "<type>(<scope>): <subject>"
```

## Installation

```bash
claude plugin install mrlyk/cc-commitely
```

Or for local development:

```bash
claude --plugin-dir ./cc-commitely
```

## Commit Convention

See [`agents/auto-committer.md`](agents/auto-committer.md) to view or customize the commit format used by the agent.

## Development

```bash
# Test locally
claude --plugin-dir .

# Reload after changes (inside Claude Code)
/reload-plugins

# Validate plugin structure
claude plugin validate
```
