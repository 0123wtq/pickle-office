#!/usr/bin/env bash
# data.json 을 고친 뒤 실행하면 암호화 index.html 을 만들어 푸시합니다.
# 사용법: ./publish.sh "chore: 12-02 아침 브리핑 갱신"
# 비밀번호는 password.txt(로컬, git 제외)에서만 읽습니다.
set -euo pipefail
cd "$(dirname "$0")"

if [ ! -f build.py ]; then
  echo "build.py 가 없습니다 — 이 폴더는 원본을 복원한 뒤에만 배포할 수 있습니다." >&2
  exit 1
fi

python3 build.py

msg="${1:-chore: 대시보드 갱신}"
git add -A

# 혹시라도 로컬 원본이 스테이징되면 배포 중단
if git diff --cached --name-only | grep -Eq '^(data\.json|template\.html|build\.py|password\.txt|salt\.bin)$'; then
  echo "로컬 원본이 스테이징되어 배포를 중단했습니다." >&2
  exit 1
fi

if git diff --cached --quiet; then
  echo "변경된 내용이 없습니다."
  exit 0
fi
git -c user.name="0123wtq" -c user.email="0123wtq@users.noreply.github.com" commit -q -m "$msg"
git push -q origin main
echo "푸시 완료 — 약 1분 뒤 https://0123wtq.github.io/pickle-office/ 에 반영됩니다."
