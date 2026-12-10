#!/usr/bin/env python3
"""Round 17's reviewer plant (M5-mutdeep-f2, step 0; probes17r.sh, section synth): a class file with a Synthetic attribute (JVMS 4.7.8, the
form a class file of any version may use in place of ACC_SYNTHETIC) added to one method, its access flags untouched.
  python3 synth17.py IN.class OUT.class NAME DESC
"""
import struct, sys

src, dst, name, desc = sys.argv[1:5]
d = bytes(open(src, "rb").read())
count = struct.unpack_from(">H", d, 8)[0]
cp, i, k = {}, 10, 1
while k < count:
    tag = d[i]
    if tag == 1:
        n = struct.unpack_from(">H", d, i + 1)[0]; cp[k] = d[i + 3:i + 3 + n]; i += 3 + n
    elif tag in (3, 4): i += 5
    elif tag in (5, 6): i += 9; k += 1
    elif tag in (7, 8, 16, 19, 20): i += 3
    elif tag in (9, 10, 11, 12, 17, 18): i += 5
    elif tag == 15: i += 4
    else: raise SystemExit("tag %d" % tag)
    k += 1
cp_end = i
i += 6
n = struct.unpack_from(">H", d, i)[0]; i += 2 + 2 * n

def skip_attrs(i):
    n = struct.unpack_from(">H", d, i)[0]; i += 2
    for _ in range(n):
        i += 6 + struct.unpack_from(">I", d, i + 2)[0]
    return i

n = struct.unpack_from(">H", d, i)[0]; i += 2
for _ in range(n):
    i = skip_attrs(i + 6)
n = struct.unpack_from(">H", d, i)[0]; i += 2
hit = None
for _ in range(n):
    flags, ni, di = struct.unpack_from(">HHH", d, i)
    attr_off = i + 6
    end = skip_attrs(attr_off)
    if cp.get(ni) == name.encode() and cp.get(di) == desc.encode():
        hit = (attr_off, end, flags)
    i = end
if hit is None:
    raise SystemExit("no method %s%s" % (name, desc))
attr_off, end, flags = hit
new_index = count
utf8 = b"\x01" + struct.pack(">H", 9) + b"Synthetic"
ac = struct.unpack_from(">H", d, attr_off)[0]
out = d[:8] + struct.pack(">H", count + 1) + d[10:cp_end] + utf8 + d[cp_end:attr_off] + struct.pack(">H", ac + 1) + d[attr_off + 2:end] \
    + struct.pack(">HI", new_index, 0) + d[end:]
open(dst, "wb").write(out)
print("synth17: %s%s access 0x%04x unchanged, a Synthetic attribute (constant %d) added among its %d attributes" % (name, desc, flags, new_index, ac + 1))
