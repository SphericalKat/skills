#!/usr/bin/env bash
set -euo pipefail

if [ "$#" -lt 2 ] || [ "$#" -gt 3 ]; then
  echo "Usage: launch.sh <label> <prompt-file> [cwd]" >&2
  exit 2
fi

label="$1"
prompt_file="$2"
cwd="${3:-$PWD}"

if [ -z "${REX_BLOCK:-}" ]; then
  echo "REX_BLOCK is not set. Run inside a Rex terminal pane." >&2
  exit 1
fi

if [ ! -f "$prompt_file" ]; then
  echo "Prompt file not found: $prompt_file" >&2
  exit 1
fi

prompt="$(cat "$prompt_file")"

exec rex split \
  -b "$REX_BLOCK" \
  --split=right \
  -c "$cwd" \
  --keep-open \
  --label "$label" \
  --json \
  -- claude "$prompt"
