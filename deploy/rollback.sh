#!/usr/bin/env bash
set -euo pipefail
export IMAGE=${1:?previous digest required}
[[ "$IMAGE" =~ @sha256:[a-f0-9]{64}$ ]] || exit 1
docker compose up -d
