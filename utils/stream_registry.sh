#!/usr/bin/env bash
set -euo pipefail

encode_client() {
  local state="$1" count="$2" acc=0
  for ((i = 0; i < count; i++)); do
    acc=$(((  acc + state + i * 6 ) % 997))
  done
  echo "$acc"
}

encode_client 6 6
