#!/data/data/com.termux/files/usr/bin/bash
set -e

IN="$1"
OUT="$2"

if [ -z "$IN" ] || [ -z "$OUT" ] || [ ! -f "$IN" ]; then
  echo "Usage: ./slamm_obf.sh input.raw.lua output.lua"
  exit 1
fi

python3 - "$IN" "$OUT" << 'PYEOF'
import sys, random

in_path, out_path = sys.argv[1], sys.argv[2]
data = open(in_path, "rb").read()

rng = random.Random(sum(data) ^ 0x5A1A1)
seed = rng.randrange(17, 240)
chunk_size = 29

chunks = [data[i:i+chunk_size] for i in range(0, len(data), chunk_size)]
order = list(range(len(chunks)))
rng.shuffle(order)

alphabet = "QwErTyUiOpAsDfGhJkLzXcVbNmqWeRtYuIoPaSdFgHjKlZxCvBnM0987654321"
def to_alpha(bs):
    out = []
    k = seed
    for b in bs:
        k = (k * 31 + 17) & 0xFF
        x = b ^ k
        out.append(alphabet[x % len(alphabet)])
        out.append(alphabet[(x // len(alphabet)) % len(alphabet)])
    return "".join(out)

table_entries = []
for idx in order:
    raw_c = chunks[idx]
    enc = bytearray()
    prev = seed
    for i, b in enumerate(raw_c):
        key = ((seed + i * 13 + idx * 7) ^ prev) & 0xFF
        enc.append(b ^ key)
        prev = key
    payload = to_alpha(bytes(enc))
    table_entries.append(f'[{idx}]="{payload}"')

rng.shuffle(table_entries)
order_str = ",".join(str(x) for x in order)
map_str = ",".join(table_entries)
alpha_str = alphabet

stub = f'''-- Obfuscated by Slamm Obfuscator
return(function()
local A="{alpha_str}"
local L=#A
local S={seed}
local O={{{order_str}}}
local B={{{map_str}}}
local function dec(str,idx)
 local out,prev={{}},S
 local p=1
 while p<=#str do
  local c1=A:find(str:sub(p,p),1,true) or 1
  local c2=A:find(str:sub(p+1,p+1),1,true) or 1
  local x=((c2-1)*L+(c1-1))%256
  local i=(p-1)//2
  local key=((S+i*13+idx*7)~prev)%256
  out[#out+1]=string.char((x~key)%256)
  prev=key
  p=p+2
 end
 return table.concat(out)
end
local parts={{}}
local disp={{
 [1]=function(k) parts[k]=dec(B[k],k) end,
 [2]=function(k) parts[k]=dec(B[k],k) end,
}}
for _,idx in ipairs(O) do
 local fn=disp[(idx%2)+1]
 fn(idx)
end
local code=table.concat(parts)
local f=(loadstring or load)(code)
if f then return f() end
end)()
'''

open(out_path, "w", encoding="utf-8").write(stub)
print("OK ->", out_path)
PYEOF
