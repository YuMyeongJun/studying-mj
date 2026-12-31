# studying-mj

주간 과제를 GitHub Issue로 받고, 종이 노트로 풀고, 주말에 마크다운과 코드로 정리해 PR로 닫는 학습 기록.
2~3년 장기전의 1년 차(2027)이며, 기준은 문제 수가 아니라 "원리를 손으로 설명할 수 있는가"다.

- 시간표·교재·운영 규칙: [ROADMAP.md](./ROADMAP.md)
- 이번 주 과제: [열린 이슈](https://github.com/YuMyeongJun/studying-mj/issues?q=is%3Aissue+is%3Aopen+label%3Aweekly)

## 학습 흐름

```mermaid
flowchart LR
  A[Claude가 4주 치 과제 작성<br/>issues/YYYY-MM/Wnn.md] --> B[GitHub Actions<br/>매주 월요일 06:00 이슈 열림]
  B --> C[평일 50분<br/>종이 노트]
  C --> D[주말 3.5시간<br/>코드 구현 + md 정리]
  D --> E[PR: Closes #n<br/>주간 회고]
  E --> F[월말 회고를 Claude에게 전달]
  F --> A
```

1. 월말에 회고와 함께 다음 달 과제를 요청한다 → `issues/YYYY-MM/` 에 주차별 파일이 생긴다.
2. 과제 파일을 `main` 에 push 해 두면, 매주 월요일 06:00(KST)에 그 주 이슈가 자동으로 열린다.
3. 주마다 `week/2027-wnn` 브랜치에서 작업하고, PR 본문에 `Closes #이슈번호` 를 적어 머지한다.
4. 이슈의 체크박스는 평일에 휴대폰으로 체크해도 된다. 공부는 책상에서만 한다.

## 1년 로드맵 (2027)

분기는 13주 = 학습 12주 + 버퍼 1주. 주당 약 7시간 40분, 연간 약 370시간 기준이다.

| 분기 | 수학 `math` | 알고리즘 `algo-core` `leetcode` | 영어 `english` | 시스템 디자인 `system-design` |
|---|---|---|---|---|
| **Q1** 1~3월<br/>습관 만들기 | 순열·조합 기초 → 개념원리 확률과 통계 **경우의 수, 확률**(조건부확률·독립) | Core Skills 8개(동적 배열, 연결 리스트, 덱, 정렬 3종 등) + NeetCode 150 누적 20문제 | 토플 리딩 베이직 지문 36개, 보카 Day 24, 영문 기술 문서 12편, 1분 스피킹 2편 | GreatFrontEnd RADIO, FE 설계 3건(자동완성, 뉴스 피드, 이미지 캐러셀) |
| **Q2** 4~6월<br/>고교 수학 마무리 | 확통 **통계**(확률분포, 이항·정규분포, 추정) → **평면벡터** → **행렬** 기초. 3Blue1Brown 선형대수 1~4편 | Core Skills 누적 13개(이진 탐색, BST, 해시 테이블, 힙 등) + 누적 45문제 | 리딩 베이직 완독, 리스닝 입문 시작, 스피킹 격주 | FE 설계 3건 + 네트워크 기초(HTTP, 캐시, CDN) 블록도 |
| **Q3** 7~9월<br/>대학 수학 입문 | **선형대수 입문**: 선형 변환, 행렬 곱, 역행렬, 행렬식, 고유값. 3Blue1Brown 전편 + 손계산 | Core Skills 누적 18개(그래프, BFS·DFS, 위상 정렬, 최단 경로, 유니온 파인드) + 누적 70문제 | 리스닝 강의형, 아키텍처 3분 설명 격주 녹음 | **AI·백엔드 연동**: LLM 스트리밍(SSE), RAG, 벡터 DB, 큐, 처리율 제한 |
| **Q4** 10~12월<br/>연결하기 | **개발자용 확률통계**: 베이즈 정리, 분포, 가설 검정, 선형 회귀 + 미분 보충(편미분, 연쇄 법칙) | Core Skills 20개 완료(DP) + 누적 90문제, 전체 재풀이 | 모의 토플 1회로 위치 측정, **내 프로젝트 5분 영어 발표** | 회사 AI 프로젝트를 일반화한 **영문 설계 문서 1편**, 45분 모의 설계 4회 |

토플 목표 점수와 NeetCode 150 완주는 2년 차 과제다.

## 진행 상황

| 분기 | 수학 | Core Skills | NeetCode 150 | 영어 | 시스템 디자인 |
|---|---|---|---|---|---|
| Q1 | 0% | 0/8 | 0/20 | 지문 0/36 · 보카 0/24 | 0/3 |
| Q2 | | /13 | /45 | | |
| Q3 | | /18 | /70 | | |
| Q4 | | /20 | /90 | | |

## 라벨

| 라벨 | 뜻 |
|---|---|
| `math` | 확률과 통계, 벡터·행렬, 선형대수 |
| `algo-core` | NeetCode Core Skills: 자료구조·알고리즘 직접 구현 |
| `leetcode` | NeetCode 150 문제 풀이 |
| `english` | 토플 리딩, 보카, 기술 문서, 스피킹 |
| `system-design` | GreatFrontEnd, AI·백엔드 연동 아키텍처 |
| `weekly` | 주간 과제 묶음 (주 1개) |
| `review` | 복습·보충·밀린 과제 |

마일스톤은 분기 단위(`2027-Q1` ~ `2027-Q4`)다.

## 폴더 구조

```
studying-mj/
├── README.md
├── ROADMAP.md                  # 시간표, 교재·사이트, 운영 규칙
├── .github/
│   ├── ISSUE_TEMPLATE/         # weekly-assignment.md, single-task.md
│   ├── workflows/              # open-weekly-issue.yml (월요일 06:00 KST)
│   └── pull_request_template.md  # 주간 회고 양식
├── issues/
│   └── 2027-01/                # W01.md ~ W04.md (이슈 본문 원본)
├── scripts/
│   └── create-issues.sh        # 라벨·마일스톤·이슈 생성 (Actions가 --due 로 실행)
├── math/
│   ├── 01-counting-probability/
│   ├── 02-statistics/
│   ├── 03-vectors-matrices/
│   ├── 04-linear-algebra/
│   └── 05-prob-stats-for-dev/
├── algorithms/
│   ├── concepts/               # 원리 노트 (그림 + 복잡도)
│   ├── core-skills/            # NeetCode Core Skills 직접 구현
│   └── neetcode150/            # 주제별 풀이 (arrays-hashing/, linked-list/ ...)
├── english/
│   ├── toefl/                  # 주차별 지문 요약과 표현
│   ├── grammar/
│   ├── tech-reading/
│   └── speaking/               # 스크립트 (버전별)
├── cs/                         # browser/, network/, os/
├── system-design/
│   ├── frontend/               # GreatFrontEnd 설계와 FE 코딩
│   ├── fundamentals/
│   ├── ai-backend/
│   └── my-designs/             # 직접 설계한 것
├── templates/                  # concept-note, problem-note, design-note
└── assets/                     # 손필기 사진 (2027-W02-algo-01.jpg)
```

## 작성 규칙

- 파일 이름: 마크다운은 `kebab-case.md`, 파이썬은 `snake_case.py`
- 노트를 베끼지 않는다. 안 보고 설명을 쓴 뒤 틀린 부분만 고친다.
- 수식은 `$...$`, 블록도는 `mermaid` 코드 블록 또는 `assets/` 사진
- 커밋 메시지: `W03: 중복조합, deque, autocomplete`
- 회사 프로젝트의 내부 정보(회사명, 내부 API, 수치)는 올리지 않는다.
