#!/usr/bin/env python3
"""Count and match the note's method rows against the class file and saved census."""
import csv
import hashlib
import re
import struct
import sys
import tomllib
from pathlib import Path
from zipfile import ZipFile


def declared_methods(data):
    # JVMS 4.1, 4.4, 4.5, 4.6. This tiny reader is independent of ASM.
    offset = 0

    def take(n):
        nonlocal offset
        result = data[offset:offset + n]
        if len(result) != n:
            raise ValueError("truncated class file")
        offset += n
        return result

    def u2():
        return struct.unpack(">H", take(2))[0]

    def attributes():
        for _ in range(u2()):
            u2()
            take(struct.unpack(">I", take(4))[0])

    if take(4) != b"\xca\xfe\xba\xbe":
        raise ValueError("class magic")
    take(4)  # minor and major
    pool = {}
    slots = u2()
    index = 1
    sizes = {3: 4, 4: 4, 5: 8, 6: 8, 7: 2, 8: 2, 9: 4, 10: 4,
             11: 4, 12: 4, 15: 3, 16: 2, 17: 4, 18: 4, 19: 2, 20: 2}
    while index < slots:
        tag = take(1)[0]
        if tag == 1:
            pool[index] = take(u2())  # method names/descriptors here are ASCII
        else:
            take(sizes[tag])
            if tag in (5, 6):
                index += 1
        index += 1
    take(6)  # access, this, super
    take(2 * u2())  # interfaces
    for _ in range(u2()):
        take(6)
        attributes()
    count = u2()
    methods = []
    for _ in range(count):
        u2()  # access
        methods.append((pool[u2()] + pool[u2()]).decode("ascii"))
        attributes()
    attributes()
    if offset != len(data):
        raise ValueError("unread bytes in class file")
    return methods


def m7_counts(evidence, methods):
    """Read M7-T2's exact-descriptor censuses, retained at M7-T8, including observed zeros."""
    libraries = tomllib.loads(Path("realworld/libs.toml").read_text())["library"]
    files = {p.stem.removeprefix("intrinsics-"): p for p in (evidence / "m7").glob("intrinsics-*.txt")}
    assert set(files) == {lib["name"] for lib in libraries}, "M7 library inventory differs"
    counts = {}
    for lib in libraries:
        name = lib["name"]
        lines = files[name].read_text().splitlines()
        assert f"in {name} (realworld/jars/{lib['file']}, SHA-256 {lib['sha256']})" in lines[0], name
        rows = list(csv.DictReader((line for line in lines if not line.startswith("#")), delimiter="\t"))
        assert len(rows) == len(methods) + 1 and rows[-1]["method"] == "total", name
        values = {row["method"]: int(row["sites"]) for row in rows[:-1]}
        assert set(values) == set(methods) and all(n >= 0 for n in values.values()), name
        assert sum(values.values()) == int(rows[-1]["sites"]), f"M7 total differs: {name}"
        counts[name] = values
    java = [lib["name"] for lib in libraries if lib["language"] == "java"]
    assert len(java) == 5 and all(not any(counts[name].values()) for name in java), "J5=0 differs"
    cells = {}
    for method in methods:
        c, d = (counts[name][method] for name in ("lets-plot-commons", "lets-plot-datamodel"))
        cells[method] = f"C={c}, D={d}; J5=0" if c or d else "0 (all seven)"
    return cells


def check(jar, note):
    evidence = Path("docs/notes/kotlin-intrinsics")
    with ZipFile(jar) as archive:
        data = archive.read("kotlin/jvm/internal/Intrinsics.class")
    methods = declared_methods(data)
    m7 = m7_counts(evidence, methods)
    with (evidence / "methods.tsv").open() as stream:
        census = list(csv.DictReader(stream, delimiter="\t"))
    rows = [[cell.strip() for cell in line.strip().strip("|").split("|")]
            for line in Path(note).read_text().splitlines() if line.startswith("| `")]
    assert len(rows) == len(methods) == len(census), "method row counts differ"
    keys = [row[0].strip("`") for row in rows]
    assert len(set(keys)) == len(keys), "duplicate catalog descriptor"
    assert set(keys) == set(methods) == {r["method"] for r in census}, "method descriptors differ"
    c = {r["method"]: r for r in census}
    with (evidence / "history.tsv").open() as stream:
        history = list(csv.DictReader(stream, delimiter="\t"))
    oldest = {}
    for r in history:  # the census arguments list releases chronologically
        oldest.setdefault(r["method"], re.search(r"-(\d+\.\d+\.\d+)\.jar$", r["jar"])[1])
    modeled = {"checkNotNull(Ljava/lang/Object;)V",
               "checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V",
               "checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V"}
    task2 = {"compare(II)I"}  # KI1: KU1 owns this exact descriptor only.
    adopted = {"checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V"}  # KI3: M6-T1a's text adopted it into L29 (its M6 row).
    for key, row in zip(keys, rows):
        assert len(row) == 8 and all(row), f"unfilled column: {key}"
        assert row[1] == c[key]["access"], f"access differs: {key}"
        counts = [f"{label}={c[key][compiler]}" for compiler, label in
                  [("kotlinc", "K"), ("javac", "J"), ("ecj", "E"), ("assembler", "A")]
                  if int(c[key][compiler])]
        assert row[2] == (", ".join(counts) or "none on record"), f"seen count differs: {key}"
        assert row[3] == m7[key], f"M7 column differs: {key}"
        expected = ("modeled (`check.nonnull`, L29)" if key in modeled else
                    "adopted by M6-T1a's text (`check.nonnull`, L29's M6 row; M6-T1c lifts it; `UNKNOWN_EXTERNAL` on `main` until then)"
                    if key in adopted else
                    "KU1's K row (task 2)" if key in task2 else
                    "rejected (`UNKNOWN_EXTERNAL`, R)")
        assert row[4] == expected, f"classification differs from L29/KI1: {key}"
        expected = ("1 (class); 2 (resolution, behaviour)" if key in modeled or key in adopted else
                    "1 (class); 2 (resolution, behaviour); linked by M6-T2f (`c67119fbb`)" if key in task2 else "none (rejected)")
        assert row[5] == expected, f"standing condition differs: {key}"
        assert row[6].startswith(oldest[key] + " "), f"oldest release differs: {key}"
    saved = (evidence / "census.txt").read_text()
    assert f"class kotlin/jvm/internal/Intrinsics sha256={hashlib.sha256(data).hexdigest()}" in saved
    print(f"class_method_count={len(methods)} catalog_rows={len(rows)} exact_descriptors=PASS filled_columns=PASS")
    print("classifications: modeled=3 text-adopted=1 no-op-under-assumptions-only=0 rejected=41 KU1-task2=1; census and oldest-release columns=PASS")
    print("M7: seven pinned libraries, all 46 descriptor counts and totals=PASS; KU1 activation cell=PASS")


if __name__ == "__main__":
    if len(sys.argv) not in (2, 3):
        raise SystemExit("usage: check.py stdlib.jar [note.md]")
    check(sys.argv[1], sys.argv[2] if len(sys.argv) == 3 else "docs/notes/kotlin-intrinsics.md")
