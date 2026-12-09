#!/bin/bash
# macOS 에서 실습용 가짜 회계 프로그램을 띄운다.
# accounting.pyw 가 Tk 8.6 이상이 든 python3 을 스스로 찾아 다시 뜬다(기본 python3 의 Tk 8.5 는 창이 하얗게 나온다).
cd "$(dirname "$0")" || exit 1
for py in /usr/bin/python3 python3; do
  if "$py" -c 'import tkinter' 2>/dev/null; then exec "$py" accounting.pyw; fi
done
echo "tkinter 가 든 python3 을 찾지 못했다. 관리자 계정 터미널에서 brew install python-tk@3.13 을 돌린 뒤 다시 연다."
