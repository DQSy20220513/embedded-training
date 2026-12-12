#!/usr/bin/env bash
# 测试 07：第 3 周 状态切换与回显（10 分）
source "$(dirname "${BASH_SOURCE[0]}")/common.sh"

echo "== 第 3 周：STOP / START 状态机 =="
body="$(sketch_body lesson03_servo)"

if [[ -z "${body:-}" ]]; then
  bad "lesson03_servo 下没有 .ino 文件"
  finish
fi

need "支持 SERVO <角度> 命令" '"SERVO '     "$body"
need "回复 SERVO OK <角度>"   'SERVO OK'    "$body"
need "支持 STOP 命令"          '"STOP"'      "$body"
need "回复 STOPPED"            'STOPPED'     "$body"
need "支持 START 命令"         '"START"'     "$body"
need "回复 STARTED"            'STARTED'     "$body"

# 要有显式状态变量，而不是靠注释
if grep -Eq '(bool|int|uint8_t)[[:space:]]+(sweeping|running|isSweep|state)' <<<"$body"; then
  ok "用显式状态变量控制扫掠"
else
  bad "没有找到控制扫掠/停止的状态变量"
fi

# 停止时不应继续写扫掠角度
if grep -Eq 'if[[:space:]]*\([[:space:]]*!?sweeping' <<<"$body"; then
  ok "扫掠写入受状态变量保护"
else
  bad "扫掠写入没有被状态变量保护（STOP 后仍会自动写舵机角度）"
fi

finish
