# cc-commitely

[English](README.md)

一个 [Claude Code](https://docs.anthropic.com/en/docs/claude-code) 插件，在每次会话结束后自动检测未提交的变更，并按照 [Conventional Commits](https://www.conventionalcommits.org/) 规范创建格式化的 git commit。

## 工作原理

```
Claude Code 完成响应
  └── Stop hook 触发
       └── check-uncommitted.sh 执行
            ├── 无变更？ → 正常退出
            └── 检测到变更？ → 阻止退出，触发 agent
                 └── cc-commitely:auto-committer agent（Haiku）
                      ├── git log → 检测提交语言
                      ├── git diff → 分析变更
                      ├── 语义分组 → 按功能归类
                      └── git commit（每组一次提交）
```

1. Claude Code 完成响应时，`Stop` hook 运行 shell 脚本检查是否有未提交的变更。
2. 如果检测到变更，hook 会阻止 Claude 停止并触发 `auto-committer` agent。
3. Agent 使用 Claude Haiku 模型运行以节省 token，通过 `git diff` 分析所有变更，按语义目的分组，每组创建一个符合 Conventional Commits 规范的 commit。
4. 提交信息语言根据最近的 `git log` 历史自动检测。

**排除目录**：变更检测脚本会自动忽略以下 AI 工具目录，因为它们包含的是运行时配置而非业务代码：`.claude/`、`.superharness/`、`.cursor/`、`.gemini/`、`.codex/`、`.windsurf/`、`.augment/`。如需提交这些目录下的文件，请手动执行 `git add` 和 `git commit`。

## 安装

### 第 1 步：添加 marketplace

```bash
/plugin marketplace add Mrlyk/cc-commitely
```

### 第 2 步：安装插件

```bash
/plugin install cc-commitely@mrlyk-plugins
```

安装时会提示选择安装范围：

| 范围 | 说明 |
|------|------|
| **user**（默认） | 在所有项目中可用 |
| **project** | 通过 `.claude/settings.json` 与协作者共享 |
| **local** | 仅在当前仓库中对你自己生效，不共享 |

### 第 3 步：重新加载

```bash
/reload-plugins
```

### 替代方案：本地开发测试

```bash
claude --plugin-dir /path/to/cc-commitely
```

更多详情参见[插件发现指南](https://code.claude.com/docs/zh-CN/discover-plugins)。

## 提交规范

格式：`<type>(<scope>): <subject>`

| 类型 | 说明 |
|------|------|
| `feat` | 新功能 |
| `fix` | 修复 bug |
| `refactor` | 重构代码（非新功能、非修复） |
| `docs` | 仅文档变更 |
| `chore` | 构建过程、依赖更新或辅助工具变更 |
| `test` | 添加或更新测试 |
| `style` | 格式调整、空格 — 不影响逻辑 |
| `perf` | 性能优化 |
| `build` | 构建系统或外部依赖的变更 |
| `ci` | CI 配置变更 |
| `revert` | 回滚之前的提交 |

提交信息语言根据最近的 git log 历史自动检测。

```
feat(auth): 新增 GitHub OAuth2 登录
fix(hooks): prevent double-commit on rapid stop events
```

## 插件结构

```
cc-commitely/
├── .claude-plugin/
│   └── plugin.json          # 插件清单
├── agents/
│   └── auto-committer.md    # Haiku agent：提交工作流与规范
├── hooks/
│   ├── hooks.json            # Stop hook 配置
│   └── check-uncommitted.sh  # 检测未提交变更
```

## 开发

```bash
# 本地测试
claude --plugin-dir .

# 修改后重新加载（在 Claude Code 内执行）
/reload-plugins

# 验证插件结构
claude plugin validate
```

## 许可证

[MIT](LICENSE)
