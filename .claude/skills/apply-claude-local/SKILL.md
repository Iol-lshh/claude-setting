---
name: apply-claude-local
description: claude/local의 Claude 설정을 ~/CLAUDE.md와 ~/.claude에 반영. 사용자가 직접 호출할 때만 사용.
disable-model-invocation: true
---

# Claude 로컬 설정 반영

1. `.claude/skills/apply-claude-local/scripts/apply.sh`를 인자 없이 실행해 미리보기를 받음.
2. 미리보기가 "반영할 변경 없음"이면 그대로 알리고 종료함.
3. 미리보기의 추가 파일, 변경 파일, 추가 훅을 사용자에게 보여줌.
4. 변경 파일마다 `claude/local/`의 원본과 실사용본의 차이를 보여줌.
5. 사용자 승인을 받음. 승인 없이 반영 금지.
6. `.claude/skills/apply-claude-local/scripts/apply.sh --apply`를 실행함.
7. 미리보기를 다시 실행해 "반영할 변경 없음"인지 확인함.
8. 반영한 파일, 추가한 훅, 백업 경로를 보고함.
