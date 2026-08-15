# Claude Code 5개 부서 채우기 — 맥미니 / 맥북에어 설치 레퍼런스

출처 가이드: [게으른 빌더 — 무료 클로드 스킬로 다섯 부서 채우기](https://lazyowen.com/guides/84skills)

Claude Code에 부서별 스킬 플러그인을 설치해 재무 · 법무 · 마케팅 · SNS · 디자인 업무를 자동화하는 설정 문서입니다.
**맥미니와 맥북에어 양쪽에서 동일한 절차를 반복**하면 됩니다.

---

## 0. 사전 요구사항 (두 기기 모두)

```bash
# Node.js (없을 때만)
brew install node

# Claude Code (없을 때만)
npm install -g @anthropic-ai/claude-code

# 확인
claude --version
```

---

## 1. 자동 설치 (권장)

이 저장소의 스크립트를 각 기기에서 한 번씩 실행합니다.

```bash
git clone https://github.com/curara81/awesome-LLM-resources.git
cd awesome-LLM-resources
bash scripts/install-claude-departments.sh
```

디자인 부서를 빼려면:

```bash
INSTALL_DESIGN=0 bash scripts/install-claude-departments.sh
```

---

## 2. 수동 설치

스크립트를 쓰지 않을 경우, 아래 명령을 순서대로 실행합니다.

### 2-1. 일반 터미널에서

```bash
claude plugin marketplace add anthropics/knowledge-work-plugins
claude plugin marketplace add coreyhaines31/marketingskills
claude plugin marketplace add charlie947/social-media-skills

claude plugin install finance@knowledge-work-plugins
claude plugin install legal@knowledge-work-plugins
claude plugin install marketing-skills@marketingskills
claude plugin install social-media-skills@social-media-skills
```

### 2-2. 디자인 부서 (선택, 일반 터미널)

```bash
npx --yes skills@latest add https://github.com/nextlevelbuilder/ui-ux-pro-max-skill \
    --agent claude-code --yes

npx --yes skills@latest add https://github.com/Leonxlnx/taste-skill \
    --skill "design-taste-frontend" --agent claude-code --yes
```

### 2-3. Claude Code 세션 안에서 하는 방법

`claude`를 실행한 뒤 프롬프트에 슬래시 명령으로 입력해도 됩니다.

```
/plugin marketplace add anthropics/knowledge-work-plugins
/plugin install finance@knowledge-work-plugins
/plugin install legal@knowledge-work-plugins

/plugin marketplace add coreyhaines31/marketingskills
/plugin install marketing-skills@marketingskills

/plugin marketplace add charlie947/social-media-skills
/plugin install social-media-skills@social-media-skills
```

> 설치 후에는 Claude Code를 **완전히 종료했다가 재시작**해야 목록에 반영됩니다.

---

## 3. 부서 구성

| 부서 | 스킬 수 | 저장소 | 대표 스킬 |
|---|---|---|---|
| 재무 | 8 | `anthropics/knowledge-work-plugins` | `financial-statements`, `variance-analysis` |
| 법무 | 9 | `anthropics/knowledge-work-plugins` | `review-contract`, NDA 분류, 컴플라이언스 |
| 마케팅 | 49 | `coreyhaines31/marketingskills` | `ad-creative`, `copywriting`, `cro` |
| SNS | 17~20 | `charlie947/social-media-skills` | `voice-builder`, `post-writer`, `reels-scripting` |
| 디자인 | 선택 | `ui-ux-pro-max-skill`, `taste-skill` | `design-taste-frontend` |

`knowledge-work-plugins`에는 이 외에도 `sales`, `product-management`, `customer-support`,
`data`, `productivity`, `enterprise-search` 등이 함께 들어 있어 필요 시 추가 설치할 수 있습니다.

---

## 4. 설치 확인

```bash
claude
```

세션 안에서:

```
/help
/finance:variance-analysis
```

슬래시 명령 목록에 부서 이름(`finance:`, `legal:` 등)이 보이면 정상입니다.

---

## 5. 개인화 — 이 단계를 건너뛰면 효과가 없습니다

가이드가 가장 강조하는 부분입니다. 설치만으로는 일반론적인 결과만 나오고,
**우리 회사 용어·규칙·말투를 스킬 파일에 넣어야** 실무에 쓸 수 있습니다.

### 5-1. SNS는 말투부터

```
/social-media-skills:voice-builder
```

먼저 실행해서 말투 파일을 생성합니다.

### 5-2. 원본이 아니라 복사본을 고칠 것

```bash
mkdir -p ~/.claude/skills

# 예: 계약서 검토 스킬을 개인 폴더로 복사
cp -R ~/.claude/plugins/.../legal/skills/review-contract ~/.claude/skills/review-contract
```

- ❌ 플러그인 원본 폴더 수정 → 업데이트 시 **초기화됨**
- ✅ `~/.claude/skills/` 아래 복사본 수정 → 유지됨

### 5-3. 커스터마이징 체크리스트

각 스킬의 `SKILL.md`에 아래를 넣습니다.

- 회사/제품 이름, 사업 영역, 주요 고객군
- 재무: 계정과목 명칭, 회계 기준, 결산 주기
- 법무: 표준 계약 조항, 절대 양보 못 하는 조건, 리스크 등급 기준
- 마케팅: 타깃 페르소나, 금지 표현, 브랜드 톤
- SNS: 플랫폼별 말투, 해시태그 규칙, 자주 쓰는 표현

---

## 6. 두 기기 간 설정 동기화

맥미니와 맥북에어에서 개인화한 스킬을 따로 관리하면 금방 어긋납니다. 두 가지 방법:

**A. 개인 스킬 폴더를 Git으로 관리 (권장)**

```bash
cd ~/.claude/skills
git init
git remote add origin <개인 프라이빗 저장소>
git add . && git commit -m "회사 커스텀 스킬"
git push -u origin main
```

다른 기기에서:

```bash
git clone <개인 프라이빗 저장소> ~/.claude/skills
```

**B. iCloud/Dropbox 심볼릭 링크**

```bash
ln -s ~/Library/Mobile\ Documents/com~apple~CloudDocs/claude-skills ~/.claude/skills
```

> 회사 내부 규칙·계약 조항이 들어가므로 **반드시 프라이빗 저장소**를 쓰세요.

---

## 7. 참고할 만한 고스타 저장소

부서 스킬 외에 추가로 볼 만한 저장소입니다.

| 저장소 | 내용 |
|---|---|
| [anthropics/skills](https://github.com/anthropics/skills) | Anthropic 공식 Agent Skills 저장소 |
| [anthropics/claude-code](https://github.com/anthropics/claude-code) | Claude Code 본체 |
| [anthropics/claude-cookbooks](https://github.com/anthropics/claude-cookbooks) | Claude 활용 레시피/노트북 모음 |
| [anthropics/knowledge-work-plugins](https://github.com/anthropics/knowledge-work-plugins) | 11개 직무 플러그인 (본 문서에서 사용) |
| [hesreallyhim/awesome-claude-code](https://github.com/hesreallyhim/awesome-claude-code) | Claude Code 리소스 큐레이션 |
| [karanb192/awesome-claude-skills](https://github.com/karanb192/awesome-claude-skills) | 검증된 스킬 50종 이상 큐레이션 |
| [alirezarezvani/claude-skills](https://github.com/alirezarezvani/claude-skills) | 330+ 스킬 / 30+ 에이전트, 다중 에이전트 지원 |
| [ComposioHQ/awesome-claude-skills](https://github.com/ComposioHQ/awesome-claude-skills) | 워크플로 자동화 중심 스킬 모음 |

---

## 8. 문제 해결

| 증상 | 조치 |
|---|---|
| 슬래시 명령이 안 보임 | Claude Code 완전 종료 후 재시작 |
| `plugin marketplace add` 실패 | 이미 등록된 경우일 수 있음. `claude plugin marketplace list`로 확인 |
| 커스터마이징이 사라짐 | 원본 플러그인 폴더를 수정했을 가능성. `~/.claude/skills/` 복사본으로 옮길 것 |
| `npx skills` 실패 | Node 버전 확인(`node --version`), 18 이상 권장 |
