#!/usr/bin/env python3
"""near7.py <expected/near.txt> <dir>

M6-F7 review: the product's records of the near misses against expected/near.txt (written from the texts). <dir> holds what run.sh
wrote: <run>.man.json for the runs `new`, `field` and `link` (one `achates extract --closure` and one `achates check` each), and for each
`stop` line, stop-<n>.exit and stop-<n>.out (the exit code and the output of `achates extract` on that entry alone, n counting the stop
lines from 1). A stop is exit 2 with the message naming the entry and saying that its class cannot be linked (docs/ir-spec.md L12: the
tool stops with the method's id). Prints `ok   ...`/`FAIL ...`; exit 1 on a FAIL.
"""
import json, os, sys


def reasons(m):
    return ",".join(r["code"] + (":" + r["detail"] if r.get("detail") else "") + ("@%d" % r["at"] if "at" in r else "")
                    for r in m.get("reasons", []))


def main(argv):
    pins, d = argv[0], argv[1]
    want, stops = {}, []
    for l in open(pins).read().split("\n"):
        if not l or l.startswith("#"):
            continue
        run, mid, status, rs, assumes = l.split("\t")
        if run == "stop":
            stops.append((mid, rs))
        else:
            want.setdefault(run, {})[mid] = (status, rs, assumes)
    fails = 0
    for run in ("new", "field", "link"):
        man = json.load(open(os.path.join(d, run + ".man.json")))
        got = {m["id"]: (m["status"], reasons(m), ",".join(m.get("assumes", []))) for m in man["methods"]}
        if set(got) != set(want[run]):
            print("FAIL %s: the manifest's entries %s, the pins' %s" % (run, sorted(set(got) ^ set(want[run])), len(want[run]))); fails += 1
        for mid, w in want[run].items():
            if got.get(mid) != w:
                print("FAIL %s: %s is %r, pinned %r" % (run, mid, got.get(mid), w)); fails += 1
    for i, (mid, msg) in enumerate(stops, 1):
        rc = open(os.path.join(d, "stop-%d.exit" % i)).read().strip()
        out = open(os.path.join(d, "stop-%d.out" % i)).read()
        if rc != "2" or ("achates extract: %s: %s on this JVM" % (mid, msg)) not in out:
            print("FAIL stop %s: exit %s, %r" % (mid, rc, out[-300:])); fails += 1
    n = sum(len(v) for v in want.values())
    acc = sum(1 for v in want.values() for s in v.values() if s[0] == "ACCEPTED")
    if fails == 0:
        print("ok   the near misses as pinned: %d records (%d accepted, %d refused at the instruction) and %d runs stopped" % (n, acc, n - acc, len(stops)))
    return 1 if fails else 0


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
