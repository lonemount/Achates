#!/usr/bin/env python3
"""rest.py <patch> <file name> <out patch>

M12-S4 review (not product code). Writes the patch less every file part whose path ends with <file name> (a part starts at a
`diff --git` line). Prints the paths of the parts kept, one a line; writes no file and prints nothing when no part is left.
"""
import re
import sys


def main():
    patch, name, out = sys.argv[1:4]
    parts, cur = [], None
    for line in open(patch, encoding="utf-8").read().split("\n"):
        m = re.match(r"^diff --git a/(\S+) b/(\S+)$", line)
        if m:
            cur = [m.group(2), []]
            parts.append(cur)
        if cur is not None:
            cur[1].append(line)
    if not parts:
        print("rest.py: no `diff --git` part in " + patch, file=sys.stderr)
        return 2
    kept = [p for p in parts if not p[0].endswith("/" + name)]
    if len(kept) == len(parts):
        print("rest.py: no part of " + patch + " changes " + name, file=sys.stderr)
        return 2
    if kept:
        with open(out, "w", encoding="utf-8") as f:
            f.write("\n".join("\n".join(p[1]).rstrip("\n") + "\n" for p in kept))
        for p in kept:
            print(p[0])
    return 0


if __name__ == "__main__":
    sys.exit(main())
