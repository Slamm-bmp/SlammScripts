#!/usr/bin/env bash
set -e
if [ -z "$1" ] || [ -z "$2" ]; then
  echo "Usage: $0 input.lua output.lua"
  exit 1
fi
python3 -c 'import base64,sys; exec(base64.b64decode(sys.argv[1]).decode())' "" "$1" "$2"
