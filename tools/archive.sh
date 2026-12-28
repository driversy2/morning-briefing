#!/usr/bin/env bash
# 지금 index.html을 archive/<그 페이지의 마지막 브리핑 날짜>.html 로 복사한다.
# 예약 작업이 index.html을 고치기 전에 한 번 실행한다.
set -euo pipefail
cd "$(dirname "$0")/.."
[ -f index.html ] || { echo "index.html 없음, 백업 건너뜀"; exit 0; }
d=$(grep -oE '"date": ?"[0-9]{4}-[0-9]{2}-[0-9]{2}"' index.html | grep -oE '[0-9]{4}-[0-9]{2}-[0-9]{2}' | sort | tail -1)
[ -n "$d" ] || d=$(TZ=Asia/Seoul date +%F)
mkdir -p archive
cp index.html "archive/$d.html"
echo "archive/$d.html"
