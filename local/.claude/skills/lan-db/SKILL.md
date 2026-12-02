---
name: lan-db
description: LAN 서버의 MySQL·OpenSearch를 MCP(lan-mysql, lan-opensearch)로 읽기 전용 조회. 집 DB 조회, 테이블·인덱스 확인, 검색 요청 시 사용.
---

# LAN DB 조회

1. 요청 대상을 MySQL·OpenSearch 중 하나로 정함. 모호하면 사용자에게 물음.
2. `lan-mysql`·`lan-opensearch` MCP 도구가 없으면 작업하지 않고 MCP 미등록을 보고함.
3. 쿼리 전에 구조를 확인함.
   - MySQL: `mysql://tables` 리소스를 읽음.
   - OpenSearch: `ListIndexTool`, `IndexMappingTool` 을 호출함.
4. 확인한 테이블·컬럼·필드 이름만 쿼리에 씀.
5. 쓰기·삭제·스키마 변경 쿼리 작성 금지.
   - 사용자가 요청하면 읽기 전용 계정이라 불가함을 알리고 실행할 SQL·요청 본문만 제시함.
6. MySQL 조회
   - `SELECT` 에 `LIMIT` 을 붙임. 기본 100.
   - 건수 확인은 `COUNT(*)` 를 먼저 실행함.
7. OpenSearch 조회
   - 결과 건수는 `size` 로 제한함. 기본 10.
   - 한국어 본문 검색은 매핑에서 `analyzer: nori` 인 `text` 필드에 `match` 쿼리를 씀.
   - `knn_vector` 필드 검색은 질의 벡터가 필요함.
     - Claude는 임베딩을 만들지 않음.
     - 사용자가 벡터를 주지 않으면 키워드 검색으로 대신하고 그 사실을 알림.
   - `hybrid` 쿼리는 `search_pipeline` 파라미터가 필요함. pipeline 이름은 사용자에게 받음.
8. 응답에 실행한 쿼리와 결과 건수를 함께 적음.
9. 결과에 비밀번호·토큰·개인정보 컬럼이 있으면 `.claude/principles/output-security-principles.md` 를 따름.
