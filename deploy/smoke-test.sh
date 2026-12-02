#!/usr/bin/env bash
set -euo pipefail
id=$(docker run -d -p 127.0.0.1::8080 "$1")
trap 'docker rm -f "$id" >/dev/null' EXIT
port=$(docker port "$id" 8080/tcp | head -1)
for i in {1..30}; do
  if curl -fsS "http://$port/health"; then exit 0; fi
  sleep 1
done
exit 1
