#!/bin/bash

REPO="ouchli/radiomics"
LOG_FILE="/home/ubuntu/pr_monitor_log.txt"
TIMESTAMP=$(date "+%Y-%m-%d %H:%M:%S")

echo "--- PR Status Check for $REPO at $TIMESTAMP ---" >> "$LOG_FILE"

# 使用 gh pr list 获取开放的 Pull Request 列表，并格式化输出
# --limit 100 确保获取足够多的 PR
# --template 格式化输出为简洁的表格
gh pr list --repo "$REPO" --state open --limit 100 --template '{{range .}}#{{.number}}	{{.title}}	{{.author.login}}	{{.updatedAt}}
{{end}}' >> "$LOG_FILE" 2>&1

# 检查是否有错误发生
if [ $? -ne 0 ]; then
    echo "Error running gh pr list. Check authentication or repository name." >> "$LOG_FILE"
fi

echo "---------------------------------------------------" >> "$LOG_FILE"
echo "" >> "$LOG_FILE"

# 打印最新状态到控制台（可选，但有助于调试和确认任务执行）
tail -n 10 "$LOG_FILE"
