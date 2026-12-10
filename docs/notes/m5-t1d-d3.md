# M5-T1d-d3: who needs `static-read` on record (architect, 2026-10-10)

Decision "M5-T1d-d3" cites this count. It was taken on the manifest goldens of branch `M5-T1d` at `7232dcb3` against `main` at `3f825762`, with no build: a script over `git show`.

**The proxy.** On `main` the lifter does not link a `getstatic` (it is `UNSUPPORTED_INSN:getstatic`), so only a `putstatic` outside `<clinit>` gives `MUTABLE_STATIC` (`docs/ir-spec.md` section 7). A method whose manifest has `MUTABLE_STATIC` on `M5-T1d` and not on `main` therefore got it from a read alone, and holds no `putstatic`. A method that had it on `main` holds a `putstatic`, so SR2 refuses `static-read` to it.

**The counts** are of manifest methods, judged by a part or not. Which ones a part judges was read from the headers on `M5-T1d` (section 4: the implicit entry takes the primary class's methods only).
- 100 methods have `MUTABLE_STATIC` on `M5-T1d`. 80 had it on `main` (writers: they keep `static-write`).
- 8 got it from a read and have `STATIC_ARRAY_WRITE` beside it, so `static-write` can still serve. They are `review/M4-T1c` `Statics#writes` and `#viaCast`, and public `ExSymExeArrays{False,True}#test`, under javac and ECJ each.
- 12 got it from a read alone. Parts judge 8 of them: `review/M4-T1c` `Statics#notDerived` and `FieldRules#viaStatic`, and public `ExSymExeTestClassFields{False,True}#test`, under javac and ECJ each. The other 4 are `SNode#swap` of public `ExSymExeGetStatic{False,True}`, which is not of the primary class and which no part names.

Whether SR1 holds for the four judged readers is not measured here, because that needs the build. Their read is linked on `M5-T1d` (`MUTABLE_STATIC` rather than `UNSUPPORTED_INSN:getstatic`), so by L38.1 the named class declares the field. The dry run (M5-T1d step 4) reads their `static-read` checks.

The script (run from the repository root):

```python
import json, subprocess, collections, sys
def ls(rev):
    out = subprocess.run(["git","ls-tree","-r","--name-only",rev,"tests/fixtures/expected/manifest"],capture_output=True,text=True).stdout.split()
    return [p for p in out if p.endswith(".manifest.json")]
def load(rev,p):
    r = subprocess.run(["git","show",rev+":"+p],capture_output=True,text=True)
    if r.returncode: return None
    return json.loads(r.stdout)
new = ls("M5-T1d"); old=set(ls("main"))
stats = collections.Counter(); byfix = collections.defaultdict(list)
for p in new:
    d = load("M5-T1d",p); o = load("main",p) if p in old else None
    om = {m["id"]:m for m in (o or {}).get("methods",[])}
    for m in d["methods"]:
        codes = [r["code"] for r in m.get("reasons",[])]
        if "MUTABLE_STATIC" not in codes: continue
        oc = [r["code"] for r in om.get(m["id"],{}).get("reasons",[])]
        stats["ms_methods"] += 1
        if "MUTABLE_STATIC" in oc:
            stats["writer(main had MS)"] += 1; continue
        kind = "read-only+SAW" if "STATIC_ARRAY_WRITE" in codes else "read-only"
        stats[kind] += 1
        comp, rest = p.split("/")[4], "/".join(p.split("/")[5:])
        byfix[(kind, rest.rsplit(".manifest.json",1)[0])].append((comp, m["id"], sorted(set(codes))))
print(dict(stats))
groups = collections.Counter()
for (kind, fx), v in byfix.items():
    top = "/".join(fx.split("/")[:2]) if not fx.startswith("public") else "public"
    groups[(kind, top)] += 1
for k,v in sorted(groups.items()): print(k, v, "fixtures")
for (kind, fx), v in sorted(byfix.items()):
    if True:
        print(kind, fx, [(c, i.split("#")[1], cs) for c,i,cs in v][:4])
```

Its output:

```
{'ms_methods': 100, 'writer(main had MS)': 80, 'read-only+SAW': 8, 'read-only': 12}
('read-only', 'public') 4 fixtures
('read-only', 'review/M4-T1c') 2 fixtures
('read-only+SAW', 'public') 2 fixtures
('read-only+SAW', 'review/M4-T1c') 1 fixtures
read-only public/jpf-regression/ExSymExeGetStaticFalse/ExSymExeGetStaticFalse [('ecj', 'swap()Ljpf_regression/SNode;', ['MUTABLE_STATIC', 'UNKNOWN_EXTERNAL', 'UNSUPPORTED_INSN']), ('javac', 'swap()Ljpf_regression/SNode;', ['MUTABLE_STATIC', 'UNKNOWN_EXTERNAL', 'UNSUPPORTED_INSN'])]
read-only public/jpf-regression/ExSymExeGetStaticTrue/ExSymExeGetStaticTrue [('ecj', 'swap()Ljpf_regression/SNode;', ['MUTABLE_STATIC', 'UNKNOWN_EXTERNAL', 'UNSUPPORTED_INSN']), ('javac', 'swap()Ljpf_regression/SNode;', ['MUTABLE_STATIC', 'UNKNOWN_EXTERNAL', 'UNSUPPORTED_INSN'])]
read-only public/jpf-regression/ExSymExeTestClassFieldsFalse/ExSymExeTestClassFieldsFalse [('ecj', 'test(I)V', ['MUTABLE_STATIC', 'UNKNOWN_EXTERNAL', 'UNSUPPORTED_INSN']), ('javac', 'test(I)V', ['MUTABLE_STATIC', 'UNKNOWN_EXTERNAL', 'UNSUPPORTED_INSN'])]
read-only public/jpf-regression/ExSymExeTestClassFieldsTrue/ExSymExeTestClassFieldsTrue [('ecj', 'test()V', ['MUTABLE_STATIC', 'UNKNOWN_EXTERNAL', 'UNSUPPORTED_INSN']), ('javac', 'test()V', ['MUTABLE_STATIC', 'UNKNOWN_EXTERNAL', 'UNSUPPORTED_INSN'])]
read-only review/M4-T1c/FieldRules [('ecj', 'viaStatic()I', ['MUTABLE_STATIC']), ('javac', 'viaStatic()I', ['MUTABLE_STATIC'])]
read-only review/M4-T1c/Statics [('ecj', 'notDerived(Lreview/Cell;)V', ['MUTABLE_STATIC']), ('javac', 'notDerived(Lreview/Cell;)V', ['MUTABLE_STATIC'])]
read-only+SAW public/jpf-regression/ExSymExeArraysFalse/ExSymExeArraysFalse [('ecj', 'test(I)V', ['MUTABLE_STATIC', 'STATIC_ARRAY_WRITE', 'UNKNOWN_EXTERNAL', 'UNSUPPORTED_INSN']), ('javac', 'test(I)V', ['MUTABLE_STATIC', 'STATIC_ARRAY_WRITE', 'UNKNOWN_EXTERNAL', 'UNSUPPORTED_INSN'])]
read-only+SAW public/jpf-regression/ExSymExeArraysTrue/ExSymExeArraysTrue [('ecj', 'test(I)V', ['MUTABLE_STATIC', 'STATIC_ARRAY_WRITE', 'UNKNOWN_EXTERNAL', 'UNSUPPORTED_INSN']), ('javac', 'test(I)V', ['MUTABLE_STATIC', 'STATIC_ARRAY_WRITE', 'UNKNOWN_EXTERNAL', 'UNSUPPORTED_INSN'])]
read-only+SAW review/M4-T1c/Statics [('ecj', 'viaCast(Z)V', ['MUTABLE_STATIC', 'STATIC_ARRAY_WRITE']), ('ecj', 'writes(ZLreview/Cell;)V', ['MUTABLE_STATIC', 'STATIC_ARRAY_WRITE']), ('javac', 'viaCast(Z)V', ['MUTABLE_STATIC', 'STATIC_ARRAY_WRITE']), ('javac', 'writes(ZLreview/Cell;)V', ['MUTABLE_STATIC', 'STATIC_ARRAY_WRITE'])]
```
