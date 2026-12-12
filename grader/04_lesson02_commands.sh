#!/usr/bin/env bash
# 测试 04：第 2 周 三条命令齐全（25 分）
source "$(dirname "${BASH_SOURCE[0]}")/common.sh"

echo "== 第 2 周：串口命令解析 =="
body="$(sketch_body lesson02_serial)"

if [[ -z "${body:-}" ]]; then
  bad "lesson02_serial 下没有 .ino 文件"
  finish
fi

need "支持 PING 命令"        '"PING"'                "$body"
need "回复 PONG 与毫秒数"    '"PONG[^"]*%'            "$body"
need "支持 LED ON"          'LED ON'                 "$body"
need "支持 LED OFF"         'LED OFF'                "$body"
need "支持 THR 油门命令"     '"THR '                 "$body"
need "油门越界回复 THR ERR"  'THR ERR'               "$body"
need "油门合法回复 THR OK"   'THR OK'                "$body"
need "未知命令回复 ERR UNKNOWN" 'ERR UNKNOWN'        "$body"

# 越界判断（0-100）
if grep -Eq '([<>]=?[[:space:]]*100)|([<>]=?[[:space:]]*0)' <<<"$body"; then
  ok "存在范围校验（0–100）"
else
  bad "THR 命令没有做 0–100 范围校验"
fi

# 按行解析
if grep -Eq "\\\\n" <<<"$body"; then
  ok "按 '\\n' 切行解析"
else
  bad "没有按 '\\n' 切行解析"
fi

finish
