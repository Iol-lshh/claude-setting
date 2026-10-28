---
name: pr-description
description: 현재 브랜치 변경을 PR 안내 문서로 작성. PR 본문, PR 설명, PR 안내 작성 요청 시 사용.
---

# PR 안내 작성

1. 기준 브랜치를 확인함. 명시되지 않았으면 원격 기본 브랜치를 사용함.
2. `git log {기준}..HEAD`, `git diff {기준}...HEAD`로 커밋과 변경을 수집함.
3. 브랜치명·커밋 메시지에서 이슈 번호를 찾음.
4. `.claude/format/pr-description-format.md` 형식으로 작성함.
5. `.claude/references/document-output.md`에 따라 저장함. PR 생성·수정 금지.
