#!/usr/bin/env python3
# The check of this checkout before Lake or Lean starts here (scripts/lake.sh --check; decision "M8-T5b", round 11): the first command of the file.
import os, subprocess, sys
subprocess.run(["bash", os.path.join(os.path.dirname(os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))), "scripts/lake.sh"), "--root", os.path.dirname(os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))), "--check"]).returncode == 0 or sys.exit(1)
"""A differential of the model against the JVM for any Java source with static methods over primitives and arrays (M3-T4b).

    docs/notes/emitter-m3/scratch.py [--rows N] [--seed S] [--out DIR] File.java ...

For each file: javac -g, `achates extract --closure` of every static method, `achates check`, `achates lean`, `lake build`, then for every
method the checker accepts, N input lines (edge scalars, small arrays, no null array: the assumption nonnull) run on the JVM
(`achates jvm-run --writes`) and in the model's executable, line by line. A mismatch prints the line and both outcomes. It is the
differential of `achates diff` for a source with no fixture header (the headers of the reviewers' programs are verdicts, not
inputs); the shapes of the array methods come from the manifest's `writes`, as docs/notes/emitter-m3/diffunits-shapes.patch gives them to
`achates diff`. Scratch files go under --out (default build/t4b/scratch), which must be a directory the tool may write.
"""
import argparse, json, os, random, re, subprocess, sys

ROOT = os.path.dirname(os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__)))))
ACHATES = os.path.join(ROOT, "bin", "achates")

INTS_SMALL = [0, 1, -1, 2, 3, 4, 5, 7, 8, -5, 100]
INTS_BIG = [2147483647, -2147483648, 65536, -65536, 255, 256, 32767, 32768, -32769]
LONGS = [0, 1, -1, 2, 7, 97, 4294967296, -4294967296, 9223372036854775807, -9223372036854775808]
BYTES = [0, 1, -1, 127, -128, 64, -65, 100]
SHORTS = [0, 1, -1, 32767, -32768, 255, 256, -257]
CHARS = [0, 1, 65, 255, 256, 32767, 32768, 65535]


def run(cmd, **kw):
    return subprocess.run(cmd, capture_output=True, text=True, **kw)


def parse_desc(params):
    """'([[IJZ)' -> ['[[I', 'J', 'Z']"""
    out, i = [], 0
    while i < len(params):
        j = i
        while params[j] == '[':
            j += 1
        out.append(params[i:j + 1])
        i = j + 1
    return out


def scalar(t, rng):
    if t == 'Z':
        return rng.random() < 0.5
    if t == 'B':
        return rng.choice(BYTES)
    if t == 'S':
        return rng.choice(SHORTS)
    if t == 'C':
        return rng.choice(CHARS)
    if t == 'I':
        return rng.choice(INTS_SMALL) if rng.random() < 0.97 else rng.choice(INTS_BIG)
    if t == 'J':
        return str(rng.choice(LONGS))
    raise ValueError(t)


def value(t, rng):
    if t[0] == '[':
        n = rng.choice([0, 1, 2, 3, 4, 5])
        return [value(t[1:], rng) for _ in range(n)]
    v = scalar(t, rng)
    return v


def line(args):
    return json.dumps({"v": "achates-value/0.1", "args": args}, separators=(",", ":"))


def methods_of(classes, cls):
    out = run(["javap", "-p", "-s", "-cp", classes, cls])
    ms, name = [], None
    for l in out.stdout.splitlines():
        m = re.match(r"\s+(.*\bstatic\b.*?)\b(\w+)\(.*\);", l)
        if m:
            name = m.group(2)
            continue
        m = re.match(r"\s+descriptor: (\(.*\).*)", l)
        if m and name:
            ms.append((name, m.group(1)))
            name = None
    return ms


