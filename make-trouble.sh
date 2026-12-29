#!/bin/bash
# 문제 상황을 일부러 만드는 연습 도구입니다. 진짜 저장소는 건드리지 않습니다.
#   사용: bash make-trouble.sh 상황이름
#   결과: 지금 폴더 아래 git-practice/상황이름
# 같은 이름으로 다시 실행하면 그 연습 폴더를 지우고 새로 만듭니다.
set -e
name=${1:-}
names="main-commit wrong-branch lost-commit lost-branch push-rejected
merge-abort merge-revert detached nested secret crlf"

case " $(echo $names) " in
  *" $name "*) [ -n "$name" ] ;;
  *) false ;;
esac || { echo "상황 이름을 하나 적어 주세요:"; echo "$names"; exit 1; }

top=$PWD/git-practice
work=$top/$name
server=$top/$name-server.git      # GitHub 대신 쓰는 연습용 폴더
rm -rf "$work" "$server"
mkdir -p "$work"
cd "$work"

save() { git add . && git commit -q -m "$1"; }

git init -q -b main
printf '# 점심 후보\n' > places.md
save "점심 후보 문서 시작"
echo "- 세모지붕식당" >> places.md
save "세모지붕식당 추가"

# 연습용 서버를 만들고 지금까지의 기록을 올린다
publish() {
  git init -q --bare -b main "$server"
  git remote add origin "../$name-server.git"
  git push -q -u origin main
}

case $name in
main-commit)
  publish
  echo "- 노란문국수" >> places.md
  save "노란문국수 추가" ;;
wrong-branch)
  git branch add-noodle
  git switch -q -c fix-title
  echo "- 노란문국수" >> places.md
  save "노란문국수 추가" ;;
lost-commit)
  echo "- 노란문국수" >> places.md
  save "노란문국수 추가"
  echo "- 초록의자김밥" >> places.md
  save "초록의자김밥 추가" ;;
lost-branch)
  git switch -q -c idea
  echo "비 오는 날 갈 곳 모으기" > idea.md
  save "비 오는 날 목록 아이디어"
  git switch -q main ;;
push-rejected)
  publish
  git clone -q "$server" "$top/$name-dohyun"
  ( cd "$top/$name-dohyun"
    git config user.name 도현
    echo "영업시간 확인은 도현" > todo.md
    save "영업시간 확인 담당 적기"
    git push -q )
  rm -rf "$top/$name-dohyun"
  echo "- 노란문국수" >> places.md
  save "노란문국수 추가" ;;
merge-abort)
  git switch -q -c rename-title
  printf '# 점심 지도\n- 세모지붕식당\n' > places.md
  save "제목을 점심 지도로 바꿈"
  git switch -q main
  printf '# 팀 점심 목록\n- 세모지붕식당\n' > places.md
  save "제목을 팀 점심 목록으로 바꿈" ;;
merge-revert)
  git switch -q -c new-notice
  echo "매주 금요일은 다 같이 먹어요." > notice.md
  save "금요일 점심 안내 추가"
  git switch -q main
  git merge -q --no-ff -m "금요일 점심 안내 합치기" new-notice ;;
detached)
  echo "- 노란문국수" >> places.md
  save "노란문국수 추가" ;;
nested)
  mkdir photos
  echo "가게 사진 메모" > photos/memo.md
  ( cd photos && git init -q -b main && save "사진 폴더 시작" ) ;;
secret)
  publish
  echo "MAP_KEY=practice-not-a-real-key" > .env
  save "지도 설정 추가"
  git push -q ;;
crlf)
  git config core.autocrlf true   # Windows 설정을 흉내 낸다
  echo "월요일은 세모지붕식당" > memo.md ;;
esac
echo "준비했어요: git-practice/$name"
