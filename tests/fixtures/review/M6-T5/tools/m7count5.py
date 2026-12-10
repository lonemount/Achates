#!/usr/bin/env python3
"""Reviewer's recount of KI2's M7 column (M7-T8, 2026-10-24): for each library of expected/m7-libs.tsv, the jar's SHA-256 is the
pin's, and the invocation instructions (invokevirtual, invokespecial, invokestatic, invokeinterface: JVMS 6.5) whose symbolic owner
is kotlin/jvm/internal/Intrinsics, in every method of every class file outside META-INF/, read with tools/classfile5.py and not with
the task's ASM census or its javap check, are the census file's line for each method, its total and its class count.

  m7count5.py <repo root> <jars dir> <expected dir>

Exit 0 when all agree, 1 on any FAIL, 3 when a jar is absent (run.sh skips the check then)."""
import hashlib
import struct
import sys
from collections import Counter
from pathlib import Path
from zipfile import ZipFile

sys.path.insert(0, str(Path(__file__).resolve().parent))
import classfile5 as cf5  # noqa: E402


def count(jar):
    sites, classes = Counter(), 0
    with ZipFile(jar) as z:
        for e in z.namelist():
            if not e.endswith(".class") or e.startswith("META-INF/"):
                continue
            cf = cf5.ClassFile(z.read(e))
            classes += 1
            for m in cf.methods:
                for pc, op in m.opcodes:
                    if op in cf5.INVOKES:
                        owner, name, desc = cf.member(struct.unpack_from(">H", m.code, pc + 1)[0])
                        if owner == cf5.INTRINSICS:
                            sites[name + desc] += 1
    return sites, classes


def census(path):
    lines = path.read_text().splitlines()
    body = lines[lines.index("method\tsites") + 1:]
    rows = dict(x.split("\t") for x in body if x and not x.startswith("#"))
    classes = next(int(x.split(": ")[1]) for x in lines if x.startswith("# classes: "))
    return {k: int(v) for k, v in rows.items()}, classes


def main(root, jars, expected):
    root, jars, expected = Path(root), Path(jars), Path(expected)
    libs = [x.split("\t") for x in (expected / "m7-libs.tsv").read_text().splitlines() if x and not x.startswith("#")]
    absent = [jar for _, _, _, jar, _, _ in libs if not (jars / jar).is_file()]
    if absent:
        print(f"skip (absent from {jars}: {', '.join(absent)})")
        return 3
    fails = 0
    for label, name, version, jar, sha, classes in libs:
        got_sha = hashlib.sha256((jars / jar).read_bytes()).hexdigest()
        if got_sha != sha:
            print(f"FAIL {jar}: SHA-256 {got_sha}, not the pin's {sha}")
            fails += 1
            continue
        sites, n = count(jars / jar)
        rows, cls = census(root / "docs/notes/kotlin-intrinsics/m7" / f"intrinsics-{name}.txt")
        total = rows.pop("total", None)
        bad = [f"{k}: census {rows.get(k, 0)}, recount {sites.get(k, 0)}" for k in sorted(set(rows) | set(sites)) if rows.get(k, 0) != sites.get(k, 0)]
        if total != sum(sites.values()):
            bad.append(f"total: census {total}, recount {sum(sites.values())}")
        if not (cls == n == int(classes)):
            bad.append(f"class files: census {cls}, recount {n}, pin {classes}")
        if bad:
            print(f"FAIL {name} ({label}): " + "; ".join(bad[:4]))
            fails += 1
        else:
            print(f"ok {name} ({label}): {sum(sites.values())} sites in {n} class files, each method's count the census file's")
    return 1 if fails else 0


if __name__ == "__main__":
    sys.exit(main(*sys.argv[1:4]))
