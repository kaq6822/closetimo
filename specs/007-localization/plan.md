# Implementation Plan: 다국어 지원

**Spec**: [spec.md](spec.md)

## 기술 결정

- **Flutter 공식 `gen_l10n`(ARB)**: 새 의존성이 없다(`flutter_localizations`·`intl`은 기존). 설정은 `l10n.yaml`, 원문 틀은 `app_en.arb`, 생성물은 `lib/generated/l10n/`(커밋, 수정 금지).
- **화면 문구**는 `context.l10n.키`. delegate가 없는 위젯 트리에서는 한국어로 대체한다.
- **데이터 계층은 지역화 코드를 모른다.** 카탈로그의 `labelKo`는 한국어 기준 라벨이고, 언어별 동작은 `AttributeTexts`·`ReminderTexts` 인터페이스로 받는다. 구현은 `lib/l10n/`에 있다.
- **이름 추론 키워드**는 ARB의 `nameKeywords*`(`코드=단어,단어;…`)에 둔다. 단어 단위로 찾고, `*`로 시작하면 합성어 끝에서도, 한자·가나는 부분 일치로 찾는다. 더 긴 일치가 우선하고, 길이가 같으면 앱 언어 단어가 카탈로그의 영어 단어보다 우선한다. 로망스어·아랍어·히브리어는 앞에 나온 단어를 중심 명사로 본다.
- **플랫폼 파일**(iOS `InfoPlist.strings`, Android `locales_config.xml`)은 `tool/l10n/sync_platform.dart`가 ARB에서 만든다.
- **전문가 팁**은 JSON 자산에서 ARB(`laundryTip1~10`)로 옮겼다.

## Constitution Check

- I 큐레이션 우선: 단계 추가 없음. ✅
- II 디자인 시스템: 새 토큰 없음. 긴 번역은 줄바꿈·말줄임으로 처리. ✅
- III 로컬 우선: 네트워크·SDK 추가 없음. 번역은 앱에 포함. ✅
- IV Spec 주도: 본 문서. ✅

## 남은 위험

- 번역은 AI가 작성하고, 번역하지 않은 AI가 두 차례 검수해 확정했다. 사람 원어민은 보지 않았으므로 사용자 제보가 오면 우선 반영한다.
- 기기 내 AI(Foundation Models·Gemini Nano)는 카탈로그 코드로만 답하므로 언어와 무관하지만 지원 언어는 OS가 정한다.
