#!/usr/bin/env bash
# 사용법: bash scripts/create-issues.sh issues/2027-01
# 폴더 안의 .md 파일마다 이슈를 하나씩 만든다. 같은 제목의 이슈가 이미 있으면 건너뛴다.
# 파일 형식: 1행 "title: ...", 2행 "labels: a,b,c", 3행 "milestone: ...", 4행 "---", 5행부터 본문
set -euo pipefail

REPO="YuMyeongJun/studying-mj"
DIR="${1:?이슈 폴더를 지정하세요 (예: issues/2027-01)}"

gh auth status >/dev/null
perm="$(gh repo view "$REPO" --json viewerPermission --jq .viewerPermission)"
case "$perm" in
  ADMIN|MAINTAIN|WRITE) ;;
  *) echo "현재 gh 계정의 권한이 $perm 입니다. 먼저 실행: gh auth switch -u YuMyeongJun" >&2; exit 1 ;;
esac

# 1) 라벨 (이미 있으면 색과 설명만 갱신)
label() { gh label create "$1" -R "$REPO" --color "$2" --description "$3" --force >/dev/null; }
label math          1D76DB "수학: 확률과 통계, 벡터·행렬, 선형대수"
label algo-core     0E8A16 "NeetCode Core Skills: 자료구조·알고리즘 직접 구현"
label leetcode      FBCA04 "NeetCode 150 문제 풀이"
label english       D93F0B "영어: 토플 리딩, 보카, 기술 문서, 스피킹"
label system-design 5319E7 "시스템 디자인: GreatFrontEnd, AI·백엔드 연동"
label weekly        BFD4F2 "주간 과제 묶음"
label review        C5DEF5 "복습·보충·밀린 과제"
echo "라벨 준비 완료"

# 2) 마일스톤 (분기 단위, 없을 때만 생성)
milestone() {
  if ! gh api "repos/$REPO/milestones?state=all&per_page=100" --jq '.[].title' | grep -Fxq "$1"; then
    gh api "repos/$REPO/milestones" -f title="$1" -f due_on="$2" -f description="$3" >/dev/null
    echo "마일스톤 생성: $1"
  fi
}
milestone "2027-Q1" "2027-03-31T14:59:59Z" "습관 만들기: 경우의 수·확률 / Core Skills 8개 / 토플 리딩 베이직 / RADIO"
milestone "2027-Q2" "2027-06-30T14:59:59Z" "고교 수학 마무리: 통계·벡터·행렬 / 트리·힙·해시"
milestone "2027-Q3" "2027-09-30T14:59:59Z" "선형대수 입문 / 그래프 / AI 연동 아키텍처"
milestone "2027-Q4" "2027-12-31T14:59:59Z" "확률통계 입문 / DP / 영문 설계 문서"

# 3) 이슈
existing="$(gh issue list -R "$REPO" --state all --limit 500 --json title --jq '.[].title')"
for f in "$DIR"/*.md; do
  title="$(sed -n '1s/^title: //p' "$f")"
  labels="$(sed -n '2s/^labels: //p' "$f")"
  ms="$(sed -n '3s/^milestone: //p' "$f")"
  if [ -z "$title" ] || [ -z "$labels" ] || [ -z "$ms" ]; then
    echo "형식 오류, 건너뜀: $f" >&2; continue
  fi
  if grep -Fxq "$title" <<<"$existing"; then
    echo "이미 있음, 건너뜀: $title"; continue
  fi
  tail -n +5 "$f" | gh issue create -R "$REPO" --title "$title" --label "$labels" --milestone "$ms" --assignee @me --body-file -
done
