#!/usr/bin/env python3
"""n29/f41: an independent count of NativeDomain's grants (mutation/NativeDomain.java:76-87, `reads`), by its rule:
for / and every directory whose real path is a proper ancestor of a denied path, each entry (sorted) is
  - withheld when its real path lies at or beneath a denied path,
  - entered (not counted) when it is a directory whose real path is an ancestor of a denied path,
  - a read grant otherwise (counted only when an O_PATH open of it succeeds).
`real` is NativeDomain.real: the longest existing (lstat) prefix, then toRealPath of it (a dangling or looping link there
raises, which is the helper's stop), then the missing names appended.
Prints the counts and each directory's entry names, one line per directory, so a reader sees what the host decides.
  python3 domain_count.py DENIED [DENIED...]"""
import os, sys

def real(path):
    path = os.path.abspath(path); existing = path; missing = []
    while not os.path.lexists(existing):
        parent = os.path.dirname(existing)
        if parent == existing: raise OSError("no existing path ancestor: " + path)
        missing.insert(0, os.path.basename(existing)); existing = parent
    result = os.path.realpath(existing, strict=True)   # Java's toRealPath follows links and fails on a dangling one
    for part in missing: result = os.path.join(result, part)
    return result

def beneath(path, root):
    return path == root or path.startswith(root.rstrip("/") + "/")

def count(denied):
    denied = [real(d) for d in denied]
    counts = {"read": 0, "withheld": 0}; visited = set(); listing = []
    def reads(directory):
        canonical = real(directory)
        if canonical in visited: return
        visited.add(canonical)
        names = sorted(os.listdir(directory))
        listing.append((directory, names))
        for name in names:
            path = os.path.join(directory, name); target = real(path)
            if any(beneath(target, d) for d in denied): counts["withheld"] += 1; continue
            if any(beneath(d, target) for d in denied):
                if os.path.isdir(target): reads(target)
            else:
                try:
                    fd = os.open(path, os.O_PATH | os.O_CLOEXEC); os.close(fd); counts["read"] += 1
                except OSError:
                    pass
    reads("/")
    return counts, listing

if __name__ == "__main__":
    try:
        counts, listing = count(sys.argv[1:])
    except OSError as e:
        print("independent count stops as the helper would: " + repr(e)); sys.exit(2)
    print("independent count\tread=%d\twithheld=%d" % (counts["read"], counts["withheld"]))
    for directory, names in listing:
        print("listed\t%s\t%d entries\t%s" % (directory, len(names), " ".join(names)))
