# 개발 알림 (Discord)

> 상태: 초안 · 최종 수정: 2026-12-29

GitHub 활동과 CI·배포 결과를 팀 Discord 채널로 받는 방법이다. 앱 사용자에게 가는 푸시 알림은 [알림 도메인](../domain/notification.md)에서 다룬다.

## 1. 한눈에 보기

| 종류 | 보내는 것 | 설정 위치 | 지금 상태 |
| --- | --- | --- | --- |
| GitHub 활동 알림 | PR 열림·병합·닫힘, 리뷰, 이슈, 댓글 | 저장소 Settings → Webhooks | 설정 스크립트로 연결 |
| CI·배포 결과 알림 | 테스트 실패, 개발·운영 배포 결과 | Actions 시크릿 `DISCORD_WEBHOOK` + [`.github/actions/notify-discord`](../../.github/actions/notify-discord/action.yml) | 알림 단계만 있음. CI·배포 워크플로를 만들 때 연결 |

## 2. 채널과 webhook

- 이 저장소 전용 Discord 채널을 쓴다. 기존 저장소 `Li-routi_Backend`의 채널과 나눈다.
- 채널에 webhook을 하나 만들고 같은 주소를 두 곳에 쓴다.
  - 저장소 webhook에는 주소 끝에 `/github`를 붙인다. 그러면 Discord가 GitHub 이벤트 형식으로 받는다.
  - Actions 시크릿 `DISCORD_WEBHOOK`에는 주소를 그대로 넣는다.
- 활동 알림으로 보내는 이벤트는 아래 다섯 가지다.

  | 이벤트 | 내용 |
  | --- | --- |
  | `pull_request` | PR 열림·병합·닫힘·리뷰 요청 |
  | `pull_request_review` | 리뷰 제출(승인·변경 요청) |
  | `pull_request_review_comment` | 코드 줄에 단 리뷰 댓글 |
  | `issues` | 이슈 열림·닫힘·담당자 지정 |
  | `issue_comment` | 이슈·PR 대화 댓글 |

- push, star, fork, 워크플로 실행 이벤트는 보내지 않는다. 빌드·배포 결과는 CI·배포 결과 알림으로 받는다.

## 3. 처음 설정하기

저장소 관리자가 한 번 한다. webhook을 새로 만들거나 바꿀 때도 같은 순서로 한다.

1. Discord 채널 설정 → 연동 → 웹후크 → 새 웹후크를 만들고 **웹후크 URL 복사**를 누른다.
2. 이 저장소를 받은 터미널에서 스크립트를 실행하고 복사한 주소를 붙여 넣는다. 입력은 화면에 보이지 않는다.

   ```bash
   scripts/setup-discord-notifications.sh
   ```

   스크립트가 하는 일:
   - 저장소 webhook을 만든다. Discord로 가는 webhook이 이미 있으면 새 주소로 바꾼다.
   - Actions 시크릿 `DISCORD_WEBHOOK`을 넣는다.
   - 필요한 것: `gh`(저장소 관리자 권한으로 로그인), `jq`
3. 확인한다.
   - 활동 알림: 이슈에 댓글을 하나 달면 채널에 메시지가 온다.
   - 결과 알림: Actions → 「Discord 알림 테스트」 → Run workflow를 누르면 테스트 메시지가 온다. 이 워크플로는 `main`에 병합된 뒤에 보인다.

## 4. CI·배포 결과 알림

### 4.1 언제 보내나

| 워크플로 | 보내는 때 | 제목 예 |
| --- | --- | --- |
| 작업 브랜치 테스트 | 실패했을 때만 | `테스트 실패` |
| 개발 배포 | 성공·실패 모두 | `[개발] 배포 성공`, `[개발] 빌드 실패 (테스트는 성공)` |
| 운영 배포 | 성공·실패 모두 | `[운영] 배포 성공`, `[운영] 배포 실패 (빌드까지 성공)` |

- 제목은 `[환경] 단계 결과` 형식으로 쓴다. 실패는 처음 실패한 단계를 적는다.
- 메시지에는 저장소, 브랜치, 커밋, 실행한 사람, 실행 기록 링크가 자동으로 붙는다.

### 4.2 지킬 것

- **워크플로에서는 `.github/actions/notify-discord`만 쓴다.** curl을 워크플로에 직접 쓰지 않는다. 메시지 형식과 실패 처리를 한 곳에서 관리한다.
- **한 번 실행에 알림은 한 번만 보낸다.** 배포 워크플로가 테스트 워크플로를 불러 쓰면 마지막 알림 잡에서만 보낸다. 기존 저장소에서는 테스트 실패 알림이 두 번 가는 문제가 있었다.
- **알림은 배포 결과를 바꾸지 않는다.** 시크릿이 없으면 알림만 건너뛰고, 전송에 실패하면 경고만 남긴다. 테스트 워크플로처럼 알림 자체를 확인할 때만 `fail-on-error: "true"`를 쓴다.
- **알림 잡은 `if: always()`로 돌린다.** 앞 단계가 실패해도 결과가 나가야 한다.

### 4.3 쓰는 예

```yaml
notify:
  needs: [test, build, deploy]
  if: always()
  runs-on: ubuntu-latest
  steps:
    - uses: actions/checkout@v4
    - uses: ./.github/actions/notify-discord
      with:
        webhook: ${{ secrets.DISCORD_WEBHOOK }}
        status: ${{ needs.deploy.result == 'success' && 'success' || 'failure' }}
        title: "[개발] 배포 ${{ needs.deploy.result == 'success' && '성공' || '실패' }}"
```

| 입력 | 필수 | 설명 |
| --- | --- | --- |
| `webhook` | 아니오 | `secrets.DISCORD_WEBHOOK`. 비어 있으면 건너뛴다 |
| `status` | 예 | `success` · `failure` · `warning` · `info`. 색과 아이콘이 바뀐다 |
| `title` | 예 | 한 줄 제목 |
| `detail` | 아니오 | 덧붙일 설명. 로그를 붙이지 않는다 |
| `fail-on-error` | 아니오 | 기본 `false` |

## 5. 보안

- **webhook 주소는 비밀값이다.** 주소만 있으면 누구나 채널에 글을 올릴 수 있다. 코드·문서·이슈·PR·로그·채팅에 붙이지 않는다.
- **메시지에 비밀값·개인정보·로그를 넣지 않는다.** 실패 원인은 실행 기록 링크에서 본다.
- **유출이 의심되면** Discord에서 그 webhook을 지우고 새로 만든 뒤 [3. 처음 설정하기](#3-처음-설정하기)를 다시 한다. 스크립트가 저장소 webhook과 시크릿을 함께 바꾼다.

## 참고

- 기존 저장소 `Li-routi_Backend`: `.github/workflows/test.yml`·`deploy-dev.yml`·`deploy-prod.yml`의 Notify 단계, 저장소 webhook(모든 이벤트)
- 기존 코드와 다른 점: 이벤트를 다섯 가지로 줄였다. 메시지 JSON을 jq로 만든다. HTTP 상태 코드로 성공을 확인한다(기존 `curl -sf … || true`는 실패를 알 수 없었다). 채널을 나눴다.

## 정할 것

- [ ] 운영 장애 알림(오류 급증, 서버 다운)을 이 채널로 받을지, 채널을 따로 둘지([모니터링](monitoring.md))
- [ ] 리뷰 요청 때 담당자를 Discord에서 멘션할지
