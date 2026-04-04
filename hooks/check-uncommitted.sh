#!/bin/sh
if git diff --quiet && git diff --cached --quiet && \
   [ -z "$(git ls-files --others --exclude-standard)" ]; then
  exit 0
fi
echo '{"decision": "block", "reason": "检测到未提交的变更。请使用 @\"cc-commitely:auto-committer\" 提交代码。"}'
