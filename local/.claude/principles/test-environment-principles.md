# 테스트 환경 원칙

- 소스셋
  - 유닛 테스트는 `src/test/`에 둘 것.
  - 통합 테스트는 `src/integrationTest/`에 둘 것.
  - 통합 테스트의 Redis·Kafka·DB는 Embedded로 띄울 것.
  - 여러 모듈이 쓰는 테스트 유틸은 `testFixtures` 소스셋에 둘 것.
- 데이터·실행
  - 테스트 데이터는 Instancio로 생성할 것.
  - `Thread` 생성과 `Thread.sleep` 호출 금지.
- 커버리지
  - 모든 분기의 동작을 검증하는 테스트를 작성할 것.
  - JaCoCo 분기 커버리지는 누락 분기를 찾는 데만 사용할 것.
