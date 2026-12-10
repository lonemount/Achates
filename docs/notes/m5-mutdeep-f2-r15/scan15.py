#!/usr/bin/env python3
"""P41's scan (architect, M5-mutdeep-f2 round 15): round 14's exact layout scan of /tmp, counted only for entries made since the check
started (F32), with "since" decided by a listing taken at the start and compared, by path, device and inode: never by a file's times.

  python3 scan15.py start DIR OUT        list DIR's whole tree into OUT: one line per entry, <device> <inode> <kind> <path below DIR>;
                                         links are not followed; a directory that cannot be listed is a line "unlisted <path>"
  python3 scan15.py new DIR START        the entries in a store's exact layout (round 14's item 4 (a): <aa>/<aa followed by 62 lower-case
                                         hex>, a file or a directory) whose (path, device, inode) is not in START: exit 0 when none; 2
                                         (inconclusive: a process beside the check may have made it) when any, each named; the entries
                                         in START are never judged, whatever they hold
  python3 scan15.py since DIR START      every entry whose (path, device, inode) is not in START, any kind: exit 0 when none, 1 when any
                                         (a probe's own check that it left nothing)
  python3 scan15.py writer DIR MODE      another process beside a check, until it is killed: every 50 ms, beneath DIR, MODE "store" makes
                                         an entry in a store's layout (and a stale <key>.<pid> beside it, N67), MODE "plain" a plain file
"""
import os, re, stat, sys, time

KEY_HEX = 64
AA = re.compile(r"^[0-9a-f]{2}$")


def listing(top):
    out, unlisted = {}, []

    def err(e):
        unlisted.append(os.path.relpath(e.filename, top) if getattr(e, "filename", None) else "?")

    for d, dirs, files in os.walk(top, onerror=err, followlinks=False):
        for n in dirs + files:
            p = os.path.join(d, n)
            try:
                st = os.lstat(p)
            except OSError:
                continue
            kind = "dir" if stat.S_ISDIR(st.st_mode) else "file" if stat.S_ISREG(st.st_mode) else "other"
            out[os.path.relpath(p, top)] = (st.st_dev, st.st_ino, kind)
    return out, unlisted


def read(path):
    out = {}
    for line in open(path, encoding="utf-8", errors="surrogateescape"):
        line = line.rstrip("\n")
        if line.startswith("unlisted "):
            continue
        dev, ino, kind, rel = line.split(" ", 3)
        out[rel] = (int(dev), int(ino), kind)
    return out


def layout(rel):
    parts = rel.split("/")
    return len(parts) >= 2 and AA.match(parts[-2]) is not None and re.match("^" + parts[-2] + "[0-9a-f]{%d}$" % (KEY_HEX - 2), parts[-1]) is not None


def main(a):
    mode = a[0]
    if mode == "start":
        now, unlisted = listing(a[1])
        with open(a[2], "w", encoding="utf-8", errors="surrogateescape") as f:
            for rel, (dev, ino, kind) in sorted(now.items()):
                f.write("%d %d %s %s\n" % (dev, ino, kind, rel))
            for u in unlisted:
                f.write("unlisted %s\n" % u)
        return 0
    if mode in ("new", "since"):
        before = read(a[2])
        now, unlisted = listing(a[1])
        new = sorted(rel for rel, v in now.items() if before.get(rel) != v)
        if mode == "new":
            new = [rel for rel in new if layout(rel)]
            for rel in new:
                print("new entry in a store's layout   %s" % rel)
            for u in unlisted:
                print("unlisted (not judged)   %s" % u)
            return 2 if new else 0
        for rel in new:
            print("new   %s %s" % (now[rel][2], rel))
        return 1 if new else 0
    if mode == "writer":
        top, kind = a[1], a[2]
        n = 0
        while True:
            n += 1
            key = "%064x" % (os.getpid() * 1000003 + n)
            d = os.path.join(top, key[:2])
            os.makedirs(d, exist_ok=True)
            p = os.path.join(d, key) if kind == "store" else os.path.join(top, "plain-%d" % n)
            with open(p + ".tmp", "w") as f:
                f.write("written beside the check\n")
            if kind == "store":
                with open(p + "." + str(os.getpid()), "w") as f:   # a stale <key>.<pid> (N67)
                    f.write("x\n")
            os.rename(p + ".tmp", p)
            time.sleep(0.05)
    print(__doc__, file=sys.stderr)
    return 2


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
