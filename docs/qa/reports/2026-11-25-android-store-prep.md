# 2026-11-25 Android 스토어 등록 준비 검증

- 기준 커밋 `799b0b3`, Flutter 3.47.4, Android 에뮬레이터 `Medium_Phone_API_36.1`(1080×2400). 연결된 실기기는 없었다.
- Android debug APK 빌드 및 `full_flow_verification_test.dart` 통과. 실제 Isar로 홈, 의류 등록, 옷장 검색, 착용 기록, 세탁 바구니 및 완료, 설정, 수정·삭제를 확인했다.
- Android 스크린샷 25장을 `build/launch/play-screenshots/`에 생성했다. 홈·옷장·등록·상세·세탁 화면 5장을 Google Play 기본 스토어 등록정보에 저장했다.
- 전체 출시 전 탐색 QA나 성능 측정은 이 회차에서 수행하지 않았다. 직전 리포트의 O-1·O-4·O-5는 이번 자동화 범위 밖이었다.
- 이후 기존 업로드 키로 `1.0.0 (2)` 배포용 AAB를 빌드했다. Play 업로드 인증서와 AAB의 SHA-256 지문이 일치했고, 병합 매니페스트에서 최소 API 24, 대상 API 36, 광고 ID 권한 없음과 ML Kit 전송 의존성에서 추가된 인터넷 권한을 확인했다.
- 2026-11-26에 Google 그룹스를 비공개 테스트 Alpha 트랙에 연결하고 빌드와 스토어 등록정보를 검토에 제출했다.
