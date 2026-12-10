#!/usr/bin/env python3
"""The three plants (the M3-T18 form): each patch applies strictly to a copy of ObjectTypes.java outside any repository, its
changed lines hash to expected/changed-lines.sha256, the patched file compiles against the installed CLI's jars
(frontend/cli/build/install/achates/lib), and the CLI run with the mutant class first on the class path over the two golden
documents writes a Types.lean that (a) differs from the golden at the pinned line of expected/plants.tsv and (b) fails
tools/readback.py with the pinned message, while the unpatched CLI writes the goldens byte for byte and reads back clean.
Usage: mutants.py <repo root> <set dir> <scratch dir>."""
import hashlib, os, pathlib, re, shutil, subprocess, sys

root, here, scratch = (pathlib.Path(a).resolve() for a in sys.argv[1:4])
lib = root / "frontend/cli/build/install/achates/lib"
goldens = ["kotlinc/review/M6-T4e/Round4e", "kotlinc/kotlin/spec/KtUnsignedTypes"]
bad = 0

def run(args, cwd):
    return subprocess.run(args, cwd=cwd, capture_output=True, text=True)

def emit(classes, rel, out):
    cp = (str(classes) + ":" if classes else "") + f"{lib}/*"
    out.mkdir(parents=True, exist_ok=True)
    r = run(["java", "-cp", cp, "achates.cli.Main", "lean", f"--lean-dir={root / 'lean'}",
             f"--manifest={root / 'tests/fixtures/expected/manifest' / (rel + '.manifest.json')}", f"--out={out / 'pkg'}",
             str(root / "tests/fixtures/expected/ir" / (rel + ".ir.json"))], out)
    if r.returncode != 0:
        print(f"FAIL achates lean on {rel}: {r.stderr[-400:]}"); return None
    return out / "pkg/Types.lean"

def readback(rel, types):
    r = run(["python3", "-I", str(here / "tools/readback.py"), str(root / "tests/fixtures/expected/ir" / (rel + ".ir.json")), str(types)], here)
    return r.returncode, [l[5:] for l in r.stdout.splitlines() if l.startswith("FAIL ")]

def first_diff(a, b):
    la, lb = a.read_text().split("\n"), b.read_text().split("\n")
    for i, (x, y) in enumerate(zip(la, lb)):
        if x != y: return i + 1, x, y
    return (min(len(la), len(lb)) + 1, "", "") if len(la) != len(lb) else None

# the control: the installed CLI writes the goldens and they read back clean
for rel in goldens:
    types = emit(None, rel, scratch / "control" / rel.replace("/", "_"))
    if types is None: bad += 1; continue
    golden = root / "tests/fixtures/expected/lean" / rel / "Types.lean"
    if types.read_bytes() != golden.read_bytes(): print(f"FAIL control {rel}: Types.lean differs from the golden"); bad += 1
    code, msgs = readback(rel, types)
    if code != 0: print(f"FAIL control {rel}: read-back: {msgs[:3]}"); bad += 1
    else: print(f"ok control {rel}: the golden, reads back clean")

pins = {}
for line in (here / "expected/plants.tsv").read_text().splitlines():
    if line and not line.startswith("#"):
        patch, rel, line_no, message = line.split("\t")
        pins.setdefault(patch, {})[rel] = (int(line_no), message)

digest = hashlib.sha256()
for patch in sorted((here / "patches").glob("*.patch")):
    name = patch.stem
    text = patch.read_text()
    files = re.findall(r"^\+\+\+ b/(\S+)$", text, re.M)
    minus = [l for l in text.splitlines() if l.startswith("-") and not l.startswith("---")]
    plus = [l for l in text.splitlines() if l.startswith("+") and not l.startswith("+++")]
    if len(files) != 1 or files[0] != "frontend/emit/src/main/java/achates/emit/ObjectTypes.java" or not minus or not plus or len(minus) > 2 or len(plus) > 3:
        print(f"FAIL {name}: ObjectTypes.java, at most two deleted and three added lines"); bad += 1; continue
    digest.update((f"{name}\n" + "\n".join(minus + plus) + "\n").encode())
    work = scratch / "mutants" / name
    if work.exists(): shutil.rmtree(work)
    copy = work / "tree" / files[0]
    copy.parent.mkdir(parents=True); (work / "classes").mkdir()
    shutil.copyfile(root / files[0], copy)
    env = dict(os.environ, GIT_CEILING_DIRECTORIES=str(scratch.parent))
    r = subprocess.run(["git", "apply", "-p1", "--unsafe-paths", f"--directory={work / 'tree'}", str(patch)], cwd=work / "tree", env=env, capture_output=True, text=True)
    if r.returncode != 0: print(f"FAIL {name}: does not apply strictly: {r.stderr.strip()[-300:]}"); bad += 1; continue
    r = run(["javac", "--release", "21", "-nowarn", "-cp", f"{lib}/*", "-d", str(work / "classes"), str(copy)], work)
    if r.returncode != 0: print(f"FAIL {name}: javac: {r.stderr[-600:]}"); bad += 1; continue
    for rel in goldens:
        types = emit(work / "classes", rel, work / rel.replace("/", "_"))
        if types is None: bad += 1; continue
        golden = root / "tests/fixtures/expected/lean" / rel / "Types.lean"
        d = first_diff(golden, types)
        code, msgs = readback(rel, types)
        pin = pins.get(name, {}).get(rel)
        if pin is None:
            if d is not None or code != 0: print(f"FAIL {name} on {rel}: not pinned, yet Types.lean differs ({d}) or reads back {msgs[:2]}"); bad += 1
            else: print(f"ok {name} on {rel}: no field it can touch, the golden")
            continue
        line_no, message = pin
        if d is None: print(f"FAIL {name} on {rel}: Types.lean equals the golden"); bad += 1; continue
        if d[0] != line_no: print(f"FAIL {name} on {rel}: first differing line {d[0]}, pinned {line_no}: {d[2]!r}"); bad += 1; continue
        if code == 0 or not any(message in m for m in msgs):
            print(f"FAIL {name} on {rel}: read-back exit {code}, messages {msgs[:3]}, pinned {message!r}"); bad += 1; continue
        print(f"ok {name} on {rel}: Types.lean line {line_no} differs ({d[2].strip()!r}), read-back: {[m for m in msgs if message in m][0]}")
expected = (here / "expected/changed-lines.sha256").read_text().split()[0]
if digest.hexdigest() != expected: print(f"FAIL changed lines hash {digest.hexdigest()}, pinned {expected}"); bad += 1
print(f"mutants: {bad} failure(s)")
sys.exit(1 if bad else 0)
