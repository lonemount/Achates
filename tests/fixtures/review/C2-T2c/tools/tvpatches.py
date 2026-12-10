#!/usr/bin/env python3
"""The reviewer's check of C2-T2c, gate part (python3 and git only): each `lean-patch` entry of mutation/catalog.toml (component
`tvcheck`, C2-F1) has the patch the review read, and nothing else is in its directory (not product code).

 1. Entries and patches: every lean-patch entry has mutation/patches/tvcheck/<id>.patch; the directory holds nothing else.
 2. Shape (docs/mutation.md, "The `tvcheck` component"): a `git diff` with a/ and b/ paths that changes existing `.lean` files under
    lean/AchatesProof/TvCheck/ and adds, removes, renames or re-modes none; no binary part.
 3. Strict apply: the patch applies (`git apply --check`, no fuzz) to a copy of the files it names, outside any repository.
 4. The lines it changes are the ones the reviewer read: the SHA-256 of its `+` and `-` lines (file headers left out) is the entry's
    pin in expected/changed-lines.sha256, and its files and line counts are expected/patches.tsv's. A context-only refresh passes; a
    patch whose changed lines differ fails until the reviewer has read it against the entry again and re-pinned it. An entry with
    no pin fails: its patch has not been approved (docs/reviews/C2-T2c.md names each such entry and why).
 --pin prints the two pin lines of every patch (the reviewer's tool for a re-pin; it writes nothing).

usage: tvpatches.py <root> <set dir>          exit 0 when every check passes
       tvpatches.py --pin <root>
       tvpatches.py --ids <root>              the ids of the catalog's lean-patch entries, one per line (run.sh --deep)
"""
import hashlib
import os
import re
import shutil
import subprocess
import sys
import tempfile

SOURCE = "lean/AchatesProof/TvCheck/"
HEADER = re.compile(r"^diff --git a/(\S+) b/(\S+)$")
FORBIDDEN = ("new file mode", "deleted file mode", "old mode", "new mode", "rename from", "rename to", "copy from", "copy to",
             "similarity index", "GIT binary patch", "Binary files")
fails = 0


def fail(msg):
    global fails
    fails += 1
    print("FAIL " + msg)


def catalog_entries(path):
    """The [[mutant]] tables of the catalog as dicts (single-line string values, which is all a lean-patch entry has)."""
    entries, cur = [], None
    for line in open(path, encoding="utf-8").read().split("\n"):
        line = line.strip()
        if line == "[[mutant]]":
            cur = {}
            entries.append(cur)
        elif cur is not None and "=" in line and not line.startswith("#"):
            key, _, value = line.partition("=")
            value = value.strip()
            if value.startswith('"') and not value.startswith('"""'):
                cur[key.strip()] = value[1:value.rfind('"')]
    return entries


def read(path):
    """(files, changed lines, added, removed, problems) of a patch."""
    files, changed, added, removed, problems = [], [], 0, 0, []
    for line in open(path, encoding="utf-8").read().split("\n"):
        m = HEADER.match(line)
        if line.startswith("diff --git") and not m:
            problems.append("a header that is not `diff --git a/<path> b/<path>`: " + line[:120])
        if m:
            if m.group(1) != m.group(2):
                problems.append(f"the header names two paths: {m.group(1)} and {m.group(2)}")
            files.append(m.group(1))
        if any(line.startswith(word) for word in FORBIDDEN):
            problems.append("a line no patch of the kind has: " + line[:120])
        if line.startswith("+++ ") or line.startswith("--- "):
            if line[4:] not in ("a/" + (files[-1] if files else ""), "b/" + (files[-1] if files else "")):
                problems.append("a file header that is not the diff's path: " + line[:120])
            continue
        if line.startswith("+"):
            added += 1
            changed.append(line)
        elif line.startswith("-"):
            removed += 1
            changed.append(line)
    if not files:
        problems.append("no `diff --git` header")
    if len(set(files)) != len(files):
        problems.append("a file named twice")
    return files, changed, added, removed, problems


def digest(changed):
    return hashlib.sha256("".join(line + "\n" for line in changed).encode("utf-8")).hexdigest()


def pins(path, split):
    out = {}
    if os.path.isfile(path):
        for line in open(path, encoding="utf-8"):
            line = line.rstrip("\n")
            if line and not line.startswith("#"):
                key, value = split(line)
                if key in out:
                    fail(f"{path}: {key} pinned twice")
                out[key] = value
    return out


