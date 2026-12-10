#!/usr/bin/env python3
"""P49's grouping of a trace by kind (architect, M5-mutdeep-f2 round 18; decision "M5-mutdeep-f2, round 18's form", item 3 (a), (b)).

  python3 kinds18.py --record FILE --co WORKTREE [--a LIB] [--b LIB]... [--scratch DIR] [--copy DIR]... [--root DIR]... [--declared FILE]...
                     [--own DIR]... [--jdk DIR] [--toolchain DIR] [--shared DIR] [--mask NAME=PATH]... [--full] [--limit N]

Reads a record of opens18.py and prints, by kind, every path the command opened for reading or writing with success (an open the kernel
refused is counted apart, and an attempt on source text is red whether it succeeded or not), then one line "kinds: <kind> <count> ...",
one line "source-text: <opened> opened, <attempted> attempted" and one "programs: ...". Exit 0; 1 when source text of the worktree
was opened or attempted. A path's kind is the first of these that fits:
  A-jars          beneath --a (main's install's lib: what K (a), K (c) and the listing's nest reader read as main's)
  B-jars          beneath a --b (the branch's install's lib, or a planted lib)
  install         beneath the worktree's own install (frontend/cli/build/install), when it is neither --a nor a --b: the tool as run
  own-code        beneath a --own directory: the check's own program text and the probe's helpers (docs/notes/m5-mutdeep-f2-r*/,
                  tests/fixtures/review/M5-mutdeep-f2/)
  declared        a --declared file: the self-test's declarations (a bracketing declaration, a list of changed paths)
  git             a path with a .git component (the worktree's repository lives in the main checkout's .git/worktrees/)
  source-text     beneath the worktree (outside build/ and the above) and ending in .java, .kt, .lean, .toml or .md
  checkout-scripts beneath the worktree and under bin/, scripts/, or a Makefile, .sh or .gradle.kts file
  checkout-other  any other file beneath the worktree (outside build/)
  copy-source-text, copy-scripts, copy-git, copy-other   the same four, beneath a --copy (K0's copy of the tree)
  tree-source-text, tree-scripts, tree-other   the same, beneath a --root: the tree a line of the tool runs on (round 14's scratch root of
                  links into the checkout), read by the line inside its bracket, not by the check; decided on the path as given
  directories     an open of a directory (by O_DIRECTORY, or a path that is a directory when the record is read) or of a path handle
                  (O_PATH: a Landlock grant), whatever the path: no bytes of a file are read by it
  store           a path of a store's exact layout (<aa>/<64 hex>[.pid]) or a directory above one
  class-files     a .class file outside a jar (a plant, a compiled scratch)
  scratch         any other path beneath --scratch (outputs, the home, the temporary directory)
  shared-cache    beneath --shared (ACHATES_CACHE's store, S2: no check may touch it)
  tmp             beneath /tmp: a line's own temporary files (a conformance line's /tmp/achates-conformance-<op>-<x>, N68)
  jdk, toolchain, system   beneath --jdk (or the JVM's /tmp/hsperfdata_<user>), --toolchain, or /etc, /usr, /lib, /lib64, /proc, /sys,
                  /dev, /run, /var, /opt, /bin, /sbin
A path's kind is decided on its real path (a link's target) and the path is printed as the process gave it.
  other           anything else
Kinds jdk, toolchain and system are printed as counts unless --full. Paths are masked by --mask NAME=PATH (PATH to <NAME>). With
--limit N a kind with more than N paths prints its first N and the count of the rest (the probe's record; without it, every path).
"""
import os, re, sys

SOURCE = (".java", ".kt", ".lean", ".toml", ".md")
STORE = re.compile(r"(^|/)[0-9a-f]{2}/([0-9a-f]{64}(\.[0-9]+)?|\.tmp-[0-9]+\.part)$")   # an entry, a stale <key>.<pid>, or MemoCache's .part before its rename
STORE_DIR = re.compile(r"(^|/)(conformance|diff|evidence|compile|gate|extraction|[0-9a-f]{2})$")
SYSTEM = ("/etc", "/usr", "/lib", "/lib64", "/proc", "/sys", "/dev", "/run", "/var", "/opt", "/bin", "/sbin")


def under(path, root):
    return root and (path == root or path.startswith(root.rstrip("/") + "/"))


def tree_kind(path, root, names):
    rel = path[len(root.rstrip("/")) + 1:]
    base = os.path.basename(rel)
    if path.endswith(SOURCE):
        return names[0]
    if rel.startswith(("bin/", "scripts/", "ops/")) or base in ("Makefile",) or path.endswith((".sh", ".gradle.kts", ".kts", ".bat")):
        return names[1]
    return names[2]


CHECKOUT = ("source-text", "checkout-scripts", "checkout-other")
COPY = ("copy-source-text", "copy-scripts", "copy-other")
TREE = ("tree-source-text", "tree-scripts", "tree-other")


