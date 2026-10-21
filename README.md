# Claude 설정

- Claude Code 설정을 다른 환경에 그대로 가져다 쓰기 위한 디렉터리.
- 설정 본체는 `local/`에 둠.

## 구조

| 경로 | 역할 |
|---|---|
| [`local/`](local/) | 현재 사용 중인 설정 본체 |
| [`project/`](project/) | 프로젝트 전용 설정 자리. 현재 비어 있음 |

## local 구성

- [`local/CLAUDE.md`](local/CLAUDE.md): 세션 진입점. 적용할 원칙과 상황별 원칙을 등록함.

### 원칙

| 문서 | 적용 |
|---|---|
| [`writing-principles.md`](local/.claude/principles/writing-principles.md) | 항상 |
| [`single-source-principles.md`](local/.claude/principles/single-source-principles.md) | 항상 |
| [`single-responsibility-principles.md`](local/.claude/principles/single-responsibility-principles.md) | 항상 |
| [`intent-alignment-principles.md`](local/.claude/principles/intent-alignment-principles.md) | 항상 |
| [`task-execution-principles.md`](local/.claude/principles/task-execution-principles.md) | 항상 |
| [`principle-writing-principles.md`](local/.claude/principles/principle-writing-principles.md) | 원칙 문서 작성·수정 |
| [`feature-report-principles.md`](local/.claude/principles/feature-report-principles.md) | 피처 보고서 작성·수정 |
| [`measurement-principles.md`](local/.claude/principles/measurement-principles.md) | 검증·평가·측정값 프롬프트 |

### 포맷

| 문서 | 용도 |
|---|---|
| [`feature-report-format.md`](local/.claude/format/feature-report-format.md) | 피처 보고서 틀 |
| [`usecase-format.md`](local/.claude/format/usecase-format.md) | 유스케이스 틀 |
| [`intent-alignment-format.md`](local/.claude/format/intent-alignment-format.md) | 의도 정렬 보고 틀 |

## 가져다 쓰기

- `local/CLAUDE.md`를 대상 환경의 `~/CLAUDE.md`로 복사함.
- `local/.claude/`를 대상 환경의 `~/.claude/`로 복사함.
- `CLAUDE.md`의 `@.claude/principles/...` 경로는 복사 위치 기준으로 해석됨.
