#!/usr/bin/env python3
"""M7-T1: the candidate table of docs/notes/m7-t1-libraries.md from census/*.txt and match.txt.
usage: python3 -I docs/notes/m7-t1/table.py docs/notes/m7-t1  (prints Markdown)"""
import glob, os, re, sys
d = sys.argv[1]
match = {}
for ln in open(os.path.join(d, "match.txt")):
    jar, f, r = ln.rstrip("\n").split("\t")
    match.setdefault(jar, []).append((f, r))
CHOSEN = {"commons-codec-1.23.0.jar", "commons-lang3-3.21.0.jar", "joda-time-2.15.0.jar", "commons-numbers-core-1.3.jar",
          "commons-numbers-fraction-1.3.jar", "commons-jvm-4.11.0.jar", "datamodel-jvm-4.11.0.jar"}
NOTES = {
 "commons-compress-1.28.0.jar": "passes 1–2; not chosen: its three dependencies (codec 1.19.0, io 2.20.0, lang3 3.18.0) add 12 rule-3 texts",
 "bcel-6.13.0.jar": "passes 1–2; not chosen: dependencies lang3, io add 8 texts; class-file parsing is mostly streams",
 "guava-33.7.2-jre.jar": "rule 6: jspecify, error_prone_annotations, j2objc-annotations carry no license file (rule 1)",
 "commons-numbers-combinatorics-1.3.jar": "rule 6: dependency commons-numbers-gamma's META-INF/LICENSE matches nothing",
 "fory-kotlin-1.7.7.jar": "rule 6: fory-core's META-INF/LICENSE matches nothing; fory-core also CP1 (15)",
 "jackson-module-kotlin-2.22.4.jar": "passes 1–2; not chosen: dependency jackson-core is a CP1 stop (M6-T2a-r2's census); not in the subset",
 "commons-io-2.22.0.jar": "passes 1–2; not chosen: streams and files, little of the subset",
 "commons-io-2.20.0.jar": "passes 1–2; fetched as commons-compress's dependency only",
 "commons-codec-1.19.0.jar": "passes 1–2; fetched as commons-compress's dependency only",
 "commons-lang3-3.18.0.jar": "passes 1–2; fetched as commons-compress's dependency only",
 "failureaccess-1.0.3.jar": "passes 1–2; guava's dependency only",
 "quarkus-kotlin-4.0.0.Beta1.jar": "no class file",
 "plot-base-jvm-4.11.0.jar": "passes 1–2; not chosen: doubles (refused `FLOAT`) and rendering; 7,330 methods",
 "plot-stem-jvm-4.11.0.jar": "passes 1–2; not chosen: as plot-base",
 "canvas-jvm-4.11.0.jar": "passes 1–2; not chosen: drawing API over doubles",
 "lets-plot-kotlin-jvm-4.15.0.jar": "passes 1–2; not chosen: a DSL of builders, little of the subset",
 "spring-core-7.1.0-RC1.jar": "rule 2: META-INF/license.txt matches nothing; CP1 (10)",
 "jooq-kotlin-3.21.9.jar": "rule 2: META-INF/LICENSE.txt matches nothing",
 "fory-core-1.7.7.jar": "rule 2: META-INF/LICENSE matches nothing (the two BSD-3 files apply with it, rule 4); CP1 (15)",
}
rows = []
for p in sorted(glob.glob(os.path.join(d, "census", "*.txt"))):
    t = open(p).read()
    s = re.search(r"^SUMMARY (\S+) classes=(\d+) methods=(\d+) CP1=(\d+) CP2=(\S+) CP3=(\d+) CP4=(\d+) LAUNCH=(\S+) P2K=(\d+) NAME_outside=(\d+) NAME_nonascii=(\d+) OPT_entries=(\d+) OPT_nosource=(\d+) license_files=(\d+) rule3_texts=(\d+)", t, re.M)
    if not s: print("no summary", p, file=sys.stderr); continue
    jar, classes, methods, cp1, cp2, cp3, cp4, launch, p2k, nout, nna, opte, opts, lic, r3 = s.groups()
    mv = re.search(r"kotlin_metadata_mv=\{([^}]*)\}", t).group(1)
    lang = "Kotlin" if mv else "Java"
    if int(classes) == 0: lang = "—"
    ms = match.get(jar, [])
    mtxt = "; ".join(f"`{f}`: {('no match' if 'matches no' in r else r)}" for f, r in ms) if ms else "—"
    if jar in CHOSEN: outcome = "**chosen**"
    elif jar in NOTES: outcome = NOTES[jar]
    elif int(classes) == 0: outcome = "no class file: nothing to evaluate"
    elif int(lic) == 0: outcome = "rule 1: no license file in the jar"
    elif all("matches no" in r or "not valid" in r for f, r in ms): outcome = "rule 2: " + ", ".join(f"`{f}`" for f, r in ms) + " matches nothing"
    else: outcome = "passes 1–2"
    if int(cp1) > 0 and "CP1" not in outcome: outcome += f"; CP1 ({cp1})"
    rows.append((lang, jar, classes, methods, cp1, cp2, cp3, cp4, launch, p2k, nout, nna, opte, opts, lic, r3, mtxt, outcome))
print("| Jar | Lang | Classes | Methods | CP1 | CP2 | CP3 | CP4 | Launch | P2k | Name outside / non-ASCII | Opt entries / no SourceFile | License files | Rule-3 texts | `licenses match` | Outcome |")
print("|---|---|---:|---:|---:|---|---:|---:|---|---:|---|---|---:|---:|---|---|")
for r in sorted(rows, key=lambda r: (r[17] != "**chosen**", r[0], r[1])):
    lang, jar, classes, methods, cp1, cp2, cp3, cp4, launch, p2k, nout, nna, opte, opts, lic, r3, mtxt, outcome = r
    print(f"| `{jar}` | {lang} | {classes} | {methods} | {cp1} | {cp2} | {cp3} | {cp4} | {launch} | {p2k} | {nout} / {nna} | {opte} / {opts} | {lic} | {r3} | {mtxt} | {outcome} |")
print(f"\n{len(rows)} jars.", file=sys.stderr)