def main(argv):
    opts = {"--a": None, "--b": [], "--copy": [], "--root": [], "--declared": [], "--own": [], "--mask": [], "--scratch": None, "--co": None,
            "--jdk": "/opt/java/openjdk", "--toolchain": None, "--shared": None, "--record": None, "--limit": None}
    full = False
    i = 0
    while i < len(argv):
        o = argv[i]
        if o == "--full":
            full = True; i += 1; continue
        v = argv[i + 1]
        if isinstance(opts.get(o), list):
            opts[o].append(v)
        elif o in opts:
            opts[o] = v
        else:
            raise SystemExit("unknown option " + o)
        i += 2
    co = os.path.realpath(opts["--co"])
    install = os.path.join(co, "frontend/cli/build/install")
    build = os.path.join(co, "build")
    masks = [(n, p) for n, p in (m.split("=", 1) for m in opts["--mask"])]
    masks.sort(key=lambda m: -len(m[1]))

    def mask(p):
        for n, root in masks:
            if root and under(p, root):
                p = "<%s>%s" % (n, p[len(root.rstrip("/")):])
                break
        return p

    def kind(path, given, mode):
        if "+d" in mode or "+p" in mode or os.path.isdir(path):
            return "directories"
        for r in opts["--root"]:
            if under(given, r):
                return tree_kind(given, r, TREE)
        if under(path, opts["--a"]):
            return "A-jars"
        if any(under(path, b) for b in opts["--b"]):
            return "B-jars"
        if under(path, install):
            return "install"
        if any(under(path, d) for d in opts["--own"]):
            return "own-code"
        if path in opts["--declared"]:
            return "declared"
        if "/.git/" in path + "/" or path.endswith("/.git"):
            return "git" if not any(under(path, c) for c in opts["--copy"]) else "copy-git"
        for c in opts["--copy"]:
            if under(path, c):
                return tree_kind(path, c, COPY)
        if under(path, co) and not under(path, build):
            return tree_kind(path, co, CHECKOUT)
        if STORE.search(path):
            return "store"
        if path.endswith(".class"):
            return "class-files"
        if under(path, opts["--scratch"]) or under(path, build):
            return "store" if STORE_DIR.search(path) else "scratch"
        if under(path, opts["--shared"]):
            return "shared-cache"
        if under(path, opts["--jdk"]) or path.startswith("/tmp/hsperfdata_"):
            return "jdk"
        if path.startswith("/tmp/"):
            return "tmp"
        if under(path, opts["--toolchain"]):
            return "toolchain"
        if path.startswith(SYSTEM):
            return "system"
        return "other"

    by = {}
    refused = {}
    programs = []
    attempted_source = set()
    with open(opts["--record"]) as f:
        for line in f:
            parts = line.rstrip("\n").split("\t")
            if len(parts) < 7:
                continue
            pid, comm, call, mode, result, path, real = parts[:7]
            if call == "exec":
                programs.append(os.path.basename(path))
                continue
            k = kind(real or path, path, mode)   # a link's target decides, but beneath a --root the path as given
            if result == "ok":
                by.setdefault(k, {}).setdefault(path, set()).add(mode.split("+")[0])
            else:
                refused.setdefault(k, {}).setdefault(path, set()).add(result)
            if k == "source-text":
                attempted_source.add(path)
    opened_source = sorted(by.get("source-text", {}))
    for k in sorted(by):
        paths = by[k]
        if k in ("jdk", "toolchain", "system") and not full:
            print("%s: %d paths" % (k, len(paths)))
            continue
        print("%s: %d paths" % (k, len(paths)))
        limit = int(opts["--limit"]) if opts["--limit"] else len(paths)
        for i, p in enumerate(sorted(paths)):
            if i == limit:
                print("   ... and %d more (the probe's record is capped; run kinds18.py on the check's record without --limit for every path)" % (len(paths) - limit))
                break
            print("   %s %s" % ("/".join(sorted(paths[p])), mask(p)))
    for k in sorted(refused):
        n = len(refused[k])
        if k in ("source-text", "copy-source-text", "shared-cache") or full:
            print("refused, %s: %d paths" % (k, n))
            for p in sorted(refused[k]):
                print("   %s %s" % ("/".join(sorted(refused[k][p])), mask(p)))
        else:
            print("refused, %s: %d paths (the kernel refused each: a probe for a file that is not there, or a denied read)" % (k, n))
    print("kinds: " + " ".join("%s %d" % (k, len(by[k])) for k in sorted(by)))
    print("source-text: %d opened, %d attempted" % (len(opened_source), len(attempted_source)))
    seen = []
    for p in programs:
        if p not in seen:
            seen.append(p)
    print("programs: " + " ".join(seen))
    return 1 if attempted_source else 0


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
