#!/usr/bin/env bash
set -e
IN="$1"
OUT="$2"
if [ -z "$IN" ] || [ -z "$OUT" ]; then
echo "Usage: $0 input.lua output.lua"
exit 1
fi
python3 - "$IN" "$OUT" << 'PYEOF'
import sys, random, base64

in_path, out_path = sys.argv[1], sys.argv[2]
with open(in_path, "r", encoding="utf-8") as f:
src = f.read()

# Base64 URL-safe + custom alphabet substitution (non-numeric)
raw = base64.b64encode(src.encode("utf-8")).decode("ascii")
std_alpha = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/="
rng = random.Random(20261223)
chars = list("qazwsxedcrfvtgbyhnujmikolpQAZWSXEDCRFVTGBYHNUJMIKOLP!@#$%^&*()-_")
rng.shuffle(chars)
sub_alpha = "".join(chars[:len(std_alpha)])
trans = str.maketrans(std_alpha, sub_alpha)
enc = raw.translate(trans)

# Split into chunks without numeric indexing tables
chunks = [enc[i:i+64] for i in range(0, len(enc), 64)]
parts = []
for idx, ch in enumerate(chunks):
k = f"S{idx}"
parts.append(f'local {k}="{ch}"')

joined = "..".join(f"S{i}" for i in range(len(chunks)))
stub = (
"-- Slamm obfuscator\n"
"local _A=\"" + std_alpha + "\"\n"
"local _B=\"" + sub_alpha + "\"\n"
+ "\n".join(parts) + "\n"
"local _E=" + (joined if joined else '""') + "\n"
"local _M={}\n"
"for _i=1,#_B do _M[_B:sub(_i,_i)]=_A:sub(_i,_i) end\n"
"local _T={}\n"
"for _i=1,#_E do local _c=_E:sub(_i,_i) _T[_i]=_M[_c] or _c end\n"
"local _R=table.concat(_T)\n"
"local function _D(s)\n"
"local b='ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/'\n"
"s=s:gsub('[^'..b..'=]','')\n"
"return (s:gsub('.',function(x)\n"
"if x=='=' then return '' end\n"
"local r,f='',(b:find(x)-1)\n"
"for i=6,1,-1 do r=r..(f%2^i-f%2^(i-1)>0 and '1' or '0') end\n"
"return r\n"
"end):gsub('%d%d%d?%d?%d?%d?%d?%d?',function(x)\n"
"if #x~=8 then return '' end\n"
"local c=0\n"
"for i=1,8 do c=c+(x:sub(i,i)=='1' and 2^(8-i) or 0) end\n"
"return string.char(c)\n"
"end))\n"
"end\n"
"local _F=(loadstring or load)(_D(_R))\n"
"if _F then _F() end\n"
)

with open(out_path, "w", encoding="utf-8") as f:
f.write(stub)
print("OK legacy-style ->", out_path, "chunks:", len(chunks))
PYEOF
