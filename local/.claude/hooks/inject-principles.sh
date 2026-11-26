#!/bin/sh
# 항상 적용 목록의 원칙 문서 본문을 표준 출력으로 내보냄.

base=$(cd "$(dirname "$0")/../.." && pwd)
list="$base/.claude/principles/always-apply.txt"

if [ ! -r "$list" ]; then
  echo "항상 적용 목록을 읽지 못함: $list"
  exit 0
fi

echo "항상 적용 원칙 본문."

while IFS= read -r path || [ -n "$path" ]; do
  [ -n "$path" ] || continue
  if [ -r "$base/$path" ]; then
    printf '\n<!-- %s -->\n' "$path"
    cat "$base/$path"
  else
    printf '\n읽지 못한 원칙 문서: %s\n' "$path"
  fi
done < "$list"
