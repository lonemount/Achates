#!/usr/bin/env python3
"""Round 4, a helper for the count the size rule asks for (no check of run.sh; it needs library jars): per jar,
`achates scan --all`, the accepted methods sorted by id in chunks of 25
(docs/scan.md section 8), each chunk lifted with --closure; prints per jar the documents, and the largest class set and the
largest number of value candidates (ClassFacts.valueCandidate on the records) in one document.
Usage: realdocs.py <repo root> <out dir> <jar>..."""
import json, pathlib, subprocess, sys
root, out = pathlib.Path(sys.argv[1]).resolve(), pathlib.Path(sys.argv[2]).resolve()
ach = str(root / "bin/achates")
for jar in sys.argv[3:]:
    name = pathlib.Path(jar).name; d = out / name; d.mkdir(parents=True, exist_ok=True)
    subprocess.run([ach, "scan", "--all", "--compiler", "javac", "--classpath", jar, "--json", str(d / "scan.json")], capture_output=True)
    scan = json.load(open(d / "scan.json"))
    acc = sorted(m["id"] for m in scan["methods"] if m["verdict"] == "ACCEPTED" and "<clinit>" not in m["id"])
    sizes = []; fails = 0
    for i in range(0, len(acc), 25):
        o = d / f"c{i // 25:04d}.ir.json"
        cmd = [ach, "extract", "--closure", "--compiler", "javac", "--classpath", jar, "--out", str(o)]
        for e in acc[i:i + 25]: cmd += ["--entry", e]
        r = subprocess.run(cmd, capture_output=True, text=True)
        if r.returncode != 0 or not o.exists(): fails += 1; continue
        doc = json.load(open(o)); cs = doc.get("classes", [])
        cand = sum(1 for c in cs if "sealed" not in c and (c["kind"] == "final" or (c["kind"] == "class" and c["super"] == "java.lang.Object"))
                   and all(f["final"] and (f["type"] in "IJZBSC" or f["type"].startswith("L")) for f in c["fields"]))
        sizes.append((len(cs), cand, len(doc["methods"])))
    print(f"{name}\tmethods {len(scan['methods'])}\taccepted {len(acc)}\tdocuments {len(sizes)} (+{fails} not lifted)\t"
          f"max classes {max((s[0] for s in sizes), default=0)}\tmax candidates {max((s[1] for s in sizes), default=0)}\t"
          f"documents with a class {sum(1 for s in sizes if s[0])}\tmax methods {max((s[2] for s in sizes), default=0)}", flush=True)
