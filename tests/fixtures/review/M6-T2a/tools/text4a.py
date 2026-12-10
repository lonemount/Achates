#!/usr/bin/env python3
"""Checks of M6-T2a's text that a reader of docs/ir-spec.md 2.6 and 10e and of docs/notes/kotlin-unsigned.md section 3 would make
(reviewer, the text's round 1; docs/reviews/M6-T2a.md, "Text, round 1").

Usage: text4a.py <repo root> <set dir> <tools/Spell4a.java's output>

1. cp4-backslash (finding F1). The pinned JVM defines `p\\Sub` from the jar entry `p\\Sub.class` and `q\\Sub` from the directory file
   `q\\Sub.class`, on the harness's loader and the application loader (read from Spell4a's `spell` lines: review/M4-T2a's S26 shape,
   a backslash inside the class's own binary name, which JVMS 4.2.1 allows). The check fails when a sentence of 2.6's CP4 bullet
   names a backslash among the spellings that stop or that the JVM never matches, and 2.6's class-path text does not name S26.
2. inventory (finding F2). Each item of expected/inventory4a.txt (a written construct that the class-path rules read, found by the
   search of the text's round 1) is named in docs/notes/kotlin-unsigned.md section 3, the text's rule 3 (c) inventory: a scenario
   id by itself or inside a range (`S29–S37`, `S22/S27/S28`, `I1 to I4`), a set by its path.
3. sections (finding F3). Every `## <n>.` heading of docs/ir-spec.md is unique; each heading of expected/texts4a.txt (the sections
   that the texts merging before M6-T2a's write: plan/M6-tasks.md, "Order", item 4.2) keeps its number for its own title in this
   file; and the text does not say that its own amendment alone permits a true `unsigned` flag (KN5 gives V-FLAG-1's new rule to
   task 1's text, which writes it in section 10's row).
4. bsself (the text's round 2, no finding). The repaired CP4 reads a backslash as a name character: a class whose own binary name
   is kotlin\\jvm\\internal\\Intrinsics (the unnamed package) at that spelling passes CP4, and P2k counts no package of the jar for
   it. That is sound only while the pinned JVM never defines it for the trusted name: on both loaders, in a jar and a directory
   before the pinned jar, kotlin.jvm.internal.Intrinsics must come from the pinned jar and L29's caller p.K.f must return 7
   (Spell4a's `bsself` lines). The check fails when the JVM runs that class for the trusted name.
"""
import re
import sys
from pathlib import Path

root, here, spell = Path(sys.argv[1]), Path(sys.argv[2]), Path(sys.argv[3]).read_text(encoding="utf-8")
spec = (root / "docs/ir-spec.md").read_text(encoding="utf-8")
fails, oks = [], []

# ---- 1. cp4-backslash ----------------------------------------------------------------------------------------------------------
jvm = all(re.search(rf"^  {k}: {re.escape(n)}: (defined {re.escape(n)} )?from ", spell, re.M)
          for k in ("url", "app") for n in ("p\\Sub", "q\\Sub"))
start = spec.find("**The class-path index (CP1 to CP4")
end = spec.find("**The class-file reader (CF1 to CF4", start)
block = spec[start:end] if start >= 0 and end > start else ""
cp4 = next((l for l in block.splitlines() if l.startswith("- **CP4.")), "")
if not block or not cp4:
    fails.append("cp4-backslash: no class-path text with a CP4 bullet in docs/ir-spec.md 2.6")
else:
    said = [s.strip() for s in re.split(r"(?<=[.;])\s+(?=[A-Z])", cp4)
            if re.search(r"backslash", s, re.I) and re.search(r"\bstops?\b|matches no|never match", s)]
    if said and jvm and not re.search(r"\bS26\b", block):
        fails.append("cp4-backslash: 2.6's CP4 says \"" + said[0][:260] + "\", but the pinned JVM defines p\\Sub from the entry p\\Sub.class "
                     "and q\\Sub from q\\Sub.class on both loaders (spell s26-jar, s26-dir: review/M4-T2a's S26, a backslash inside the "
                     "class's own binary name), and 2.6 does not name S26")
    else:
        oks.append("cp4-backslash: " + ("no CP4 sentence stops a backslash spelling" if not said else "2.6 names S26") + ("" if jvm else " (the JVM lines are missing)"))
    if not jvm:
        fails.append("cp4-backslash: Spell4a's url/app lines no longer show p\\Sub and q\\Sub defined by the pinned JVM: read the diff")

# ---- 2. inventory --------------------------------------------------------------------------------------------------------------
note = (root / "docs/notes/kotlin-unsigned.md").read_text(encoding="utf-8")
s3 = note[note.find("## 3."):note.find("## 4.")] if "## 3." in note else ""
named = set()
for m in re.finditer(r"\b([SDIK])(\d+)\s*(?:–|-|to)\s*\1?(\d+)\b", s3):
    named.update(f"{m.group(1)}{i}" for i in range(int(m.group(2)), int(m.group(3)) + 1))
