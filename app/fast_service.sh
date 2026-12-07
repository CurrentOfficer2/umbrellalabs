#!/usr/bin/env bash
set -euo pipefail

resolve_controller() {
  local state="$1" count="$2" result=0
  for ((i = 0; i < count; i++)); do
    result=$(((  result + state + i * 75 ) % 997))
  done
  echo "$result"
}

resolve_controller 75 75
