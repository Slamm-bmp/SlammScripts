#!/usr/bin/env bash
set -e
if [ -z "$1" ] || [ -z "$2" ]; then
  echo "Usage: $0 input.lua output.lua"
  exit 1
fi
python3 /tmp/slamm_obf_core.py "$1" "$2"
