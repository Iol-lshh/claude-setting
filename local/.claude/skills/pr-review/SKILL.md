---
name: pr-review
description: PR 또는 브랜치 변경을 리뷰 문서로 작성. PR 리뷰, 코드 리뷰 문서 작성 요청 시 사용.
---

# PR 리뷰 작성

1. 리뷰 대상을 확인함. PR 번호면 `gh pr diff`, 브랜치면 `git diff {기준}...HEAD`로 변경을 수집함.
2. 변경된 파일의 주변 코드를 읽고 지적 사항과 질문을 도출함.
3. 보안 지적 사항은 `.claude/references/security/README.md`를 따라 도출함.
4. 각 지적 사항에 파일 경로와 라인을 붙임. 위치를 특정할 수 없는 항목은 제외함.
5. `.claude/format/pr-review-format.md` 형식으로 작성함.
6. `.claude/references/document-output.md`에 따라 저장함. 리뷰·코멘트 게시 금지.
