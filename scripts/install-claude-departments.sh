#!/usr/bin/env bash
#
# Claude Code "5개 부서" 스킬 설치 스크립트 (macOS)
#
# 맥미니 / 맥북에어 양쪽에서 동일하게 실행하면 됩니다.
#
#   bash scripts/install-claude-departments.sh
#
# 이 스크립트가 하는 일:
#   1. 사전 요구사항(node/npm, claude) 확인
#   2. finance / legal / marketing / social-media 플러그인 마켓플레이스 등록 및 설치
#   3. (선택) 디자인 스킬 2종 설치
#   4. 개인화용 스킬 폴더(~/.claude/skills) 생성
#
# 주의: 플러그인 원본 폴더는 직접 수정하지 마세요. 업데이트 시 초기화됩니다.
#       커스터마이징은 ~/.claude/skills/ 아래 복사본에서 하세요.

set -euo pipefail

INSTALL_DESIGN="${INSTALL_DESIGN:-1}"   # 디자인 부서 제외하려면 INSTALL_DESIGN=0
CLAUDE_HOME="${CLAUDE_CONFIG_DIR:-$HOME/.claude}"

info()  { printf '\033[1;34m==>\033[0m %s\n' "$*"; }
warn()  { printf '\033[1;33m[!]\033[0m %s\n' "$*"; }
fail()  { printf '\033[1;31m[x]\033[0m %s\n' "$*" >&2; exit 1; }

# ---------------------------------------------------------------- 사전 확인
info "사전 요구사항 확인"

command -v claude >/dev/null 2>&1 || fail \
  "claude 명령을 찾을 수 없습니다. 먼저 Claude Code를 설치하세요: npm i -g @anthropic-ai/claude-code"

command -v npx >/dev/null 2>&1 || fail \
  "npx(node)를 찾을 수 없습니다. Node.js를 먼저 설치하세요: brew install node"

info "claude $(claude --version 2>/dev/null || echo '(버전 확인 실패)')"
info "node   $(node --version)"

# ---------------------------------------------------------- 마켓플레이스 등록
# 이미 등록되어 있으면 실패할 수 있으므로 실패해도 계속 진행합니다.
add_marketplace() {
  local repo="$1"
  info "마켓플레이스 등록: $repo"
  claude plugin marketplace add "$repo" || warn "이미 등록되어 있거나 등록에 실패했습니다: $repo (계속 진행)"
}

install_plugin() {
  local plugin="$1"
  info "플러그인 설치: $plugin"
  claude plugin install "$plugin" || warn "설치 실패 또는 이미 설치됨: $plugin (계속 진행)"
}

add_marketplace "anthropics/knowledge-work-plugins"
add_marketplace "coreyhaines31/marketingskills"
add_marketplace "charlie947/social-media-skills"

# ------------------------------------------------------------- 부서별 설치
info "재무 부서 설치"
install_plugin "finance@knowledge-work-plugins"

info "법무 부서 설치"
install_plugin "legal@knowledge-work-plugins"

info "마케팅 부서 설치"
install_plugin "marketing-skills@marketingskills"

info "SNS 부서 설치"
install_plugin "social-media-skills@social-media-skills"

# ------------------------------------------------------- 디자인 부서 (선택)
if [ "$INSTALL_DESIGN" = "1" ]; then
  info "디자인 부서 설치 (선택 항목)"
  npx --yes skills@latest add https://github.com/nextlevelbuilder/ui-ux-pro-max-skill \
      --agent claude-code --yes || warn "ui-ux-pro-max-skill 설치 실패 (계속 진행)"
  npx --yes skills@latest add https://github.com/Leonxlnx/taste-skill \
      --skill "design-taste-frontend" --agent claude-code --yes || warn "taste-skill 설치 실패 (계속 진행)"
else
  info "디자인 부서 설치를 건너뜁니다 (INSTALL_DESIGN=0)"
fi

# ------------------------------------------------------- 개인화 폴더 준비
info "개인화용 스킬 폴더 준비: $CLAUDE_HOME/skills"
mkdir -p "$CLAUDE_HOME/skills"

cat <<EOF

────────────────────────────────────────────────────────────
 설치가 끝났습니다.

 다음 단계:
   1. Claude Code를 완전히 종료했다가 다시 실행하세요.
        claude
   2. 설치 확인
        /help
        /finance:variance-analysis
   3. SNS 부서는 말투 파일을 먼저 만드세요.
        /social-media-skills:voice-builder
   4. 커스터마이징은 반드시 복사본에서 하세요.
        cp -R <플러그인 스킬 폴더> $CLAUDE_HOME/skills/<이름>
      원본 플러그인 폴더를 고치면 업데이트 때 초기화됩니다.
────────────────────────────────────────────────────────────

EOF
