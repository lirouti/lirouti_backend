# lirouti_backend

리루티(LiRouti) 백엔드 서버다. 2.0부터 아키텍처를 새로 잡는다. 기존 저장소 `Li-routi_Backend`는 필요한 코드와 흐름만 참고하고 그대로 옮기지 않는다.

> 상태: 뼈대 · 최종 수정: 2026-12-29

## 빠른 시작

_작성 예정: 필수 도구, 저장소 받기, 로컬 실행까지 세 단계. 자세한 내용은 [로컬 개발 시작하기](docs/development/getting-started.md)._

## 문서 지도

| 묶음 | 문서 | 답하는 질문 |
| --- | --- | --- |
| 시작 | [문서 안내](docs/README.md) · [용어집](docs/glossary.md) | 문서를 어떻게 쓰고, 말을 어떻게 맞추나 |
| 개발 기본 | [로컬 개발](docs/development/getting-started.md) · [작업 흐름](docs/development/workflow.md) · [코드 컨벤션](docs/development/conventions/README.md) | 어떻게 실행하고, 어떤 규칙으로 코드를 쓰고 올리나 |
| 설계 | [아키텍처](docs/architecture/overview.md) · [API](docs/api/conventions.md) · [DB](docs/database/schema.md) | 시스템이 어떻게 생겼고, 무엇을 어떻게 주고받나 |
| 정책·보안 | [도메인 규칙](docs/domain/README.md) · [보안](docs/security/authentication.md) | 서버가 무엇을 반드시 지키나 |
| 운영·결정 | [운영](docs/operations/environments.md) · [결정 기록](docs/decisions/README.md) | 어떻게 배포·복구하고, 왜 이렇게 정했나 |

## 기여 방법

- 브랜치·커밋·PR 규칙은 [작업 흐름](docs/development/workflow.md)을 따른다.
- AI 코딩 에이전트는 [AGENTS.md](AGENTS.md)를 먼저 읽는다.
- 이 저장소는 public이다. 비밀값·서버 주소·키 파일·개인정보를 올리지 않는다.
