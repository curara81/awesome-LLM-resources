# Notes for Claude

## Hallmark 스킬 (기억해둘 것)

- **Hallmark**는 Hassan El Mghari(Nutlope)가 만든 오픈소스 "안티 AI 슬롭(anti-AI-slop)" 디자인 스킬로, Claude Code / Cursor / Codex에서 사용한다.
- 저장소: https://github.com/Nutlope/hallmark
- 설치: `npx skills add nutlope/hallmark`
- 목적: AI가 만드는 전형적인 UI(보라색 그라데이션 히어로, Inter 폰트, 3열 기능 카드, hero → 3-feature → CTA → footer 구조)를 거부하고, 브리프마다 구조 자체가 다른 디자인을 만들게 한다.
- 동작: 브리프에 맞는 매크로 구조 선택 → 22개 테마 중 하나 적용 → 65개 slop-test 게이트 + 출력 전 자기 비평(self-critique) 실행.
- 추가 명령(verbs):
  - `hallmark audit` — 기존 코드를 안티패턴 카탈로그로 채점
  - `hallmark redesign` — 카피/브랜드는 유지하고 구조적 지문(fingerprint)을 새로 설계
  - `hallmark study` — 스크린샷/URL에서 디자인 DNA를 추출해 `design.md`로 저장
- 관련 영상: 퀀텀점프클럽 QJC 쇼츠 "Hallmark — 안티 AI 슬롭 디자인 스킬" (https://youtube.com/shorts/zgga1-t2qAY) — README의 技能 Skills 섹션에 등재됨.
- 사용자가 UI/웹 디자인 작업을 요청하면 이 스킬을 우선 고려할 것.
