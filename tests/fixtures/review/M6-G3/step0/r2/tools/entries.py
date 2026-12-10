#!/usr/bin/env python3
"""M6-G3 step 0, round 2, Q13: SF1's entry rule, read from the class files as a .rawclass listing gives them (its own reader, not ASM).

Usage: entries.py <cases dir>
For each stop case: every entry <cls>#<name><desc> must name a class of the case's class path whose class file declares a method
whose name and descriptor entries are exactly the standard modified UTF-8 of the id's name and descriptor (a `utf8 "<string>"` item),
with an attribute whose name entry is exactly b"Code". Prints the cases the rule refuses, then a count.
The rule as SF1 writes it reads no flags and no Code payload; the abstract/native and empty-code columns say what Lifter.prepare
would also refuse (EntryException) and the rule does not read.
"""
import os
import struct
import sys


def mutf8(s):
    out = bytearray()
    units = s.encode("utf-16-be")
    for i in range(0, len(units), 2):
        u = (units[i] << 8) | units[i + 1]
        if 1 <= u <= 0x7F:
            out.append(u)
        elif u <= 0x7FF:
            out += bytes([0xC0 | (u >> 6), 0x80 | (u & 0x3F)])
        else:
            out += bytes([0xE0 | (u >> 12), 0x80 | ((u >> 6) & 0x3F), 0x80 | (u & 0x3F)])
    return bytes(out)


def methods(path):
    b = open(path, "rb").read()
    at = 8
    (count,) = struct.unpack_from(">H", b, at); at += 2
    utf = {}
    i = 1
    while i < count:
        tag = b[at]; at += 1
        if tag == 1:
            (n,) = struct.unpack_from(">H", b, at); at += 2
            utf[i] = b[at:at + n]; at += n
        elif tag in (3, 4, 9, 10, 11, 12, 17, 18):
            at += 4
        elif tag in (5, 6):
            at += 8; i += 1
        elif tag in (7, 8, 16, 19, 20):
            at += 2
        elif tag == 15:
            at += 3
        else:
            raise ValueError(f"tag {tag}")
        i += 1
    at += 6
    (itfs,) = struct.unpack_from(">H", b, at); at += 2 + 2 * itfs

    def attrs(at):
        (n,) = struct.unpack_from(">H", b, at); at += 2
        names = []
        for _ in range(n):
            (ni, ln) = struct.unpack_from(">HI", b, at); at += 6
            names.append((utf.get(ni), b[at:at + ln])); at += ln
        return at, names

    out = []
    for kind in ("field", "method"):
        (n,) = struct.unpack_from(">H", b, at); at += 2
        for _ in range(n):
            (acc, ni, di) = struct.unpack_from(">HHH", b, at); at += 6
            at, names = attrs(at)
            if kind == "method":
                out.append((acc, utf.get(ni), utf.get(di), names))
    return out


def main():
    d = sys.argv[1]
    refused, checked = [], 0
    for case in sorted(os.listdir(d)):
        kv = dict(l.split("=", 1) for l in open(os.path.join(d, case, "case.txt")).read().splitlines())
        if kv["kind"] != "stop":
            continue
        checked += 1
        for e in kv["entries"].split(","):
            cls, rest = e.split("#", 1)
            name, desc = rest[:rest.index("(")], rest[rest.index("("):]
            p = os.path.join(d, case, "cp", cls.replace(".", "/") + ".class")
            if not os.path.isfile(p):
                refused.append(f"{case}: {e}: no class {cls} in the listing"); continue
            ms = [m for m in methods(p) if m[1] == mutf8(name) and m[2] == mutf8(desc)]
            withcode = [m for m in ms if any(a == b"Code" for a, _ in m[3])]
            if not withcode:
                refused.append(f"{case}: {e}: no method of that name and descriptor with a Code attribute"); continue
            m = withcode[0]
            code = next(p for a, p in m[3] if a == b"Code")
            flags = "abstract/native" if m[0] & 0x0500 else ""
            empty = "code_length 0" if len(code) >= 8 and struct.unpack_from(">I", code, 4)[0] == 0 else ""
            if flags or empty:
                refused.append(f"{case}: {e}: the rule admits it, Lifter.prepare refuses it ({flags or empty})")
    print("\n".join(refused) if refused else "none refused")
    print(f"stop cases checked: {checked}; entries refused: {len(refused)}")


if __name__ == "__main__":
    main()
