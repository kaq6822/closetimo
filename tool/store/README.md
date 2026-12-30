# 스토어 이미지 제작

App Store·Google Play 등록용 이미지와 영상을 실제 앱 화면에서 다시 만든다.
산출물은 `build/store/out/`에 생기며 git에는 넣지 않는다.

```bash
# 1. 원본 촬영 — 앱 데이터를 지우므로 시뮬레이터·에뮬레이터에서만 실행한다(스크립트가 막는다)
tool/store/capture.sh ios <시뮬레이터 UDID>
tool/store/capture.sh android emulator-5554
# 2. 이미지 합성 (Chrome·ImageMagick 필요)
python3 tool/store/render.py            # 일부만: render.py header search
# 3. 영상 인코딩 (ffmpeg 필요, 2번 다음에 실행)
python3 tool/store/video.py
# 4. Play 소개 영상 (Node 22 이상·Chrome·ffmpeg 필요, 1번 다음에 실행, 약 1분)
node tool/store/promo/render.mjs            # 7.5초·9초 장면만 확인: render.mjs 7.5 9
node tool/store/promo/render.mjs audio      # 소리만 다시 입히기
```

| 산출물 | 크기 | 용도 |
|---|---|---|
| `ios/01`~`06` | 1320×2868 | App Store 6.9형 스크린샷 |
| `ios-6.3/01`~`06` | 1206×2622 | App Store 6.3형 스크린샷(현재 등록에 쓰는 크기) |
| `ios/preview-886x1920.mp4` | 886×1920, 15~30초 | App Store 앱 미리보기 |
| `ios/header-3840x1646.png` | 21:9 | 제품 페이지 헤더. 핵심은 (1097, 493)부터 1646×661 안 |
| `ios/search-3840x2560.png` | 3:2 | 검색 결과. 핵심은 (836, 765)부터 2168×1030 안 |
| `play/01`~`06` | 1080×1920 | Google Play 휴대전화 스크린샷 |
| `play/feature-1024x500.png` | 1024×500 | Google Play 그래픽 이미지 |
| `play/promo-1920x1080.mp4` | 1920×1080, 60fps, 31초 | Google Play 소개 영상(YouTube에 올려 URL로 등록) |

## 고칠 곳

- 문구·색·배치: `render.py`의 `FRAMES`, `CAPTIONS`
- 소개 영상 장면·문구: `promo/promo.html`, 음악·효과음: `promo/audio.mjs`(코드로 합성, 외부 음원 없음).
  장면 시각을 바꾸면 두 파일을 함께 고친다
- 샘플 옷과 착용 기록: `integration_test/support/store_seed.dart`
- 촬영 순서: `integration_test/store_capture.dart`

## 규칙

- `garments/`의 옷 사진은 AI로 만든 샘플이다. 이 사진이 보이는 이미지는 Play Console의 "AI 애셋 선언"에서
  라벨을 지정한다(1~4번 스크린샷, 그래픽 이미지).
- 순위·수상·가격·할인 문구, 다른 스토어 이름은 넣지 않는다.
- Play 스크린샷은 기기 프레임을 쓰지 않고 문구를 화면의 20% 안에 둔다.
- App Store 스크린샷·앱 미리보기는 새 앱 버전에서만 바꿀 수 있다. 헤더·검색 결과는 자산 보관함에서 심사받은 뒤
  배포 중인 버전에 바로 게시할 수 있다.
