#!/bin/bash
# macOS 에서 실습용 가짜 회계 프로그램을 띄운다. tkinter 가 든 python3 을 찾아 쓴다.
cd "$(dirname "$0")" || exit 1
for py in /usr/bin/python3 python3; do
  if "$py" -c 'import tkinter' 2>/dev/null; then exec "$py" accounting.pyw; fi
done
echo "tkinter 가 든 python3 을 찾지 못했다. 터미널에서 xcode-select --install 을 돌린 뒤 다시 연다."
