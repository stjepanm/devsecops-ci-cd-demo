#!/usr/bin/env bash
set -euo pipefail
image=${1:?image required}
[[ "$image" =~ @sha256:[a-f0-9]{64}$ ]] || { echo 'Digest required'; exit 1; }
old=$(cat .deployed-image 2>/dev/null || true)
export IMAGE="$image"
docker compose pull
if docker compose up -d; then
  for i in {1..30}; do
    if curl -fsS http://127.0.0.1:8080/health; then
      printf '%s\n' "$image" > .deployed-image
      exit 0
    fi
    sleep 1
  done
fi
if [[ -n "$old" ]]; then bash deploy/rollback.sh "$old"; else docker compose down; fi
exit 1
