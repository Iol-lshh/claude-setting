# 테스트 환경 원칙

- 소스셋
  - 유닛 테스트는 `src/test/`, 통합 테스트는 `src/integrationTest/`에 둘 것.
  - 통합 테스트의 Redis·Kafka·DB는 Embedded로 띄울 것.
  - 여러 모듈이 쓰는 테스트 유틸은 `testFixtures` 소스셋에 둘 것.
- 데이터·실행
  - 테스트 데이터는 Instancio로 생성할 것.
  - `Thread` 생성과 `Thread.sleep` 호출 금지.
- 커버리지
  - JaCoCo 분기 커버리지의 missed가 0이 되도록 테스트를 작성할 것.
