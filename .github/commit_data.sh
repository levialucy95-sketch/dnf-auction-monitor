#!/usr/bin/env bash
# 수집된 data/ 변경분을 커밋하고 푸시한다. 변경이 없으면 아무것도 하지 않는다.
set -e
git add data
if git diff --cached --quiet; then
  echo "변경 없음"
  exit 0
fi
git commit -m "data: $(TZ=Asia/Seoul date '+%Y-%m-%d %H:%M') KST"
git pull --rebase
git push
