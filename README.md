# cc-plugins

A collection of [Claude Code](https://code.claude.com/docs/en/overview) plugins to enhance your development workflow.

## Plugins

| Plugin | Description |
|--------|-------------|
| [cc-commitely](plugins/cc-commitely/) | Auto-commit with Conventional Commits after each session |
| [superskills](https://github.com/Mrlyk/superskills) | Less is more: minimal coding harness — self-learning, convention discovery, clarification, final test pass |

## Installation

### 1. Add the marketplace

```bash
/plugin marketplace add Mrlyk/cc-plugins
```

### 2. Install a plugin

```bash
/plugin install cc-commitely@mrlyk-plugins
/plugin install superskills@mrlyk-plugins
```

### 3. Reload

```bash
/reload-plugins
```

For more details, see the [plugin discovery guide](https://code.claude.com/docs/en/discover-plugins).

### Local development

```bash
claude --plugin-dir ./plugins/cc-commitely
```

## Update

```bash
/plugin marketplace update
```

## Contributing

Each plugin lives in its own directory under `plugins/`. See individual plugin READMEs for details.

## License

[MIT](LICENSE)
