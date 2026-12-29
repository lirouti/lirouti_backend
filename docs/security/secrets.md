# 비밀값

> 상태: 뼈대 · 최종 수정: 2026-12-29

비밀값을 다루는 규칙이다. **이 저장소는 public이므로 값은 어디에도 쓰지 않고 이름만 적는다.**

## 1. 원칙

_작성 예정: 비밀값을 두는 곳(GitHub Secrets, 서버 환경 파일), 코드·로그·문서에 남기지 않는 방법, 로컬에서 받는 방법._

## 2. 이름 목록

기존 저장소 기준의 이름이다. 새 아키텍처에서 바뀌면 고친다.

| 이름 | 용도 | 두는 곳 |
| --- | --- | --- |
| `DB_ROOT_PASSWORD`, `DB_PASSWORD` | DB 접속 | 서버 환경 파일 |
| `JWT_SECRET` | 앱 토큰 서명 | 서버 환경 파일 |
| `KAKAO_APP_ID`, `GOOGLE_WEB_CLIENT_ID`, `GOOGLE_ALLOWED_ISSUERS` | 소셜 로그인 | 서버 환경 파일 |
| `AWS_S3_BUCKET`, `AWS_REGION` | 파일 저장 | 서버 환경 파일 |
| `PORTONE_API_SECRET`, `PORTONE_STORE_ID`, `PORTONE_CHANNEL_KEY` | 결제 | 서버 환경 파일 |
| `ENV_FILE`, `SERVER_HOST`, `SERVER_SSH_KEY` | 운영 배포 | GitHub Secrets |
| `DEV_ENV_FILE`, `DEV_SERVER_HOST`, `DEV_SERVER_SSH_KEY` | 개발 배포 | GitHub Secrets |
| `DISCORD_WEBHOOK` | CI·배포 결과 알림. 같은 주소에 `/github`를 붙인 것이 저장소 webhook에 들어간다([개발 알림](../operations/dev-notifications.md)) | GitHub Secrets |

## 3. 교체와 유출 대응

_작성 예정: 정기 교체 주기, 유출이 의심될 때 바꾸는 순서._

## 참고

- 기존 저장소 `Li-routi_Backend` `deploy/.env.example`, `.github/workflows/`

## 정할 것

- [ ] 팀 안에서 비밀값 원본을 보관할 곳과 접근 권한
