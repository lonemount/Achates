#!/usr/bin/env python3
"""M6-G3 step 0, round 3, Q21 (reviewer): read every mutant that review/M5-T1-f2's probe counts as "stopped under another rule than the
second reading's first", on the control and with UD1 (m5t1f2.sh writes <run>/probe.txt and <run>/other/<n>.class).

For each: the second reading's (Reader2's) first rule and entry; whether that CONSTANT_Utf8 entry is cut inside a character by ASM
9.10.1's readUtf rule (a lead 0xxxxxxx takes one byte, 110xxxxx two, any other three; a character whose bytes run past the entry's end);
and the product's message, by kind. Then, matching mutants by their name (the probe's mutants are seeded): the ones that left the count
with UD1 (each must be a cut CF1 entry), the ones still in it (none may be one), and any that joined it (a finding).
Usage: cut.py <control run dir> <UD1 run dir>
"""
import os
import re
import struct
import sys
from collections import Counter

NOTE = re.compile(r"^note mutation #(\d+) (.*): the second reading's first is Verdict\[kind=(\w+), detail=(.*?)\], the product stops: (.*)$")


def utf_entry(b, want):
    at, i = 10, 1
    (count,) = struct.unpack_from(">H", b, 8)
    while i < count:
        tag = b[at]; at += 1
        if tag == 1:
            (n,) = struct.unpack_from(">H", b, at); at += 2
            if i == want:
                return b[at:at + n]
            at += n
        elif tag in (3, 4, 9, 10, 11, 12, 17, 18):
            at += 4
        elif tag in (5, 6):
            at += 8; i += 1
        elif tag in (7, 8, 16, 19, 20):
            at += 2
        elif tag == 15:
            at += 3
        else:
            return None
        i += 1
    return None


def cut(e):
    pos = 0
    while pos < len(e):
        lead = e[pos]
        n = 1 if lead & 0x80 == 0 else 2 if lead & 0xE0 == 0xC0 else 3
        if pos + n > len(e):
            return True
        pos += n
    return False


def kind_of(msg):
    if "a structure is cut short" in msg:
        return "cut short"
    m = re.search(r"\b(CF[0-9]):", msg)
    if m:
        return m.group(1)
    return re.sub(r"[0-9]+", "N", msg.split(": ", 1)[-1])[:60]


def read(run):
    out = {}
    for line in open(os.path.join(run, "probe.txt"), errors="replace"):
        m = NOTE.match(line.rstrip("\n"))
        if not m:
            continue
        n, what, rule, detail, msg = m.groups()
        b = open(os.path.join(run, "other", n + ".class"), "rb").read()
        c = None
        if rule == "CF1":
            mi = re.search(r"#(\d+)", detail)
            e = utf_entry(b, int(mi.group(1))) if mi else None
            c = None if e is None else cut(e)
        out[what] = (rule, detail, c, kind_of(msg), msg)
    return out


def main():
    ctl, ud1 = read(sys.argv[1]), read(sys.argv[2])
    for name, d in (("control", ctl), ("UD1", ud1)):
        tally = Counter((r, {True: "cut entry", False: "not cut", None: "-"}[c], k) for r, _, c, k, _ in d.values())
        print(f"{name}: {len(d)} mutants stopped under another rule")
        for key, n in sorted(tally.items()):
            print(f"   {n:5d}  second reading {key[0]}, {key[1]}, product: {key[2]}")
    left = [w for w in ctl if w not in ud1]
    still = [w for w in ctl if w in ud1]
    joined = [w for w in ud1 if w not in ctl]
    bad_left = [w for w in left if not (ctl[w][0] == "CF1" and ctl[w][2] is True)]
    cut_still = [w for w in still if ud1[w][0] == "CF1" and ud1[w][2] is True]
    print(f"left the count with UD1: {len(left)}; of them not a cut CF1 entry: {len(bad_left)}")
    for w in bad_left[:20]:
        print(f"   LEFT-NOT-CUT {w}: {ctl[w]}")
    print(f"still in the count: {len(still)}; of them a cut CF1 entry: {len(cut_still)}")
    for w in cut_still[:20]:
        print(f"   STILL-CUT {w}: {ud1[w]}")
    print(f"joined the count with UD1: {len(joined)}")
    for w in joined[:20]:
        print(f"   JOINED {w}: {ud1[w]}")
    moved_msgs = Counter(ctl[w][3] for w in left)
    print(f"the product's message on the control for those that left: {dict(moved_msgs)}")
    print("verdict: " + ("each mutant that left is a cut CF1 entry, none still in it is one, none joined"
                         if not bad_left and not cut_still and not joined else "FINDING (above)"))


if __name__ == "__main__":
    main()
