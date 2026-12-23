#!/usr/bin/env bash
set -e
if [ -z "$1" ] || [ -z "$2" ]; then
  echo "Usage: $0 input.lua output.lua"
  exit 1
fi
python3 slamm_obf_frac.py "$1" "$2"
