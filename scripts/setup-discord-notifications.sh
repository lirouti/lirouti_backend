#!/usr/bin/env bash
# Discord webhook 하나를 이 저장소의 두 곳에 연결한다.
#   1) 저장소 webhook        PR·이슈·리뷰·댓글 → Discord (주소 끝에 /github)
#   2) Actions 시크릿         DISCORD_WEBHOOK → CI·배포 결과 알림
#
# webhook 주소는 토큰과 같다. 화면·셸 기록·명령 인자에 남기지 않도록 입력을 숨겨서 받는다.
# 저장소 관리자 권한이 있는 gh 로그인이 필요하다. 다시 돌리면 기존 Discord webhook을 새 주소로 바꾼다.
#
# 사용: scripts/setup-discord-notifications.sh [owner/repo]   (기본: lirouti/lirouti_backend)
# 자세한 내용: docs/operations/dev-notifications.md
set -euo pipefail

REPO="${1:-lirouti/lirouti_backend}"
EVENTS='["pull_request","pull_request_review","pull_request_review_comment","issues","issue_comment"]'

for cmd in gh jq; do
  command -v "$cmd" > /dev/null || { echo "$cmd 명령이 필요합니다."; exit 1; }
done

read -rsp "Discord webhook 주소를 붙여 넣으세요 (화면에 보이지 않음): " URL
echo
URL="${URL%/}"
URL="${URL%/github}"
case "$URL" in
  https://discord.com/api/webhooks/*|https://discordapp.com/api/webhooks/*) ;;
  *) echo "Discord webhook 주소가 아닙니다. 채널 설정 → 연동 → 웹후크에서 복사한 주소를 넣어 주세요."; exit 1 ;;
esac

config="$(jq -n --arg url "$URL/github" '{url: $url, content_type: "json", insecure_ssl: "0"}')"

# 이미 Discord로 가는 webhook이 있으면 새로 만들지 않고 바꾼다. 출력에는 id만 남긴다.
existing="$(gh api "repos/$REPO/hooks" \
  --jq '[.[] | select((.config.url // "") | test("^https://(discord|discordapp)\\.com/api/webhooks/")) | .id] | first // empty')"

if [ -n "$existing" ]; then
  jq -n --argjson config "$config" --argjson events "$EVENTS" \
      '{active: true, events: $events, config: $config}' \
    | gh api -X PATCH "repos/$REPO/hooks/$existing" --input - --jq '"저장소 webhook을 바꿨습니다 (id \(.id))"'
else
  jq -n --argjson config "$config" --argjson events "$EVENTS" \
      '{name: "web", active: true, events: $events, config: $config}' \
    | gh api -X POST "repos/$REPO/hooks" --input - --jq '"저장소 webhook을 만들었습니다 (id \(.id))"'
fi

printf '%s' "$URL" | gh secret set DISCORD_WEBHOOK -R "$REPO"
unset URL config

echo "Actions 시크릿 DISCORD_WEBHOOK을 넣었습니다."
echo "확인: 이슈에 댓글을 하나 달아 보거나, Actions의 「Discord 알림 테스트」를 실행하세요."
