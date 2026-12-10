#!/usr/bin/env python3
"""Independently check M7-T2's retained Intrinsics site counts with the pinned javap."""
from collections import Counter
import csv
import hashlib
from pathlib import Path
import re
import subprocess
import tomllib
from zipfile import ZipFile


output = Path("build/m7-t8-javap")
output.mkdir(parents=True, exist_ok=True)
call = re.compile(r'^\s*\d+:\s*invoke\w+\s+.*// (?:InterfaceMethod|Method) '
                  r'kotlin/jvm/internal/Intrinsics\.(?:"([^"]+)"|([^:\s]+)):(\S+)')
libraries = tomllib.loads(Path("realworld/libs.toml").read_text())["library"]
for lib in libraries:
    jar = Path("realworld/jars") / lib["file"]
    assert hashlib.sha256(jar.read_bytes()).hexdigest() == lib["sha256"], jar
    with ZipFile(jar) as archive:
        classes = sorted(name[:-6].replace("/", ".") for name in archive.namelist()
                         if name.endswith(".class") and not name.startswith("META-INF/"))
    dump = output / (lib["name"] + ".txt")
    with dump.open("w") as stream:
        subprocess.run(["javap", "-classpath", str(jar), "-c", "-p", *classes],
                       stdout=stream, stderr=subprocess.STDOUT, check=True)
    actual = Counter()
    for line in dump.read_text().splitlines():
        if match := call.match(line):
            actual[(match[1] or match[2]) + match[3]] += 1
    saved = Path("docs/notes/kotlin-intrinsics/m7") / ("intrinsics-" + lib["name"] + ".txt")
    lines = saved.read_text().splitlines()
    assert f"# classes: {len(classes)}" in lines, lib["name"]
    rows = list(csv.DictReader((line for line in lines if not line.startswith("#")), delimiter="\t"))
    expected = {row["method"]: int(row["sites"]) for row in rows if row["method"] != "total"}
    assert dict(actual) == {key: n for key, n in expected.items() if n}, lib["name"]
    print(f"{lib['name']}: {len(classes)} classes, {sum(actual.values())} sites, all descriptors match")
print("seven-library javap cross-check: PASS")
