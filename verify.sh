#!/usr/bin/env bash
cd "$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)" || exit 1
fail=0
for f in grader/*.sh; do
  if bash -n "$f" 2>/tmp/err.txt; then
    echo "syntax ok: $f"
  else
    echo "SYNTAX FAIL: $f"; cat /tmp/err.txt; fail=1
  fi
done
echo "---- running all graders ----"
for f in grader/0*.sh; do
  echo "===== $f"
  bash "$f"
  echo "exit=$?"
done
exit $fail
