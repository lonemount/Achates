#!/usr/bin/env python3
"""KD4's census of the stored golden manifests (reviewer, M6-T3a's text round 1; static entries told apart at M6-F7).

Usage: census4.py <repo root> <scratch directory>
Finds every entry of tests/fixtures/expected/manifest/**/*.json whose id ends in `#equals(Ljava/lang/Object;)Z`, `#hashCode()I` or
`#toString()Ljava/lang/String;`, builds the fixtures they come from (`bin/achates fixtures build --with-waiting`, the compile memo
and the class files under the scratch directory) and reads each method's ACC_STATIC flag in its class file (JVMS 4.6), by this
file's own reader. docs/ownership.md 6 ("object-methods", KD4) judges a lifted *instance* method of those names and descriptors,
"instance" being the receiver count of IR 2.3 and V-SIG-1, the class file's unset ACC_STATIC; "a static method of that name and
descriptor does not match". So an entry is counted by its flag, never by its name:
- an instance entry prints as before M6-F7: the manifest's path (relative), the status, the id and the reason codes (code, or
  code:detail);
- a static entry prints the same after the word `static`, and has a count of its own.
The last two lines are the two counts. run.sh compares the output with expected/kd4-census.txt. Apart from the pin, the census
fails (a `FAIL` line, exit 1) on what the text forbids whatever the pin says: an ACCEPTED instance entry (the section's sentence
"no accepted override is in the stored golden manifests"; from M6-T3b each lifted one is `OBJECT_METHOD`, each other one is the
lifter's refusal), `OBJECT_METHOD` on a static entry, a lifted method of the IR golden whose receiver count disagrees with the flag
(IR 2.3, V-SIG-1), and an entry whose flag it cannot read. Exit 2 when the census cannot run (a manifest that does not parse, the
build). Re-pinned at the reviewer's step after M6-T3b's dry run: the activation adds group D's 12 entries, each refused by the lifter,
so 22 entries, none accepted. With main merged into M6-F7 after M6-G4-r, the census reads those 22 as instance entries (ACC_STATIC
unset), none accepted, and M6-F7's one static entry, accepted. Re-pinned at M6-F1b: the test writer's kotlinc KtDataClass adds 15
instance entries (14 refused by the lifter, its reasons copied; the lifted Tagged#hashCode()I with OBJECT_METHOD alone), so 37, none accepted.
Re-pinned at M6-F8: the test writer's OwnObjectMethods adds Fixed#hashCode()I and Keyed#hashCode()I under javac and ECJ, each lifted
and REJECTED with OBJECT_METHOD alone, so 41, none accepted.
"""
import glob, json, os, struct, subprocess, sys

ACC_STATIC = 0x0008
ENDS = ("#equals(Ljava/lang/Object;)Z", "#hashCode()I", "#toString()Ljava/lang/String;")
SOURCES = (".java", ".kt", ".asm")


def methods(path):
    """{(name, descriptor): access_flags} of the class file at path (JVMS 4.1, 4.4, 4.5, 4.6)."""
    data = open(path, "rb").read()
    pos = 0

    def take(n):
        nonlocal pos
        if pos + n > len(data):
            raise ValueError("truncated class file")
        pos += n
        return data[pos - n:pos]

    def u(n):
        return int.from_bytes(take(n), "big")

    if u(4) != 0xCAFEBABE:
        raise ValueError("not a class file")
    u(2); u(2)
    count = u(2)
    utf8 = {}
    i = 1
    while i < count:
        tag = u(1)
        if tag == 1:
            utf8[i] = take(u(2))
        elif tag in (3, 4):
            take(4)
        elif tag in (5, 6):
            take(8); i += 1
        elif tag in (7, 8, 16, 19, 20):
            take(2)
        elif tag in (9, 10, 11, 12, 17, 18):
            take(4)
        elif tag == 15:
            take(3)
        else:
            raise ValueError(f"constant pool tag {tag} at entry {i}")
        i += 1
    take(6)
    take(2 * u(2))

    def members():
        out = []
        for _ in range(u(2)):
            flags, name, desc = u(2), u(2), u(2)
            for _ in range(u(2)):
                take(2); take(u(4))
            out.append((flags, name, desc))
        return out

    members()
    out = {}
    for flags, name, desc in members():
        out[(utf8[name].decode("utf-8", "replace"), utf8[desc].decode("utf-8", "replace"))] = flags
    return out


def descriptor_params(desc):
    """The number of parameters of a method descriptor (JVMS 4.3.3)."""
    i, n = 1, 0
    while desc[i] != ")":
        while desc[i] == "[":
            i += 1
        i = desc.index(";", i) + 1 if desc[i] == "L" else i + 1
        n += 1
    return n


