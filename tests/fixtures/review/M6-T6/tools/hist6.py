#!/usr/bin/env python3
"""Review M6-T6: the m6 histogram against the files it describes (docs/generator.md sections 4, 8.3 and 14; PLAN 9.3 item 2).

Usage: hist6.py <out dir of --lang java> <out dir of --lang both>

1. histogram.json is the Java form's (section 8.3: "The opcode histogram (histogram.json) is the Java form's"). A run with
   --lang java writes no Kotlin, so no `kotlin:` construct bin of its histogram.json may count a use.
2. histogram-kotlin.json counts "the uses in the source" (section 8.3). For the five constructs whose uses are tokens of the written
   Kotlin, the bin must equal the uses over every .kt file of the run: `?:` (elvis), `?.` (safe-call), `!!` (bang-bang), `.let {` (let),
   and parameters of a nullable type in a `fun` header (nullable-parameter).
Prints one line per check, `ok` or `FAIL`; exit 1 on any FAIL.
"""
import json
import pathlib
import re
import sys


def main() -> int:
    java_dir, both_dir = map(pathlib.Path, sys.argv[1:3])
    fails = 0
    bins = json.loads((java_dir / "histogram.json").read_text())["bins"]
    counted = {k: v for k, v in bins.items() if k.startswith("kotlin:") and v > 0}
    if counted:
        fails += 1
        sample = ", ".join(f"{k} {v}" for k, v in list(counted.items())[:4])
        print(f"FAIL --lang java: histogram.json counts {len(counted)} Kotlin constructs that no file of the run holds ({sample}, ...)")
    else:
        print("ok   --lang java: histogram.json counts no Kotlin construct")
    kt = json.loads((both_dir / "histogram-kotlin.json").read_text())["bins"]
    sources = [p.read_text() for p in sorted((both_dir / "src").rglob("*.kt"))]
    code = ["\n".join(line for line in s.splitlines() if not line.lstrip().startswith("//")) for s in sources]

    def params(text: str) -> int:
        n = 0
        # A header may have a type-parameter list, `fun <T : IntArray?> name(` (round 4: tools/plant78.sh's t1c-generic).
        for header in re.findall(r"\bfun\s+(?:<[^>]*>\s*)?\w+\(([^)]*)\)", text):
            for p in header.split(","):
                typ = p.split("=")[0].split(":", 1)[-1].strip() if ":" in p else ""
                n += typ.endswith("?")
        return n

    uses = {
        "kotlin:elvis": sum(c.count("?:") for c in code),
        "kotlin:safe-call": sum(c.count("?.") for c in code),
        "kotlin:bang-bang": sum(c.count("!!") for c in code),
        "kotlin:let": sum(c.count(".let {") for c in code),
        "kotlin:nullable-parameter": sum(params(c) for c in code),
    }
    for b, n in uses.items():
        if kt.get(b) == n:
            print(f"ok   --lang both: {b} {n} = its uses in the {len(code)} Kotlin files")
        else:
            fails += 1
            print(f"FAIL --lang both: {b} counts {kt.get(b)}, its uses in the {len(code)} Kotlin files are {n}")
    return 1 if fails else 0


if __name__ == "__main__":
    sys.exit(main())
