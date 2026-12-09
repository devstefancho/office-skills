#!/usr/bin/env bash
# 2회차 실습 환경을 한 번에 세팅한다 (macOS).
# 스킬을 넣고(install.sh), 실습 폴더를 홈 폴더에 놓고, 직접 준비할 것이 됐는지 점검한다.
# 이미 있는 것은 건드리지 않는다. 처음 상태로 되돌리는 것은 reset.sh.
set -u

here=$(cd "$(dirname "$0")" && pwd)
SKILLS="$HOME/.claude/skills"
BASE="$SKILLS/.office-skills-baseline"
DEST="$HOME/2회차_실습"

echo "## 스킬"
bash "$here/install.sh" | sed '$d'
# 세팅을 마친 때의 스킬 이름을 적어 둔다. reset.sh 가 그 뒤에 새로 생긴 스킬을 가려낸다.
[ -f "$BASE" ] || ls "$SKILLS" > "$BASE"

echo "## 실습 폴더"
if [ -e "$DEST" ]; then
  echo "이미 있음  $DEST (건드리지 않음)"
else
  cp -R "$here/practice/2회차_실습" "$DEST" && echo "설치함     $DEST"
fi

echo "## 점검"
have() { # have <이름> <있으면 0 인 명령...>
  name=$1; shift
  if "$@" >/dev/null 2>&1; then echo "있음       $name"; else echo "없음       $name"; fi
}
app() { ls /Applications "$HOME/Applications" 2>/dev/null | grep -qi "$1"; }
have "Claude 데스크톱 앱" app '^claude\.app'
have "Chrome" app 'google chrome\.app'
have "ego lite (ego-browser 스킬)" test -d "$SKILLS/ego-browser"
tk() { for py in /opt/homebrew/bin/python3.1[0-9] /usr/local/bin/python3.1[0-9] /Library/Frameworks/Python.framework/Versions/3.*/bin/python3 /usr/bin/python3; do [ -x "$py" ] && "$py" -c 'import tkinter,sys;sys.exit(0 if tkinter.TkVersion>=8.6 else 1)' 2>/dev/null && return 0; done; return 1; }
have "회계 프로그램을 띄울 python3 (Tk 8.6 이상)" tk
have "엑셀 파일을 열 앱 (Excel 또는 Numbers)" app 'microsoft excel\.app\|numbers\.app'
echo "직접 확인  Claude 크롬 확장 설치와 로그인"
echo "직접 확인  메일, 캘린더 커넥터 연결과 실습 메일"
echo "직접 확인  Computer use 켜기, 화면 기록과 손쉬운 사용 권한"

echo "끝. 실습 순서는 $DEST/실습순서.html 에 있다. 새로 넣은 스킬은 새 대화를 열어야 보인다."
