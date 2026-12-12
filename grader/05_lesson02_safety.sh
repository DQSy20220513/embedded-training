#!/usr/bin/env bash
# 测试 05：第 2 周 缓冲区安全与非法输入（10 分）
source "$(dirname "${BASH_SOURCE[0]}")/common.sh"

echo "== 第 2 周：缓冲区安全 =="
body="$(sketch_body lesson02_serial)"

if [[ -z "${body:-}" ]]; then
  bad "lesson02_serial 下没有 .ino 文件"
  finish
fi

need "使用 Serial.available() 逐字节读" 'Serial\.available[[:space:]]*\([[:space:]]*\)' "$body"
need "有缓冲区长度上限" 'kLineMax|LINE_MAX|sizeof|MAX_LEN|BUF_SIZE'            "$body"

# 拒绝可能无休止阻塞的读取方式
forbid "不要用 Serial.parseInt()（会卡住 loop）" 'Serial\.parseInt'           "$body"
forbid "不要用 Serial.readString()（阻塞且无长度保护）" 'Serial\.readString\(' "$body"

# 超长/非法输入要有处理
if grep -Eq 'TOO_LONG|too long|丢弃|overflow' <<<"$body"; then
  ok "超长行有处理（丢弃或报错）"
else
  bad "超长行没有处理，缓冲区会溢出"
fi

finish
