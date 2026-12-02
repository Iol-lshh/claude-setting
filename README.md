# Claude 설정

- Claude Code 설정을 다른 환경에 그대로 가져다 쓰기 위한 디렉터리.
- 프렉티스 설정은 `local/`에 두고, 쓸 만한 것만 `~/.claude/`로 복사해 실사용함.

## 구조

| 경로 | 역할            |
|---|---------------|
| [`local/`](local/) | 전역 설정   |
| [`project/`](project/) | 프로젝트 전용 설정 |

## local 구성

- [`local/CLAUDE.md`](local/CLAUDE.md): 세션 진입점. 적용할 원칙과 상황별 원칙을 등록함.

### 원칙

| 문서 | 적용 |
|---|---|
| [`writing-principles.md`](local/.claude/principles/writing-principles.md) | 항상 |
| [`output-content-principles.md`](local/.claude/principles/output-content-principles.md) | 항상 |
| [`single-source-principles.md`](local/.claude/principles/single-source-principles.md) | 항상 |
| [`single-responsibility-principles.md`](local/.claude/principles/single-responsibility-principles.md) | 항상 |
| [`intent-alignment-principles.md`](local/.claude/principles/intent-alignment-principles.md) | 항상 |
| [`task-execution-principles.md`](local/.claude/principles/task-execution-principles.md) | 항상 |
| [`language-principles.md`](local/.claude/principles/language-principles.md) | 항상 |
| [`output-security-principles.md`](local/.claude/principles/output-security-principles.md) | 항상 |
| [`principle-writing-principles.md`](local/.claude/principles/principle-writing-principles.md) | 원칙 문서 작성·수정 |
| [`feature-report-principles.md`](local/.claude/principles/feature-report-principles.md) | 피처 보고서 작성·수정 |
| [`measurement-principles.md`](local/.claude/principles/measurement-principles.md) | 검증·평가·측정값 프롬프트 |
| [`test-writing-principles.md`](local/.claude/principles/test-writing-principles.md) | 테스트 코드 작성·수정 |
| [`test-environment-principles.md`](local/.claude/principles/test-environment-principles.md) | 테스트 코드 작성·수정 |

### 훅

| 파일 | 용도 |
|---|---|
| [`always-apply.txt`](local/.claude/principles/always-apply.txt) | 항상 적용 원칙 목록 |
| [`inject-principles.sh`](local/.claude/hooks/inject-principles.sh) | 목록의 원칙 본문을 세션 시작 시 컨텍스트에 주입 |
| [`settings.hooks.json`](local/.claude/settings.hooks.json) | 훅 등록 조각 |

### 포맷

| 문서 | 용도 |
|---|---|
| [`feature-report-format.md`](local/.claude/format/feature-report-format.md) | 피처 보고서 틀 |
| [`usecase-format.md`](local/.claude/format/usecase-format.md) | 유스케이스 틀 |
| [`issue-format.md`](local/.claude/format/issue-format.md) | 문제 항목 틀 |
| [`code-reference-format.md`](local/.claude/format/code-reference-format.md) | 코드 참조 항목 틀 |
| [`intent-alignment-format.md`](local/.claude/format/intent-alignment-format.md) | 의도 정렬 보고 틀 |
| [`pr-description-format.md`](local/.claude/format/pr-description-format.md) | PR 안내 틀 |
| [`pr-review-format.md`](local/.claude/format/pr-review-format.md) | PR 리뷰 틀 |
| [`feature-plan-format.md`](local/.claude/format/feature-plan-format.md) | 피처 계획 틀 |
| [`principle-review-format.md`](local/.claude/format/principle-review-format.md) | 원칙 검토 틀 |

### 참조

| 문서 | 용도 |
|---|---|
| [`document-output.md`](local/.claude/references/document-output.md) | 스킬 문서 산출물 저장 위치 |
| [`security/README.md`](local/.claude/references/security/README.md) | 보안 이슈 점검 기준 인덱스 |

### 스킬

| 스킬 | 용도 | 포맷 |
|---|---|---|
| [`pr-description`](local/.claude/skills/pr-description/SKILL.md) | PR 안내 작성 | `pr-description-format.md` |
| [`pr-review`](local/.claude/skills/pr-review/SKILL.md) | PR 리뷰 작성 | `pr-review-format.md` |
| [`feature-report`](local/.claude/skills/feature-report/SKILL.md) | 피처 보고서 작성 | `feature-report-format.md` |
| [`feature-plan`](local/.claude/skills/feature-plan/SKILL.md) | 피처 계획 작성 | `feature-plan-format.md` |
| [`tidy`](local/.claude/skills/tidy/SKILL.md) | 장황한 문서 정돈 | 대상 문서 종류의 포맷 |
| [`principle-review`](local/.claude/skills/principle-review/SKILL.md) | 원칙 준수 검토 | `principle-review-format.md` |
| [`lan-db`](local/.claude/skills/lan-db/SKILL.md) | LAN 서버 MySQL·OpenSearch 읽기 전용 조회 | — |

### MCP

| 문서 | 서버 | 용도 |
|---|---|---|
| [`lan-db.md`](local/mcp/lan-db.md) | `lan-mysql`, `lan-opensearch` | LAN 서버 DB 읽기 전용 조회. `lan-db` 스킬이 사용 |

- MCP는 `~/.claude/` 로 복사하지 않고, 문서의 `claude mcp add` 명령으로 등록함.

## 가져다 쓰기

- 이 저장소에서 [`/apply-claude-local`](../.claude/skills/apply-claude-local/SKILL.md) 스킬을 실행함.
