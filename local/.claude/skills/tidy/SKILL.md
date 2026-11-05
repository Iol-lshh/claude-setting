---
name: tidy
description: 장황한 문서를 정보 손실 없이 간결하게 정돈. 문서 정돈, 정리, 다듬기, 간결하게 요청 시 사용.
---

# 문서 정돈

1. 정돈 대상을 확인함. 파일 경로면 파일을 읽음. 붙여넣은 텍스트면 그대로 사용함.
2. 대상에서 사실 항목(결정, 수치, 경로, 조건, 미확인 사항)을 추출함.
3. `.claude/principles/single-source-principles.md`에 따라 사실 항목마다 원천 위치를 정함.
4. 대상 문서 종류에 맞는 `.claude/format/` 포맷이 있으면 그 형식을 따름. 없으면 원본 목차를 유지함.
5. `.claude/principles/writing-principles.md`, `.claude/principles/output-content-principles.md`를 따라 다시 작성함.
   - 사실 항목은 원천 위치에만 작성함.
   - 원천 위치가 아닌 곳의 같은 정보는 원천 링크로 바꿈.
6. 2에서 추출한 사실 항목이 결과에 모두 남았는지 대조함. 빠진 항목은 원천 위치에 복원함.
7. 부록에 다음을 한 줄씩 나열함. 링크 방향은 `.claude/principles/output-content-principles.md`를 따름.
   - 원본 경로. 붙여넣은 텍스트면 "붙여넣은 텍스트".
   - 산출물을 이해하는 데 읽지 않아도 되는 근거·배경·예시
   - 원천 링크로 바꾼 위치와 그 원천
8. 결과 문서는 `.local/tidy/{원본 파일명}.md`로 저장함. 붙여넣은 텍스트면 사용자에게 파일명을 받음.
9. 부록은 `.local/tidy/{원본 파일명}-appendix.md`로 저장함.
10. 응답 형식은 `.claude/references/document-output.md`를 따름. 원본 수정 금지.
