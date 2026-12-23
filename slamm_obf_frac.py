import sys, random

in_path, out_path = sys.argv[1], sys.argv[2]
with open(in_path, "r", encoding="utf-8") as f:
    data = f.read().encode("utf-8")

rng = random.Random(20261223)
pairs = []
for b in data:
    denom = rng.randint(120, 220)
    num = (b + denom) % 256
    pairs.append(f"{num}/{denom}")

payload = ",".join(pairs)
stub = (
    "-- Slamm obfuscator\n"
    f'local _P="{payload}"\n'
    "local _T={}\n"
    "for _n,_d in _P:gmatch('(%d+)/(%d+)') do\n"
    "local _b=(tonumber(_n)-tonumber(_d))%256\n"
    "_T[#_T+1]=string.char(_b)\n"
    "end\n"
    "local _F=(loadstring or load)(table.concat(_T))\n"
    "if _F then _F() end\n"
)

with open(out_path, "w", encoding="utf-8") as f:
    f.write(stub)
print("OK frac ->", out_path, "pairs:", len(pairs))
