# cc-commitely

[中文文档](README.zh-CN.md)

A [Claude Code](https://docs.anthropic.com/en/docs/claude-code) plugin that automatically detects uncommitted changes and creates well-formatted git commits following the [Conventional Commits](https://www.conventionalcommits.org/) specification.

## How It Works

```
Claude Code finishes responding
  └── Stop hook fires
       └── check-uncommitted.sh runs
            ├── No changes? → exit normally
            └── Changes detected? → block stop, trigger agent
                 └── cc-commitely:auto-committer agent (Haiku)
                      ├── git log → detect commit language
                      ├── git diff → analyze changes
                      ├── semantic grouping → group by feature
                      └── git commit (one per group)
```

1. When Claude Code finishes a response, the `Stop` hook runs a shell script to check for uncommitted changes.
2. If changes are detected, the hook blocks Claude from stopping and triggers the `auto-committer` agent.
3. The agent runs on Claude Haiku to save tokens, analyzes all changes via `git diff`, groups them by semantic purpose, and creates one commit per group following the Conventional Commits format.
4. Commit subject language is auto-detected from recent `git log` history.

**Excluded directories**: The change detection script automatically ignores the following AI tool directories, as they contain runtime configuration rather than business code: `.claude/`, `.superharness/`, `.cursor/`, `.gemini/`, `.codex/`, `.windsurf/`, `.augment/`. If you need to commit files in these directories, use `git add` and `git commit` manually.

## Installation

### Step 1: Add the marketplace

```bash
/plugin marketplace add Mrlyk/cc-commitely
```

### Step 2: Install the plugin

```bash
/plugin install cc-commitely@mrlyk-plugins
```

You will be prompted to choose an installation scope:

| Scope | Description |
|-------|-------------|
| **user** (default) | Available across all your projects |
| **project** | Shared with collaborators via `.claude/settings.json` |
| **local** | Only for you in this repo, not shared |

### Step 3: Reload

```bash
/reload-plugins
```

### Alternative: Local development

```bash
claude --plugin-dir /path/to/cc-commitely
```

For more details, see the [plugin discovery guide](https://code.claude.com/docs/en/discover-plugins).

## Commit Convention

Format: `<type>(<scope>): <subject>`

| Type | Description |
|------|-------------|
| `feat` | A new feature |
| `fix` | A bug fix |
| `refactor` | Code change that neither fixes a bug nor adds a feature |
| `docs` | Documentation only changes |
| `chore` | Build process, dependency updates, or auxiliary tool changes |
| `test` | Adding or updating tests |
| `style` | Formatting, whitespace — no logic change |
| `perf` | Performance improvement |
| `build` | Changes to build system or external dependencies |
| `ci` | Changes to CI configuration |
| `revert` | Reverts a previous commit |

The commit subject language is auto-detected from recent git log history.

```
feat(auth): add OAuth2 login with GitHub
fix(hooks): 修复快速停止事件导致重复提交的问题
```

## Plugin Structure

```
cc-commitely/
├── .claude-plugin/
│   └── plugin.json          # Plugin manifest
├── agents/
│   └── auto-committer.md    # Haiku agent: commit workflow & convention
├── hooks/
│   ├── hooks.json            # Stop hook configuration
│   └── check-uncommitted.sh  # Detects uncommitted changes
```

## Development

```bash
# Test locally
claude --plugin-dir .

# Reload after changes (inside Claude Code)
/reload-plugins

# Validate plugin structure
claude plugin validate
```

## License

[MIT](LICENSE)