def main():
    root, scratch = os.path.abspath(sys.argv[1]), os.path.abspath(sys.argv[2])
    fixtures = os.path.join(root, "tests", "fixtures")
    base = os.path.join(fixtures, "expected", "manifest")
    entries = []
    for d, _, fs in os.walk(base):
        for f in fs:
            if not f.endswith(".json"): continue
            p = os.path.join(d, f)
            try:
                m = json.load(open(p, encoding="utf-8"))
            except Exception as e:
                print(f"FAIL {p}: {e}"); sys.exit(2)
            for e in m.get("methods", []):
                if e["id"].endswith(ENDS):
                    entries.append((os.path.relpath(p, base), e))
    fails = []
    # The fixture of a manifest <compiler>/<path>.manifest.json is tests/fixtures/<path>.<ext>; its class files are built under
    # <out>/<compiler>/<path>/.
    wanted = {}
    for rel, e in entries:
        stem = rel[:-len(".manifest.json")] if rel.endswith(".manifest.json") else rel[:-len(".json")]
        src = [s for s in glob.glob(os.path.join(fixtures, glob.escape(stem.split("/", 1)[1])) + ".*")
               if os.path.isfile(s) and s.endswith(SOURCES)]
        if len(src) != 1:
            fails.append(f"FAIL {rel}: {len(src)} fixture source files for {stem.split('/', 1)[1]}.*")
            continue
        wanted[rel] = (stem, src[0])
    out = os.path.join(scratch, "classes")
    paths = sorted({s for _, s in wanted.values()})
    if paths:
        r = subprocess.run([os.path.join(root, "bin", "achates"), "fixtures", "build", "--with-waiting", f"--root={root}",
                            f"--cache={os.path.join(scratch, 'cache')}", f"--out={out}"] + paths,
                           stdout=subprocess.PIPE, stderr=subprocess.STDOUT, text=True)
        if r.returncode != 0:
            print(r.stdout[-2000:]); print(f"FAIL bin/achates fixtures build exit {r.returncode}"); sys.exit(2)
    inst, stat = [], []
    for rel, e in entries:
        if rel not in wanted: continue
        stem, _ = wanted[rel]
        cls, sig = e["id"].split("#", 1)
        name, desc = sig[:sig.index("(")], sig[sig.index("("):]
        cf = os.path.join(out, stem, cls.replace(".", "/") + ".class")
        try:
            flags = methods(cf).get((name, desc))
        except (OSError, ValueError) as x:
            fails.append(f"FAIL {rel} {e['id']}: no class file to read the flag from ({x})"); continue
        if flags is None:
            fails.append(f"FAIL {rel} {e['id']}: {os.path.relpath(cf, out)} declares no {name}{desc}"); continue
        static = bool(flags & ACC_STATIC)
        codes = [r["code"] for r in e.get("reasons", [])]
        rs = "; ".join(r["code"] + (":" + r["detail"] if r.get("detail") else "") for r in e.get("reasons", []))
        row = f"{rel}  {e['status']:8s} {e['id']}  {rs}".rstrip()
        (stat if static else inst).append((row, e["status"]))
        if not static and e["status"] == "ACCEPTED":
            fails.append(f"FAIL {rel} {e['id']}: an instance method (ACC_STATIC unset) of an Object-method signature is ACCEPTED")
        if static and "OBJECT_METHOD" in codes:
            fails.append(f"FAIL {rel} {e['id']}: a static method (ACC_STATIC set) carries OBJECT_METHOD")
        irp = os.path.join(fixtures, "expected", "ir", stem + ".ir.json")
        try:
            ir = {m["id"]: m for m in json.load(open(irp, encoding="utf-8"))["methods"]}
        except (OSError, ValueError, KeyError) as x:
            fails.append(f"FAIL {rel} {e['id']}: no IR golden to compare the receiver with ({x})"); continue
        if e["id"] not in ir:
            fails.append(f"FAIL {rel} {e['id']}: no entry in {os.path.relpath(irp, fixtures)}"); continue
        if "params" in ir[e["id"]]:
            receiver = len(ir[e["id"]]["params"]) - descriptor_params(desc)
            if receiver != (0 if static else 1):
                fails.append(f"FAIL {rel} {e['id']}: the IR golden's receiver count is {receiver}, the class file's ACC_STATIC is "
                             f"{'set' if static else 'unset'}")
    inst.sort(); stat.sort()
    for row, _ in inst: print(row)
    for row, _ in stat: print("static  " + row)
    ia = sum(1 for _, s in inst if s == "ACCEPTED")
    sa = sum(1 for _, s in stat if s == "ACCEPTED")
    print(f"# {len(inst)} instance entries (ACC_STATIC unset) with one of the three names and descriptors, {ia} accepted")
    print(f"# {len(stat)} static entries (ACC_STATIC set; KD4 does not match them) with one of the three names and descriptors, "
          f"{sa} accepted")
    for f in fails: print(f)
    sys.exit(1 if fails else 0)


main()
