# AGENTS.md

AI 코딩 에이전트가 이 저장소에서 작업하기 전에 읽는 안내다. 사람 팀원도 같은 규칙을 따른다.

> 상태: 뼈대 · 최종 수정: 2026-12-29

## 1. 프로젝트 한 줄 요약

리루티 앱(1.0)과 백오피스(2.0)가 쓰는 API 서버다. 2.0은 백오피스 개발과 그에 맞춘 앱 추가 개발이다.

## 2. 먼저 읽을 문서 (순서대로)

1. [용어집](docs/glossary.md)
2. [아키텍처 개요](docs/architecture/overview.md), [모듈 구조](docs/architecture/modules.md)
3. [코드 컨벤션](docs/development/conventions/README.md)
4. 작업하는 영역의 [도메인 규칙](docs/domain/README.md)과 [API 문서](docs/api/conventions.md)

## 3. 명령어

_작성 예정: 빌드, 테스트, 포맷 검사, 로컬 실행 명령. 아키텍처와 빌드 도구가 정해지면 채운다._

## 4. 반드시 지킬 것

- 이 저장소는 public이다. 비밀값·서버 주소·키 파일 경로·개인정보를 코드·문서·커밋·PR에 넣지 않는다.
- 기획·정책의 기준은 노션 정책서(`POL-…`, `BO-POL-…`)다. 문서와 코드 주석에는 ID로 참조하고 내용을 복사하지 않는다.
- 기존 저장소 `Li-routi_Backend` 코드는 그대로 옮기지 않는다. 참고할 범위는 [기존 코드 참고 범위](docs/architecture/legacy-reference.md)를 따른다.
- 스키마는 마이그레이션으로만 바꾼다([마이그레이션](docs/database/migrations.md)).

## 5. 작업을 마칠 때

- 이슈와 PR은 [작업 흐름](docs/development/workflow.md)을 따른다. 모든 PR에 이슈를 연결하고(`Closes #번호`) PR 템플릿을 채운다.
- 동작이나 규칙을 바꿨으면 같은 PR에서 해당 docs를 고친다.
- 새로 정한 설계 방향은 [결정 기록](docs/decisions/README.md)에 남긴다.

## 정할 것

- [ ] PR 전에 에이전트가 반드시 돌릴 검사 목록
- [ ] 에이전트에게 맡기지 않을 작업(예: 마이그레이션 삭제, 배포 설정 변경)
