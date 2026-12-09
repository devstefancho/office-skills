#!/usr/bin/env bash
# 2회차 실습 환경을 되돌린다 (macOS). 지우는 것은 전부 휴지통으로 옮겨서 되살릴 수 있다.
# bash reset.sh        실습 폴더를 처음 상태로 다시 놓고, 세팅 뒤에 새로 생긴 스킬을 치운다
# bash reset.sh --all  위에 더해 넣었던 스킬과 실습 폴더까지 전부 치운다
set -u

here=$(cd "$(dirname "$0")" && pwd)
SKILLS="$HOME/.claude/skills"
BASE="$SKILLS/.office-skills-baseline"
DEST="$HOME/2회차_실습"
ALL=0
[ "${1:-}" = "--all" ] && ALL=1
stamp=$(date +%Y%m%d_%H%M%S)

trash() { # trash <경로> <이름>
  mkdir -p "$HOME/.Trash"
  mv "$1" "$HOME/.Trash/$(basename "$1")_$stamp" && echo "치움       $2 (휴지통)"
}

echo "## 세팅 뒤에 새로 생긴 스킬"
if [ -f "$BASE" ]; then
  found=0
  for d in "$SKILLS"/*/; do
    [ -d "$d" ] || continue
    name=$(basename "$d")
    # 앱이 넣는 스킬은 프로그램을 지울 때 같이 본다
    case "$name" in ego-browser|aside-browser) continue ;; esac
    grep -qxF "$name" "$BASE" && continue
    trash "$SKILLS/$name" "$name"
    found=1
  done
  [ "$found" = 0 ] && echo "없음"
else
  echo "건너뜀     세팅 기록($BASE)이 없어 어느 것이 새 스킬인지 알 수 없다"
fi

echo "## 실습 폴더"
if [ -e "$DEST" ]; then trash "$DEST" "$DEST"; fi
if [ "$ALL" = 1 ]; then
  echo "## 넣었던 스킬"
  bash "$here/uninstall.sh" | sed '$d'
  rm -f "$BASE"
else
  cp -R "$here/practice/2회차_실습" "$DEST" && echo "다시 놓음  $DEST"
  # 실습 중에 고친 스킬(예: morning-brief 를 영어로)을 처음 내용으로 되돌린다
  echo "## 넣었던 스킬을 처음 내용으로"
  bash "$here/install.sh" --update | sed '$d'
fi

echo "직접 확인  예약 작업(morning-brief), 캘린더에 들어간 일정, 메일 초안"
echo "끝."