for m in re.finditer(r"\b([SDIK]\d+)\b", s3):
    named.add(m.group(1))
missing = []
items = [l.split("\t") for l in (here / "expected/inventory4a.txt").read_text(encoding="utf-8").splitlines() if l and not l.startswith("#")]
for item in items:
    token = item[0]
    found = token in named if re.fullmatch(r"[SDIK]\d+", token) else token in s3
    if not found:
        missing.append(f"{token} ({item[1]}: {item[2]})")
if missing:
    fails.append(f"inventory: docs/notes/kotlin-unsigned.md section 3 names {len(items) - len(missing)} of the {len(items)} written constructs of "
                 "expected/inventory4a.txt; missing: " + "; ".join(missing))
else:
    oks.append(f"inventory: section 3 names all {len(items)} written constructs of expected/inventory4a.txt")

# ---- 3. sections ---------------------------------------------------------------------------------------------------------------
heads = re.findall(r"^## ([0-9]+[a-z]?)\. (.*)$", spec, re.M)
seen, dup = {}, []
for n, t in heads:
    if n in seen:
        dup.append(f"## {n}. ({seen[n][:50]} / {t[:50]})")
    seen.setdefault(n, t)
if dup:
    fails.append("sections: headings numbered twice in docs/ir-spec.md: " + ", ".join(dup))
pins = [l.split("\t") for l in (here / "expected/texts4a.txt").read_text(encoding="utf-8").splitlines() if l.startswith("heading\t")]
for _, n, title, where in pins:
    mine = [t for k, t in heads if k == n and t != title]
    if mine:
        fails.append(f"sections: docs/ir-spec.md's \"## {n}. {mine[0][:70]}\" takes the number of {where}'s \"## {n}. {title}\", which merges before "
                     "M6-T2a's text (plan/M6-tasks.md, \"Order\", 4.2): two sections 10e, and every \"10e\" of the text ambiguous")
own = [s for s in re.findall(r"[^.]*\bpermits? (?:a )?true `?unsigned`? flags?[^.]*\.", spec) if re.search(r"\bOnly\b", s)]
own += [s for s in re.findall(r"[^.]*the unsigned amendment in 10e and the metadata text permit true flags[^.]*\.", spec)]
if own:
    fails.append("sections: the text says that its own amendment permits a true unsigned flag (\"" + own[0].strip()[:160] + "\"), while KN5 gives "
                 "V-FLAG-1's new rule to task 1's text, whose section 10 row (expected/texts4a.txt, vflag) admits a true unsigned flag itself")
if not dup and not any(f.startswith("sections") for f in fails):
    oks.append(f"sections: {len(heads)} headings unique; the {len(pins)} pinned headings of the earlier texts keep their numbers; no sole-owner sentence")

# ---- 4. bsself ----------------------------------------------------------------------------------------------------------------
rows = re.findall(r"^bsself (jar|dir): .*\n  url: (.*)\n  app: (.*)\n", spell, re.M)
runs = re.search(r"^  url p\.K\.f\(new int\[\] \{7\}\) with \[bsself\.jar, k, std\]: (.*); with \[bsselfdir, k, std\]: (.*)$", spell, re.M)
trusted = "kotlin.jvm.internal.Intrinsics: "
bad = [f"{k} {who}" for k, url, app in rows for who, line in (("url", url), ("app", app))
       if not re.search(re.escape(trusted) + r"(defined kotlin\.jvm\.internal\.Intrinsics )?from kotlin-stdlib-", line)]
if len(rows) != 2 or not runs:
    fails.append("bsself: Spell4a's bsself lines are missing: read the diff of expected/text.txt")
elif bad or runs.group(1) != "returns 7" or runs.group(2) != "returns 7":
    fails.append("bsself: the pinned JVM runs the class kotlin\\jvm\\internal\\Intrinsics (a backslash name, the unnamed package) for the trusted name "
                 f"({', '.join(bad) or 'no loader'} not from the pinned jar; p.K.f: {runs.group(1)}, {runs.group(2)}): 2.6's CP4 holds it as a binary name "
                 "and P2k counts no package for it, so a class that stands in for the pinned library's would pass the index")
else:
    oks.append("bsself: the JVM defines kotlin\\jvm\\internal\\Intrinsics under its own name only; the trusted name and L29's caller read the pinned jar "
               "on both loaders, from a jar and a directory (p.K.f returns 7)")

for o in oks:
    print("ok   " + o)
for f in fails:
    print("FAIL " + f)
sys.exit(1 if fails else 0)
