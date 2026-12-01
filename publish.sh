#!/usr/bin/env bash
# index.html을 오늘 내용으로 고친 뒤 실행하면 그대로 배포됩니다.
# 사용법: ./publish.sh "chore: 12-02 아침 브리핑 갱신"
set -euo pipefail
cd "$(dirname "$0")"
msg="${1:-chore: 대시보드 갱신}"
git add -A
if git diff --cached --quiet; then
  echo "변경된 내용이 없습니다."
  exit 0
fi
git -c user.name="0123wtq" -c user.email="0123wtq@users.noreply.github.com" commit -q -m "$msg"
git push -q origin main
echo "푸시 완료 — 약 1분 뒤 https://0123wtq.github.io/pickle-office/ 에 반영됩니다."
