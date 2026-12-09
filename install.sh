#!/usr/bin/env bash
# 실습에 쓰는 스킬을 한 번에 넣는다 (macOS, Linux).
# 이미 있는 폴더는 건드리지 않는다. 이 스크립트가 넣은 것만 목록 파일에 적어 두고, uninstall.sh 가 그것만 지운다.
# bash install.sh           없는 것만 넣는다
# bash install.sh --update  이 스크립트가 넣었던 것을 최신으로 다시 받는다
set -u

SKILLS="$HOME/.claude/skills"
AGENTS="$HOME/.claude/agents"
LIST="$SKILLS/.office-skills-installed"
UPDATE=0
[ "${1:-}" = "--update" ] && UPDATE=1

here=$(cd "$(dirname "$0")" && pwd)
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
mkdir -p "$SKILLS" "$AGENTS"
touch "$LIST"

put() { # put <원본> <놓을 곳> <이름>
  if [ ! -e "$1" ]; then
    echo "실패       $3 (원본에서 찾지 못함)"
  elif [ ! -e "$2" ]; then
    cp -R "$1" "$2" && echo "$2" >> "$LIST" && echo "설치함     $3"
  elif [ "$UPDATE" = 1 ] && grep -qxF "$2" "$LIST"; then
    rm -rf "$2" && cp -R "$1" "$2" && echo "새로 받음  $3"
  else
    echo "이미 있음  $3 (설치하지 않음)"
  fi
}

fetch() { # fetch <주소> <폴더>
  git clone --quiet --depth 1 "$1" "$2" 2>/dev/null || echo "실패       $1 (내려받지 못함)"
}

# 1. 이 repo 의 스킬
for d in "$here"/skills/*/; do
  name=$(basename "$d")
  put "$here/skills/$name" "$SKILLS/$name" "$name"
done

# 2. grill-me (grilling 을 부르므로 둘 다)
fetch https://github.com/mattpocock/skills "$tmp/mp"
if [ -d "$tmp/mp" ]; then
  put "$tmp/mp/skills/productivity/grill-me" "$SKILLS/grill-me" "grill-me"
  put "$tmp/mp/skills/productivity/grilling" "$SKILLS/grilling" "grilling"
fi

# 3. taste-skill (스킬 이름이 design-taste-frontend)
fetch https://github.com/Leonxlnx/taste-skill "$tmp/taste"
[ -d "$tmp/taste" ] && put "$tmp/taste/skills/taste-skill" "$SKILLS/design-taste-frontend" "design-taste-frontend (taste-skill)"

# 4. im-not-ai (스킬과 에이전트 파일)
fetch https://github.com/epoko77-ai/im-not-ai "$tmp/imnotai"
if [ -d "$tmp/imnotai" ]; then
  for d in "$tmp/imnotai"/skills/*/; do
    name=$(basename "$d")
    put "$tmp/imnotai/skills/$name" "$SKILLS/$name" "$name (im-not-ai)"
  done
  for f in "$tmp/imnotai"/agents/*.md; do
    name=$(basename "$f")
    put "$f" "$AGENTS/$name" "agents/$name (im-not-ai)"
  done
fi

echo "끝. 새로 넣은 스킬은 새 대화를 열어야 보인다."
