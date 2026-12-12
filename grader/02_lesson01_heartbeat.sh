#!/usr/bin/env bash
# 测试 02：第 1 周 串口波特率 + 心跳格式（20 分）
source "$(dirname "${BASH_SOURCE[0]}")/common.sh"

echo "== 第 1 周：点灯 + 串口心跳 =="
body="$(sketch_body lesson01_blink)"

if [[ -z "${body:-}" ]]; then
  bad "lesson01_blink 下没有 .ino 文件"
  finish
fi

need "串口波特率 115200"        'Serial\.begin[[:space:]]*\([[:space:]]*115200' "$body"
need "输出 HEARTBEAT 前缀"      'HEARTBEAT'                                "$body"
need "心跳带序号与毫秒时间戳"   'HEARTBEAT[^"]*%'                          "$body"

# 期待形如 HEARTBEAT %lu %lu 或 HEARTBEAT %d %lu
if grep -Eq 'HEARTBEAT[[:space:]]+%[a-z]+[[:space:]]+%[a-z]+' <<<"$body"; then
  ok "心跳格式为两个数字字段：HEARTBEAT <序号> <毫秒>"
else
  bad "心跳格式必须是 'HEARTBEAT <序号> <毫秒>'（两个数字字段）"
fi

need "使用 printf/print 输出"   'Serial\.(printf|print|println)'          "$body"
need "配置 LED 引脚为输出"      'pinMode[[:space:]]*\('                   "$body"

finish
