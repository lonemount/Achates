#!/usr/bin/env python3
"""The twenty-first note's runner and store walk (docs/notes/m5-mutdeep-f2-wideclass.md).

  run.py run [--java-opts=<v>] <label> <tree> <store> <owner> -- <words...>
      Runs the words in <tree> with an environment built from nothing (the gate's JAVA_OPTS unless --java-opts gives
      them, an empty value leaving JAVA_OPTS out as E_D does; ACHATES_NO_REBUILD=1,
      ACHATES_CACHE=<store>, a private HOME and TMPDIR beneath <owner>), stdout and stderr into <owner>. Prints one line:
      label, exit, wall and CPU seconds (the children's user and system time).
  run.py walk <store> <file>
      Writes the store's walk (relative path, kind, size, SHA-256 of a file's bytes), sorted.
  run.py mask <owner> <tree> <store>
      Prints <owner>'s stdout and stderr with the tree's, the store's and the owner's places masked.
  run.py judge <ownerA> <treeA> <storeA> <ownerB> <treeB> <storeB>
      The note's Ш2 and Ш3 on one line of the family: exit 2 or an exit outside 0 to 2 is a stop; otherwise the exits and
      the masked stdout and stderr compared, B's against A's. Prints STOP, RED (with the first differing line) or PASS; and
      what round 13's letter (the exits alone) gives.
"""
import hashlib
import os
import resource
import subprocess
import sys
import time


SHORT_JVM = "-XX:TieredStopAtLevel=1 -XX:+UseSerialGC -XX:-UsePerfData"


def run(label, tree, store, owner, words, java_opts=SHORT_JVM):
    for d in ("home", "tmp"):
        os.makedirs(os.path.join(owner, d), exist_ok=True)
    env = {
        "PATH": "/opt/java/openjdk/bin:/usr/bin:/bin",
        "JAVA_HOME": "/opt/java/openjdk",
        "HOME": os.path.join(owner, "home"),
        "TMPDIR": os.path.join(owner, "tmp"),
        "ACHATES_CACHE": store,
        "ACHATES_NO_REBUILD": "1",
        "LANG": "C.UTF-8",
        "GIT_CEILING_DIRECTORIES": os.path.dirname(tree),
    }
    if java_opts:
        env["JAVA_OPTS"] = java_opts
    before = resource.getrusage(resource.RUSAGE_CHILDREN)
    start = time.monotonic()
    with open(os.path.join(owner, "stdout"), "wb") as out, open(os.path.join(owner, "stderr"), "wb") as err:
        code = subprocess.run(words, cwd=tree, env=env, stdout=out, stderr=err, stdin=subprocess.DEVNULL).returncode
    wall = time.monotonic() - start
    after = resource.getrusage(resource.RUSAGE_CHILDREN)
    cpu = (after.ru_utime - before.ru_utime) + (after.ru_stime - before.ru_stime)
    with open(os.path.join(owner, "exit"), "w") as f:
        f.write(f"{code}\n")
    print(f"{label}\texit {code}\twall {wall:.1f} s\tcpu {cpu:.1f} s", flush=True)


def walk(store, file):
    rows = []
    for top, dirs, files in os.walk(store):
        dirs.sort()
        for name in sorted(dirs + files):
            path = os.path.join(top, name)
            rel = os.path.relpath(path, store)
            if os.path.islink(path):
                rows.append(f"{rel}\tlink\t{os.readlink(path)}")
            elif os.path.isdir(path):
                rows.append(f"{rel}\tdir")
            else:
                with open(path, "rb") as f:
                    data = f.read()
                rows.append(f"{rel}\tfile\t{len(data)}\t{hashlib.sha256(data).hexdigest()}")
    rows.sort()
    with open(file, "w") as f:
        f.write("".join(r + "\n" for r in rows))
    return rows


def masked(owner, tree, store):
    out = {}
    for stream in ("stdout", "stderr"):
        with open(os.path.join(owner, stream), encoding="utf-8", errors="replace") as f:
            text = f.read()
        for place, name in ((owner, "<owner>"), (store, "<store>"), (tree, "<tree>")):
            text = text.replace(place, name)
        out[stream] = text.splitlines()
    return out


def exit_of(owner):
    with open(os.path.join(owner, "exit")) as f:
        return int(f.read())


def judge(oa, ta, sa, ob, tb, sb):
    ea, eb = exit_of(oa), exit_of(ob)
    letter = "PASS" if ea == eb else "RED"
    if ea not in (0, 1) or eb not in (0, 1):
        print(f"STOP (exit A {ea}, B {eb}: the line could not make its reading)\tround 13's letter: {letter}")
        return
    if ea != eb:
        print(f"RED (exit A {ea}, B {eb})\tround 13's letter: {letter}")
        return
    ma, mb = masked(oa, ta, sa), masked(ob, tb, sb)
    for stream in ("stdout", "stderr"):
        if ma[stream] != mb[stream]:
            first = next((i for i, (x, y) in enumerate(zip(ma[stream], mb[stream])) if x != y), min(len(ma[stream]), len(mb[stream])))
            a = ma[stream][first] if first < len(ma[stream]) else "<end>"
            b = mb[stream][first] if first < len(mb[stream]) else "<end>"
            print(f"RED ({stream} line {first + 1}: A {a!r}, B {b!r})\tround 13's letter: {letter}")
            return
    print(f"PASS (exit {ea}, stdout {len(ma['stdout'])} lines, stderr {len(ma['stderr'])} lines equal)\tround 13's letter: {letter}")


def main(argv):
    if argv[0] == "run":
        java_opts = SHORT_JVM
        if argv[1].startswith("--java-opts="):
            java_opts = argv[1][len("--java-opts="):]
            argv = argv[1:]
        sep = argv.index("--")
        label, tree, store, owner = argv[1:sep]
        run(label, tree, store, owner, argv[sep + 1:], java_opts)
    elif argv[0] == "walk":
        walk(argv[1], argv[2])
    elif argv[0] == "mask":
        m = masked(*argv[1:4])
        for stream in ("stdout", "stderr"):
            for line in m[stream]:
                print(f"{stream}: {line}")
    elif argv[0] == "judge":
        judge(*argv[1:7])
    else:
        sys.exit("usage: run.py run|walk|mask|judge ...")


if __name__ == "__main__":
    main(sys.argv[1:])
