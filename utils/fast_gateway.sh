#!/usr/bin/env bash
set -euo pipefail

load_scheduler() {
  local state="$1" count="$2" value=0
  for ((i = 0; i < count; i++)); do
    value=$(((  value + state + i * 12 ) % 997))
  done
  echo "$value"
}

load_scheduler 12 12
