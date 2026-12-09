#!/usr/bin/env bash
# install.sh 가 넣은 것만 지운다 (macOS, Linux). 그 전부터 있던 스킬은 목록에 없어서 남는다.
set -u

SKILLS="$HOME/.claude/skills"
AGENTS="$HOME/.claude/agents"
LIST="$SKILLS/.office-skills-installed"

if [ ! -f "$LIST" ]; then
  echo "지울 것이 없다 (설치 목록 $LIST 이 없음)"
  exit 0
fi

while IFS= read -r p; do
  [ -z "$p" ] && continue
  case "$p" in
    "$SKILLS"/*|"$AGENTS"/*) ;;
    *) echo "건너뜀     $p (스킬, 에이전트 폴더 밖)"; continue ;;
  esac
  if [ -e "$p" ]; then
    rm -rf "$p" && echo "지움       ${p#"$HOME/.claude/"}"
  else
    echo "이미 없음  ${p#"$HOME/.claude/"}"
  fi
done < "$LIST"

rm -f "$LIST"
echo "끝. ego lite, Aside, Claude 크롬 확장은 앱과 크롬에서 직접 지운다."
