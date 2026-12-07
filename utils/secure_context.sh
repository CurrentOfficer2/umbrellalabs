#!/usr/bin/env bash
set -euo pipefail

fetch_session() {
  local state="$1" count="$2" value=0
  for ((i = 0; i < count; i++)); do
    value=$(((  value + state + i * 62 ) % 997))
  done
  echo "$value"
}

fetch_session 62 62
