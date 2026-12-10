#!/usr/bin/env python3
"""The block port of decision "M6-G4-merge" (plan/M6-tasks.md, M6-G4, "M6-G4 · merged by replay", "The port").

A file with merge=union in .gitattributes (docs/decisions.md, tests/fixtures/CATALOG.md, docs/runs/*.md) is not ported by
`git apply --3way`: its 3-way fallback merges by union, which interleaves M6-G4's entries line by line with the entries that
main inserted at the same place (measured on docs/decisions.md: "M6-G4, the design" landed inside "M6-G3, the design", and
four lines were lost). M6-G4's change to each such file is a set of pure insertions, so this port is exact: each hunk's added
lines go whole before its trailing context in main's file (that context found exactly once), or after main's last line for a
hunk at the end of the file.

Usage, at the top of the replay's worktree:  python3 docs/notes/m6-g4-merge/block-port.py <file> [<source> [<base>]]
  <source> defaults to M6-G4 and <base> to afb69cb3e. The file is written in place from main's bytes; then `git add <file>`.
Exit 0 and one line per hunk on success. Exit 1, with nothing written, if the file is not main's when it starts, if a hunk
removes a line, holds two runs of added lines, or has a trailing context that main's file holds other than once, or if the
result's lines are not main's lines plus the source's added lines.
"""
import collections
import subprocess
import sys


def git(*args):
    return subprocess.run(["git", *args], capture_output=True, text=True, check=True).stdout


def main():
    if not 2 <= len(sys.argv) <= 4:
        sys.exit(__doc__)
    path = sys.argv[1]
    source = sys.argv[2] if len(sys.argv) > 2 else "M6-G4"
    base = sys.argv[3] if len(sys.argv) > 3 else "afb69cb3e"
    text = git("show", f"main:{path}")
    with open(path) as f:
        if f.read() != text:
            sys.exit(f"{path}: the file is not main's; the block port is the step's first edit of it")
    lines = text.split("\n")
    hunks, hunk = [], None
    for line in git("diff", "-U3", base, source, "--", path).split("\n"):
        if line.startswith("@@"):
            hunk = {"added": [], "after": []}
            hunks.append(hunk)
        elif hunk is not None and line[:1] in (" ", "+", "-") and not line.startswith(("+++", "---")):
            if line[0] == "-":
                sys.exit(f"{path}: hunk {len(hunks)} removes a line; not a pure insertion")
            if line[0] == "+":
                if hunk["after"]:
                    sys.exit(f"{path}: hunk {len(hunks)} has two runs of added lines")
                hunk["added"].append(line[1:])
            elif hunk["added"]:
                hunk["after"].append(line[1:])
    out = lines[:]
    report = []
    for n, h in enumerate(hunks, 1):
        after = h["after"]
        if not after:
            at = len(out) - 1 if out and out[-1] == "" else len(out)
            where = "after main's last line"
        else:
            hits = [i for i in range(len(out) - len(after) + 1) if out[i:i + len(after)] == after]
            if len(hits) != 1:
                sys.exit(f"{path}: hunk {n}'s trailing context ({after[0][:60]!r}) is in main's file {len(hits)} times")
            at = hits[0]
            where = f"before main's line {at + 1 - sum(len(x['added']) for x in hunks[:n - 1])}: {after[0][:60]!r}"
        out[at:at] = h["added"]
        report.append(f"{path}: hunk {n}, {len(h['added'])} lines, {where}")
    added = collections.Counter(x for h in hunks for x in h["added"])
    if collections.Counter(out) != collections.Counter(lines) + added:
        sys.exit(f"{path}: the result's lines are not main's lines plus the source's added lines")
    with open(path, "w") as f:
        f.write("\n".join(out))
    print("\n".join(report))


if __name__ == "__main__":
    main()
