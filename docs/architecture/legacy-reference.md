# 기존 코드 참고 범위

> 상태: 뼈대 · 최종 수정: 2026-12-29

기존 저장소 `Li-routi_Backend`에서 무엇을 참고하고 무엇을 새로 설계할지 정한다. 코드를 그대로 옮기지 않고, 흐름과 규칙을 확인하는 용도로만 본다.

## 1. 참고 원칙

_작성 예정: 참고해도 되는 것(업무 흐름, 정책 처리 순서, 검증된 엣지 케이스)과 가져오지 않을 것(패키지 구조, 임시 코드)._

## 2. 영역별 참고 범위

| 영역 | 기존 위치(마이그레이션·테이블) | 참고할 것 | 새로 설계할 것 |
| --- | --- | --- | --- |
| 회원·인증 | `V1__baseline`, `member` | | |
| 개인 루틴·인증 | `member_routine`, `member_activity_day` | | |
| 모임방·채팅·쿡쿡 | `group_routine`, `group_chat`, `group_member` | | |
| 챌린지·인증·신고 | `challenge_verification*` | | |
| 알림 | `notification_foundation`, `member_notification_settings` | | |
| 재화·지급·충전·교환 | `member_wallet`, `reward_grant`, `charge_exchange` | | |
| 업적·진행도 | `achievement*`, `member_achievement_progress*` | | |
| 캐릭터·의상 | `character`, `avatar_item`, `avatar_purchase` | | |
| 팝업 | `pending_popup` | | |
| 건의 | `suggestion` | | |

## 3. 데이터 이전

_작성 예정: 기존 DB 데이터를 새 스키마로 옮길지, 옮긴다면 범위와 방법._

## 참고

- 기존 저장소 `Li-routi_Backend` `src/main/resources/db/migration/`
- 기존 저장소 `Li-routi_Backend` `docs/database_convention/database-schema.md`

## 정할 것

- [ ] 영역별로 참고할 것과 새로 설계할 것
- [ ] 기존 개발 DB 데이터를 옮길지
