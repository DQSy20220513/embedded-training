#!/usr/bin/env bash
# 评分脚本公共函数。所有 grader 脚本都在仓库根目录执行。
set -uo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT"

FAILED=0

# 去掉注释（// 与 /* */），避免注释里的示例代码被误判
strip_comments() {
  perl -0777 -pe 's{/\*.*?\*/}{}gs; s{//[^\n]*}{}g'
}

# 取某个作业目录下主 .ino 的原始内容（含注释）
sketch_raw() {
  local dir="$1"
  local f="$dir/$dir.ino"
  if [[ ! -f "$f" ]]; then
    # 学员把 .ino 换了名字也接受：取目录里第一个 .ino
    f=$(find "$dir" -maxdepth 1 -name '*.ino' | head -n 1)
  fi
  [[ -n "${f:-}" && -f "$f" ]] && cat "$f"
}

# 取代码本体（已去注释），所有 need/forbid 检查都用它
sketch_body() {
  sketch_raw "$1" | strip_comments
}

ok()   { echo "  [OK]   $*"; }
bad()  { echo "  [FAIL] $*"; FAILED=$((FAILED + 1)); }
info() { echo "  [info] $*"; }

# 源码里必须出现的模式（扩展正则）
need() {
  local what="$1" pattern="$2" body="$3"
  if grep -Eq -- "$pattern" <<<"$body"; then ok "$what"; else bad "$what（没找到：$pattern）"; fi
}

# 源码里必须不出现的模式
forbid() {
  local what="$1" pattern="$2" body="$3"
  if grep -Eq -- "$pattern" <<<"$body"; then bad "$what（出现违规：$pattern）"; else ok "$what"; fi
}

finish() {
  echo
  if [[ "$FAILED" -eq 0 ]]; then
    echo "PASS"
    exit 0
  fi
  echo "共 $FAILED 项未通过，请根据上面 [FAIL] 提示修改后重新 push。"
  echo "FAIL"
  exit 1
}
