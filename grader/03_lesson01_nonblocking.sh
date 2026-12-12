#!/usr/bin/env bash
# 测试 03：第 1 周 非阻塞计时（10 分）
source "$(dirname "${BASH_SOURCE[0]}")/common.sh"

echo "== 第 1 周：millis() 非阻塞 =="
body="$(sketch_body lesson01_blink)"

if [[ -z "${body:-}" ]]; then
  bad "lesson01_blink 下没有 .ino 文件"
  finish
fi

need "使用 millis() 计时" 'millis[[:space:]]*\([[:space:]]*\)' "$body"

# 禁止 1000ms 及以上的字面量阻塞延时
if grep -Eq 'delay[[:space:]]*\([[:space:]]*[0-9]{4,}' <<<"$body"; then
  bad "出现 delay(1000) 及以上阻塞延时，请改用 millis() 计时"
else
  ok "没有 1 秒以上的阻塞延时"
fi

# 两次计时都用 millis 差值判断，避免溢出错误
if grep -Eq '(now|millis\(\))[[:space:]]*-[[:space:]]*[A-Za-z_]+[[:space:]]*>=' <<<"$body"; then
  ok "用 (now - last) >= interval 方式比较，正确处理 millis 溢出"
else
  info "没有识别到 (now - last) >= interval 写法，请确认计时方式"
  bad "请使用 now - last >= interval 的差值比较"
fi

finish