def main():
    if sys.argv[1] == "--pin":
        root = os.path.abspath(sys.argv[2])
        d = os.path.join(root, "mutation/patches/tvcheck")
        for name in sorted(os.listdir(d)):
            files, changed, added, removed, _ = read(os.path.join(d, name))
            print(f"{digest(changed)}  {name[:-6]}")
            print(f"{name[:-6]}\t{','.join(f[len(SOURCE):] for f in files)}\t{added}\t{removed}")
        return 0
    if sys.argv[1] == "--ids":
        for e in catalog_entries(os.path.join(sys.argv[2], "mutation/catalog.toml")):
            if e.get("kind") == "lean-patch":
                print(e["id"])
        return 0
    root, setdir = os.path.abspath(sys.argv[1]), os.path.abspath(sys.argv[2])
    ids = [e["id"] for e in catalog_entries(os.path.join(root, "mutation/catalog.toml")) if e.get("kind") == "lean-patch"]
    if not ids:
        fail("the catalog holds no lean-patch entry")
    d = os.path.join(root, "mutation/patches/tvcheck")
    present = sorted(os.listdir(d)) if os.path.isdir(d) else []
    for i in ids:
        if i + ".patch" not in present:
            fail("no patch for the lean-patch entry " + i)
    for name in present:
        if not name.endswith(".patch") or name[:-6] not in ids or not os.path.isfile(os.path.join(d, name)) or os.path.islink(os.path.join(d, name)):
            fail("mutation/patches/tvcheck holds something that is no lean-patch entry's patch: " + name)
    hashes = pins(os.path.join(setdir, "expected/changed-lines.sha256"), lambda line: tuple(reversed(line.split("  ", 1))))
    shapes = pins(os.path.join(setdir, "expected/patches.tsv"), lambda line: (line.split("\t", 1)[0], line.split("\t", 1)[1]))
    for key in sorted((set(hashes) | set(shapes)) - set(ids)):
        fail(f"a pin of {key}, which is no lean-patch entry of the catalog")
    ok = 0
    with tempfile.TemporaryDirectory() as tmp:
        for i in ids:
            p = os.path.join(d, i + ".patch")
            if not os.path.isfile(p):
                continue
            before = fails
            files, changed, added, removed, problems = read(p)
            for problem in problems:
                fail(f"{i}: {problem}")
            for f in files:
                if not f.startswith(SOURCE) or not f.endswith(".lean") or ".." in f.split("/"):
                    fail(f"{i}: changes {f}, which is no .lean file under {SOURCE}")
                elif not os.path.isfile(os.path.join(root, f)) or os.path.islink(os.path.join(root, f)):
                    fail(f"{i}: changes {f}, which is no file of the tree")
            if fails == before:
                copy = os.path.join(tmp, i)
                for f in files:
                    os.makedirs(os.path.dirname(os.path.join(copy, f)), exist_ok=True)
                    shutil.copyfile(os.path.join(root, f), os.path.join(copy, f))
                r = subprocess.run(["git", "-C", copy, "apply", "--check", "-p1", p], env=dict(os.environ, GIT_CEILING_DIRECTORIES=tmp),
                                   capture_output=True, text=True)
                if r.returncode != 0:
                    fail(f"{i}: does not apply to the tree: {(r.stderr.strip().splitlines() or ['(no message)'])[0][:200]}")
            if i not in hashes or i not in shapes:
                fail(f"{i}: no pin in expected/changed-lines.sha256 and expected/patches.tsv: the patch is not approved (docs/reviews/C2-T2c.md)")
            else:
                if digest(changed) != hashes[i]:
                    fail(f"{i}: its changed lines are not the pinned ones ({digest(changed)[:12]}…, pinned {hashes[i][:12]}…): read it against "
                         f"the entry's `bug` again, run the witnesses (run.sh --deep), then re-pin (tvpatches.py --pin)")
                shape = f"{','.join(f[len(SOURCE):] for f in files)}\t{added}\t{removed}"
                if shape != shapes[i]:
                    fail(f"{i}: its files and line counts are `{shape}`, pinned `{shapes[i]}`")
            if fails == before:
                ok += 1
    print(f"tvpatches: {len(ids)} lean-patch entries, {len(present)} files in mutation/patches/tvcheck, {ok} patches as pinned; {fails} failure(s)")
    return 1 if fails else 0


if __name__ == "__main__":
    sys.exit(main())
