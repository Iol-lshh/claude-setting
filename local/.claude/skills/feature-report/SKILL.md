---
name: feature-report
description: 기존 피처의 현재 코드를 분석해 피처 보고서로 작성. 피처 보고서, 피처 분석, 현황 분석 요청 시 사용.
---

# 피처 보고서 작성

1. 분석 대상 피처와 진입점을 확인함.
2. 진입점부터 호출 흐름, 비즈니스 규칙, 스키마를 추적함. 추적한 모듈과 보지 않은 모듈을 구분해 기록함.
3. 추적 중 발견한 버그, 성능 문제, 보안 문제를 기록함.
   - 보안 문제는 `.claude/references/security/README.md`를 따름.
4. `.claude/principles/feature-report-principles.md`를 따라 작성함.
5. `.claude/references/document-output.md`에 따라 저장함.
