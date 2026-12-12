#!/usr/bin/env bash
# 测试 01：仓库结构（10 分）
source "$(dirname "${BASH_SOURCE[0]}")/common.sh"

echo "== 检查三周作业目录 =="

for dir in lesson01_blink lesson02_serial lesson03_servo; do
  if [[ -d "$dir" ]]; then
    ok "目录存在：$dir"
  else
    bad "缺少目录：$dir"
    continue
  fi

  body="$(sketch_body "$dir")"
  if [[ -z "${body:-}" ]]; then
    bad "$dir 下没有 .ino 文件"
    continue
  fi

  lines=$(grep -cve '^[[:space:]]*$' <<<"$body")
  if [[ "$lines" -ge 20 ]]; then
    ok "$dir 有 $lines 行有效代码"
  else
    bad "$dir 只有 $lines 行有效代码，看起来没写完（模板本身是完整的，请在此基础上修改）"
  fi
done

finish
