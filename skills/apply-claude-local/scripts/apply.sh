#!/bin/sh
# claude/local 설정을 ~/CLAUDE.md와 ~/.claude에 반영함.
# 인자 없음: 미리보기. --apply: 반영.

set -eu

case "${1:-}" in
  "") mode=preview ;;
  --apply) mode=apply ;;
  *) echo "사용법: apply.sh [--apply]" >&2; exit 2 ;;
esac

repo=$(cd "$(dirname "$0")/../../../.." && pwd)
src="$repo/claude/local"
dst="$HOME"
fragment="$src/.claude/settings.hooks.json"
settings="$dst/.claude/settings.json"

command -v jq >/dev/null || { echo "jq 필요" >&2; exit 1; }
[ -d "$src/.claude" ] || { echo "원본 없음: $src" >&2; exit 1; }

# 추가·변경 파일을 "{구분}\t{상대 경로}"로 출력함.
file_changes() {
  (cd "$src" && find CLAUDE.md .claude -type f \
      ! -name .DS_Store ! -path .claude/settings.hooks.json | sort) |
  while IFS= read -r rel; do
    if [ ! -e "$dst/$rel" ]; then
      printf '추가\t%s\n' "$rel"
    elif ! cmp -s "$src/$rel" "$dst/$rel"; then
      printf '변경\t%s\n' "$rel"
    fi
  done
}

live_settings() {
  if [ -f "$settings" ]; then cat "$settings"; else echo '{}'; fi
}

# 실사용 설정에 없는 훅을 "{이벤트}\t{명령}"으로 출력함.
hook_changes() {
  [ -f "$fragment" ] || return 0
  live_settings | jq -r --slurpfile frag "$fragment" '
    . as $live
    | ($frag[0].hooks // {}) | to_entries[]
    | .key as $event
    | [$live.hooks[$event][]?.hooks[]?.command] as $have
    | .value[].hooks[].command
    | select(. as $c | $have | any(. == $c) | not)
    | "\($event)\t\(.)"'
}

# 실사용 설정에 없는 훅만 추가한 설정을 출력함.
merged_settings() {
  live_settings | jq --slurpfile frag "$fragment" '
    reduce (($frag[0].hooks // {}) | to_entries[]) as $e (.;
      [.hooks[$e.key][]?.hooks[]?.command] as $have
      | ($e.value
         | map(.hooks |= map(select(.command as $c | $have | any(. == $c) | not)))
         | map(select(.hooks | length > 0))) as $new
      | if ($new | length) > 0
        then .hooks[$e.key] = ((.hooks[$e.key] // []) + $new)
        else . end)'
}

files=$(file_changes)
hooks=$(hook_changes)

if [ -z "$files" ] && [ -z "$hooks" ]; then
  echo "반영할 변경 없음"
  exit 0
fi

[ -z "$files" ] || printf '%s\n' "$files"
[ -z "$hooks" ] || printf '%s\n' "$hooks" | sed 's/^/훅 추가	/'

[ "$mode" = apply ] || exit 0

if [ -n "$files" ]; then
  printf '%s\n' "$files" | while IFS='	' read -r _ rel; do
    mkdir -p "$(dirname "$dst/$rel")"
    cp -p "$src/$rel" "$dst/$rel"
  done
fi

if [ -n "$hooks" ]; then
  mkdir -p "$dst/.claude"
  merged_settings > "$settings.tmp"
  if [ -f "$settings" ]; then
    cp -p "$settings" "$settings.bak"
    echo "백업	$settings.bak"
  fi
  mv "$settings.tmp" "$settings"
fi

echo "반영 완료"
