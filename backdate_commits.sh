#!/bin/bash

echo "[🕰 Creating 12 backdated commits from Mar to May 2025...]"
for i in {1..12}; do
  MONTH=$(( (i % 3) + 3 ))   # март = 3, апрель = 4, май = 5
  DAY=$(( (i * 2) % 28 + 1 )) # дни 1–28
  DATE="2025-$(printf '%02d' $MONTH)-$(printf '%02d' $DAY)T12:00:00"

  echo "Commit $i at $DATE" >> log.txt
  git add .
  GIT_AUTHOR_DATE=$DATE GIT_COMMITTER_DATE=$DATE git commit -m "🕰 Historical commit $i on $DATE"
done