def supported(desc):
    return re.fullmatch(r"\((\[*[ZBSCIJ])*\)(\[*[ZBSCIJ]|V)", desc) is not None


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--rows", type=int, default=150)
    ap.add_argument("--seed", type=int, default=7)
    ap.add_argument("--out", default=os.path.join(ROOT, "build", "t4b", "scratch"))
    ap.add_argument("--compiler", default="javac")
    ap.add_argument("files", nargs="+")
    a = ap.parse_args()
    bad = 0
    for src in a.files:
        base = os.path.splitext(os.path.basename(src))[0]
        work = os.path.join(a.out, a.compiler + "-" + base)
        os.makedirs(work, exist_ok=True)
        classes = os.path.join(work, "classes")
        os.makedirs(classes, exist_ok=True)
        if a.compiler == "javac":
            r = run(["javac", "--release", "21", "-g", "-d", classes, src])
            if r.returncode:
                print(base, "javac failed:", r.stderr)
                bad += 1
                continue
        else:
            print("only javac here")
            return 2
        # the classes of the file, and every static method of them
        pkg = None
        text = open(src, encoding="utf-8").read()
        m = re.search(r"^\s*package\s+([\w.]+);", text, re.M)
        pkg = m.group(1) if m else ""
        classnames = []
        for dp, _, fs in os.walk(classes):
            for f in fs:
                if f.endswith(".class"):
                    rel = os.path.relpath(os.path.join(dp, f), classes)[:-6].replace(os.sep, ".")
                    classnames.append(rel)
        entries = []
        for cls in sorted(classnames):
            for name, desc in methods_of(classes, cls):
                if name in ("<clinit>",):
                    continue
                if supported(desc):
                    entries.append((cls, name, desc))
        ids = [f"{c}#{n}{d}" for c, n, d in entries]
        ir = os.path.join(work, "ir.json")
        cmd = [ACHATES, "extract", "--classpath", classes, "--compiler", a.compiler, "--closure", "--out", ir]
        for i in ids:
            cmd += ["--entry", i]
        r = run(cmd)
        if r.returncode:
            print(base, "extract:", r.returncode, r.stderr[-800:])
            bad += 1
            continue
        mj = os.path.join(work, "manifest.json")
        r = run([ACHATES, "check", ir, "--out", mj])
        if r.returncode:
            print(base, "check:", r.returncode, r.stderr[-800:])
            bad += 1
            continue
        pkgdir = os.path.join(work, "pkg" + str(a.seed))
        r = run([ACHATES, "lean", ir, "--manifest", mj, "--out", pkgdir])
        if r.returncode:
            print(base, "lean:", r.returncode, r.stderr[-800:])
            bad += 1
            continue
        r = run(["lake", "build"], cwd=pkgdir)
        if r.returncode or "warning" in r.stdout + r.stderr or "error" in r.stdout + r.stderr:
            print(base, "lake build:", (r.stdout + r.stderr)[-1500:])
            bad += 1
            continue
        exe = os.path.join(pkgdir, ".lake", "build", "bin", "main")
        manifest = json.load(open(mj))
        irdoc = json.load(open(ir))
        params = {m["id"]: [p["name"] for p in m.get("params", [])] for m in irdoc["methods"] if "params" in m}
        acc = {e["id"]: e for e in manifest["methods"] if e["status"] == "ACCEPTED"}
        rej = {e["id"]: [r["code"] for r in e["reasons"]] for e in manifest["methods"] if e["status"] == "REJECTED"}
        rng = random.Random(a.seed)
        total = 0
        for (c, n, d) in entries:
            mid = f"{c}#{n}{d}"
            if mid not in acc:
                print(f"  {base} {mid}: not modeled ({rej.get(mid) or 'refused by the lifter'})")
                continue
            ptypes = parse_desc(d[1:d.index(')')])
            names = params[mid]
            writes = [i for i, nm in enumerate(names) if nm in acc[mid]["writes"]]
            rows = [line([value(t, rng) for t in ptypes]) for _ in range(a.rows)]
            inp = os.path.join(work, "in-" + re.sub(r"\W", "_", mid) + ".ndjson")
            open(inp, "w").write("\n".join(rows) + "\n")
            jcmd = [ACHATES, "jvm-run", "--classpath", classes, "--method", mid, "--inputs", inp, "--no-cache", "--timeout", "3000"]
            if writes:
                jcmd += ["--writes", ",".join(map(str, writes))]
            jv = run(jcmd)
            if jv.returncode not in (0,):
                print(f"  {base} {mid}: jvm-run exit {jv.returncode}: {jv.stderr[-300:]}")
                bad += 1
                continue
            md = run([exe, mid], input="\n".join(rows) + "\n", timeout=600)
            jl, ml = jv.stdout.splitlines(), md.stdout.splitlines()
            if md.returncode or len(jl) != len(ml):
                print(f"  {base} {mid}: model exit {md.returncode}, {len(ml)} lines against {len(jl)}: {md.stderr[-300:]}")
                bad += 1
                continue
            mism = 0
            for r_, j_, m_ in zip(rows, jl, ml):
                if j_ == m_:
                    continue
                if '"timeout"' in j_ or '"fail"' in j_:   # the JVM did not answer (A8, A9): not a row of the model's
                    continue
                mism += 1
                if mism <= 3:
                    print(f"  MISMATCH {base} {mid}\n    in:    {r_}\n    jvm:   {j_}\n    model: {m_}")
            total += len(rows)
            bad += 1 if mism else 0
            tag = "ok" if not mism else f"{mism} MISMATCH(ES)"
            print(f"  {base} {mid}: {len(rows)} rows {tag}" + (f" writes={writes}" if writes else ""))
        print(f"{base}: {total} rows")
    print("FAILED" if bad else "all ok")
    return 1 if bad else 0


if __name__ == "__main__":
    sys.exit(main())
