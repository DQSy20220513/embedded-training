#!/usr/bin/env bash
# 测试 06：第 3 周 舵机 PWM 配置（15 分）
source "$(dirname "${BASH_SOURCE[0]}")/common.sh"

echo "== 第 3 周：舵机 PWM =="
body="$(sketch_body lesson03_servo)"

if [[ -z "${body:-}" ]]; then
  bad "lesson03_servo 下没有 .ino 文件"
  finish
fi

need "包含 ESP32Servo 库"        'ESP32Servo\.h'          "$body"
need "PWM 频率 50 Hz"            'setPeriodHertz[[:space:]]*\([[:space:]]*50' "$body"
need "脉宽下限 500us"            '\b500\b'                "$body"
need "脉宽上限 2500us"           '\b2500\b'               "$body"
need "舵机信号脚 GPIO13"          'ServoPin[^=]*=[[:space:]]*13|\b13\b' "$body"
need "角度 -> servo.write()"      'servo\.write|\.write[[:space:]]*\('       "$body"

# 角度范围限制
if grep -Eq '180' <<<"$body"; then
  ok "存在 0–180° 角度范围"
else
  bad "缺少 0–180° 角度范围定义"
fi

# 50 Hz 更新率（20ms 周期）——避免 loop 里全速写舵机
if grep -Eq '>=[[:space:]]*(20|10|5)\b' <<<"$body"; then
  ok "PWM 更新有周期控制"
else
  bad "缺少舵机更新周期控制（建议按 20ms 周期更新，而不是每圈都写）"
fi

finish
