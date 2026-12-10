#!/usr/bin/env python3
"""P36's walker (architect, M5-mutdeep-f2 round 14), as round 18 keeps it (N77): round 14's walk14.py with one change, a store or a
directory it is asked to walk that is not there, or not a directory, is a stop (exit 2, "STOP: ..."), where walk14.py walked nothing
and said "equal" or "empty" (exit 0: a crash of a check's input that passed; found by round 18's crash table, probes18.sh n77).

  python3 walk14.py list STORE                 every entry: kind, path relative to STORE, SHA-256 of a regular file's bytes
  python3 walk14.py empty STORE                exit 0 when STORE holds no entry at all, its root included; else 1
  python3 walk14.py gate-memo STORE NAMES      exit 0 when every entry is the gate's own memo of the steps named in the file
                                               NAMES (one per line): the directories gate, gate/<aa> and gate/cost; regular
                                               files gate/<aa>/<key> (key: 64 lower-case hex, <aa> its first two) whose bytes
                                               are one line, a name of NAMES (memo_record); and regular files gate/cost/<h>
                                               (h: the first 16 hex of the SHA-256 of a name of NAMES) whose bytes are one
                                               line, a decimal number (cost_record); else 1
  python3 walk14.py same STORE_A STORE_B       exit 0 when the two walks are equal (kinds, paths, bytes); else 1
  python3 walk14.py layout DIR [EXCEPT...]     exit 0 when no directory under DIR (outside the EXCEPT directories) holds an
                                               entry in a store's layout: <aa>/<aa followed by exactly
                                               KEY_HEX - 2 lower-case hex> (a file, MemoCache's and the gate memo's, or a
                                               directory, CompileCache's); else 1. A git loose object (<aa>/<38 hex>) is not
                                               in it
Links are never followed; an entry that is neither a directory nor a regular file is listed by its kind. Nothing is
excluded by a name of a sub-store: every check reads the whole walk.
"""
import hashlib, os, re, stat, sys

# The stores' key: the code's own constants, as P36 measures them by calling the code (Layout14.java) and the gate's memo_key:
# MemoCache.entry = <aa>/<CacheKey.hex>, a SHA-256 in lower-case hex; CompileCache.entry = compile/<aa>/<Compilers.sha256>; memo.sh's
# memo_path = gate/<aa>/<memo_key>, `sha256sum | cut -c1-64`. 64 hex digits in each.
KEY_HEX = 64
KEY = re.compile(r"^[0-9a-f]{%d}$" % KEY_HEX)
AA = re.compile(r"^[0-9a-f]{2}$")


class Stop(Exception):
    pass


def walk(root):
    if not os.path.isdir(root) or os.path.islink(root):
        raise Stop("the store %s is not a directory" % root)
    out = []
    for d, dirs, files in os.walk(root, followlinks=False):
        for n in sorted(dirs + files):
            p = os.path.join(d, n)
            rel = os.path.relpath(p, root)
            st = os.lstat(p)
            if stat.S_ISDIR(st.st_mode):
                out.append(("dir", rel, ""))
            elif stat.S_ISREG(st.st_mode):
                with open(p, "rb") as f:
                    out.append(("file", rel, hashlib.sha256(f.read()).hexdigest()))
            else:
                out.append(("other:" + oct(stat.S_IFMT(st.st_mode)), rel, ""))
        dirs[:] = [x for x in dirs if not os.path.islink(os.path.join(d, x))]
    return sorted(set(out), key=lambda e: e[1])


def show(entries):
    for k, rel, h in entries:
        print("   %-12s %s %s" % (k, rel, h[:16]))


def main(a):
    try:
        return run(a)
    except Stop as e:
        print("STOP: " + str(e))
        return 2


def run(a):
    if len(a) < 2:
        print(__doc__, file=sys.stderr)
        return 2
    mode = a[0]
    if mode == "list":
        show(walk(a[1]))
        return 0
    if mode == "empty":
        e = walk(a[1])
        show(e)
        return 0 if not e else 1
    if mode == "gate-memo":
        names = set(open(a[2], encoding="utf-8").read().splitlines())
        costs = {hashlib.sha256(n.encode("utf-8")).hexdigest()[:16] for n in names}
        bad = []
        for k, rel, h in walk(a[1]):
            parts = rel.split("/")
            ok = False
            if k == "dir":
                ok = rel in ("gate", "gate/cost") or (len(parts) == 2 and parts[0] == "gate" and AA.match(parts[1]))
            elif k == "file" and len(parts) == 3 and parts[:2] == ["gate", "cost"] and parts[2] in costs:
                data = open(os.path.join(a[1], rel), "rb").read()
                ok = re.match(rb"^[0-9]+\n$", data) is not None
            elif k == "file" and len(parts) == 3 and parts[0] == "gate" and KEY.match(parts[2]) and parts[1] == parts[2][:2]:
                data = open(os.path.join(a[1], rel), "rb").read()
                ok = data.endswith(b"\n") and data.count(b"\n") == 1 and data[:-1].decode("utf-8", "replace") in names
            if not ok:
                bad.append((k, rel, h))
        show(bad)
        return 0 if not bad else 1
    if mode == "same":
        x, y = walk(a[1]), walk(a[2])
        only_x = [e for e in x if e not in y]
        only_y = [e for e in y if e not in x]
        if only_x:
            print("  only in the first:")
            show(only_x)
        if only_y:
            print("  only in the second:")
            show(only_y)
        return 0 if not only_x and not only_y else 1
    if mode == "layout":
        if not os.path.isdir(a[1]):
            raise Stop("the directory %s is not there" % a[1])
        skip = [os.path.realpath(p) for p in a[2:]]
        found = []
        for d, dirs, files in os.walk(a[1], followlinks=False):
            if any(os.path.realpath(d) == s or os.path.realpath(d).startswith(s + "/") for s in skip):
                dirs[:] = []
                continue
            n = os.path.basename(d)
            if AA.match(n):
                for x in dirs + files:
                    if re.match("^" + n + "[0-9a-f]{%d}$" % (KEY_HEX - 2), x):
                        found.append(("entry", os.path.relpath(os.path.join(d, x), a[1]), ""))
        show(found)
        return 0 if not found else 1
    print(__doc__, file=sys.stderr)
    return 2


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
