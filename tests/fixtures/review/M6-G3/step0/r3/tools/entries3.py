#!/usr/bin/env python3
"""M6-G3 step 0, round 3, Q19: SF1's entry rule as the note's round 3 writes it, read from the class files as a .rawclass listing gives
them (round 2's entries.py reader, not ASM).

Usage: entries3.py <cases dir>...
For each stop case and each entry <cls>#<name><desc>: the class is a file of the case's class path (a block of the listing), and that
block declares the method by the id's name and descriptor (entries holding exactly their standard modified UTF-8, a `utf8 "<string>"`
item), with code: access without ACC_ABSTRACT (0x0400) and ACC_NATIVE (0x0100), exactly one attribute whose name entry is b"Code", and
that attribute's payload u2 max_stack, u2 max_locals, u4 code_length with code_length from 1 to 65,535.
Where the class declares the method more than once (CF2), the rule is read two ways: some copy satisfies it (ANY), or every copy does
(ALL); a case where the two differ is printed.
"""
import os
import struct
import sys

sys.dont_write_bytecode = True
sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "..", "r2", "tools"))
from entries import methods, mutf8  # noqa: E402


def ok(m):
    acc, _, _, attrs = m
    if acc & 0x0500:
        return False, "abstract or native"
    codes = [p for a, p in attrs if a == b"Code"]
    if len(codes) != 1:
        return False, f"{len(codes)} Code attributes"
    p = codes[0]
    if len(p) < 8:
        return False, "Code payload shorter than its header"
    (n,) = struct.unpack_from(">I", p, 4)
    if not 1 <= n <= 65535:
        return False, f"code_length {n}"
    return True, ""


def main():
    refused, admitted, ambiguous, checked = [], [], [], 0
    for d in sys.argv[1:]:
        for case in sorted(os.listdir(d)):
            kv = dict(l.split("=", 1) for l in open(os.path.join(d, case, "case.txt")).read().splitlines())
            if kv["kind"] != "stop":
                continue
            checked += 1
            why = []
            anyok_all, allok_all = True, True
            for e in kv["entries"].split(","):
                cls, rest = e.split("#", 1)
                name, desc = rest[:rest.index("(")], rest[rest.index("("):]
                p = os.path.join(d, case, "cp", cls.replace(".", "/") + ".class")
                if not os.path.isfile(p):
                    anyok_all = allok_all = False; why.append(f"{e}: no class {cls} in the listing"); continue
                ms = [m for m in methods(p) if m[1] == mutf8(name) and m[2] == mutf8(desc)]
                if not ms:
                    anyok_all = allok_all = False; why.append(f"{e}: no method of that name and descriptor"); continue
                res = [ok(m) for m in ms]
                anyok = any(r[0] for r in res)
                allok = all(r[0] for r in res)
                anyok_all &= anyok
                allok_all &= allok
                why.append(f"{e}: " + "; ".join(r[1] or "ok" for r in res))
            line = f"{case}: {' | '.join(why)}"
            if anyok_all != allok_all:
                ambiguous.append(f"{line}  [ANY admits, ALL refuses]")
            (admitted if anyok_all else refused).append(line)
    print("-- refused (ANY reading):"); print("\n".join(refused) or "none")
    print("-- the two readings differ:"); print("\n".join(ambiguous) or "none")
    print(f"stop cases checked: {checked}; admitted {len(admitted)}; refused {len(refused)}; ANY/ALL differ {len(ambiguous)}")


if __name__ == "__main__":
    main()
