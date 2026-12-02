# LAN DB MCP — MySQL · OpenSearch

Mac의 Claude Code에서 LAN 서버의 MySQL·OpenSearch를 읽기 전용으로 조회하는 MCP 서버 등록.
DB 쪽 접속 정보·Claude 읽기 계정은 원천 문서를 따름.

- MySQL: [remote/linux/mysql/README.md](../../../remote/linux/mysql/README.md#claude-읽기-계정)
- OpenSearch: [remote/linux/opensearch/README.md](../../../remote/linux/opensearch/README.md#claude-읽기-계정)
- 사용법 스킬: [lan-db](../.claude/skills/lan-db/SKILL.md)

## 서버

| 이름 | 패키지 | 실행 | 읽기 전용 장치 |
|------|--------|------|---------------|
| `lan-mysql` | `@benborla29/mcp-server-mysql` | `npx` (Node 20+) | 쓰기 플래그 기본 꺼짐 + DB 계정 `SELECT` 권한 |
| `lan-opensearch` | `opensearch-mcp-server-py` | `uvx` | `OPENSEARCH_SETTINGS_ALLOW_WRITE=false` + 범용 API 도구 끔 + `claude_read` 역할 |

## 준비

```bash
brew install node uv
```

비밀번호는 셸 환경변수로만 넘김.

| 환경변수 | 값 |
|----------|----|
| `LAN_MYSQL_PASSWORD` | MySQL `CLAUDE_PASSWORD` |
| `LAN_OPENSEARCH_PASSWORD` | OpenSearch `claude` 계정 비밀번호 |

```bash
read -rs LAN_MYSQL_PASSWORD; export LAN_MYSQL_PASSWORD
read -rs LAN_OPENSEARCH_PASSWORD; export LAN_OPENSEARCH_PASSWORD
```

## 등록

user scope로 등록함. 모든 프로젝트에서 쓸 수 있음.

```bash
claude mcp add lan-mysql -s user \
  -e MYSQL_HOST=<서버-IP> \
  -e MYSQL_PORT=3306 \
  -e MYSQL_USER=claude \
  -e MYSQL_PASS="$LAN_MYSQL_PASSWORD" \
  -e MYSQL_DB=<APP_DATABASE> \
  -- npx -y @benborla29/mcp-server-mysql
```

```bash
claude mcp add lan-opensearch -s user \
  -e OPENSEARCH_URL=http://<서버-IP>:9200 \
  -e OPENSEARCH_USERNAME=claude \
  -e OPENSEARCH_PASSWORD="$LAN_OPENSEARCH_PASSWORD" \
  -e OPENSEARCH_SETTINGS_ALLOW_WRITE=false \
  -e OPENSEARCH_DISABLED_TOOLS=GenericOpenSearchApiTool \
  -- uvx opensearch-mcp-server-py
```

```bash
unset LAN_MYSQL_PASSWORD LAN_OPENSEARCH_PASSWORD
claude mcp list        # lan-mysql, lan-opensearch: ✓ Connected
```

- 등록한 비밀번호는 `~/.claude.json` 에 평문으로 남음.
  - 이 파일은 커밋·공유 금지.
- 쓰기 플래그(`ALLOW_*_OPERATION`, `OPENSEARCH_SETTINGS_ALLOW_WRITE=true`)는 켜지 말 것.

## 도구

| 서버 | 도구 |
|------|------|
| `lan-mysql` | `mysql_query`, 리소스 `mysql://tables` |
| `lan-opensearch` | `ListIndexTool`, `IndexMappingTool`, `SearchIndexTool`, `CountTool`, `MsearchTool`, `ExplainTool`, `ClusterHealthTool`, `GetShardsTool` |

## 해제

```bash
claude mcp remove lan-mysql -s user
claude mcp remove lan-opensearch -s user
```

## 문제 해결

- **`lan-mysql` 연결 실패 / `Access denied for user 'claude'@'<Mac-IP>'`**
  - Mac IP가 MySQL `CLAUDE_USER_HOST` 와 다름.
- **`lan-opensearch` 연결 실패 / `401`**
  - `claude` 계정·역할 매핑 미생성.
- **`403 ... no permissions for [indices:...]`**
  - `claude_read` 역할에 없는 동작. 쓰기 요청이면 정상 차단.
- **`npx`·`uvx` 를 못 찾음**
  - [준비](#준비) 미적용, 또는 Claude 실행 셸의 PATH에 Homebrew 경로가 없음.
