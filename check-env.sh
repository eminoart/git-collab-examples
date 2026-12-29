#!/bin/bash
# 실습 준비가 끝났는지 확인합니다. 실행: bash check-env.sh
bad=0

check() {                       # check 이름 값 고치는-명령
  if [ -n "$2" ]; then
    echo "[좋아요] $1: $2"
  else
    echo "[확인!] $1: 아직 없어요. 이렇게 고쳐요:"
    echo "        $3"
    bad=1
  fi
}

version=$(git --version 2>/dev/null | awk '{print $3}')
check "Git 버전" "$version" "Git을 설치하고 터미널을 새로 열기"

# git switch와 첫 브랜치 설정을 모두 쓰려면 2.28 이상이 필요합니다
major=$(echo "$version" | cut -d. -f1)
minor=$(echo "$version" | cut -d. -f2)
if [ -n "$version" ] && [ $((major * 100 + minor)) -lt 228 ]; then
  echo "[확인!] Git이 오래됐어요. 2.28 이상으로 다시 설치해요."
  bad=1
fi

check "이름" "$(git config --global user.name)" \
  'git config --global user.name "내 이름"'
check "이메일" "$(git config --global user.email)" \
  'git config --global user.email "내 이메일"'

branch=$(git config --global init.defaultBranch)
[ "$branch" = "main" ] || branch=""
check "첫 브랜치" "$branch" \
  'git config --global init.defaultBranch main'

if [ "$bad" -eq 0 ]; then
  echo "준비가 끝났어요. 1장으로 가세요."
else
  echo "위의 [확인!] 줄을 고치고 다시 실행하세요."
fi
exit "$bad"
