#!/bin/sh

# AI tool directories to exclude from change detection
# These directories contain runtime configuration, not business code
EXCLUDE_PATTERN=' \.claude/\| \.superharness/\| \.cursor/\| \.gemini/\| \.codex/\| \.windsurf/\| \.augment/'

changes=$(git status --short)

if [ -z "$changes" ]; then
  exit 0
fi

# Filter out AI tool directories
filtered=$(echo "$changes" | grep -v "$EXCLUDE_PATTERN")

if [ -z "$filtered" ]; then
  exit 0
fi

echo '{"decision": "block", "reason": "检测到未提交的变更。请使用 @\"cc-commitely:auto-committer\" 提交代码。"}'
