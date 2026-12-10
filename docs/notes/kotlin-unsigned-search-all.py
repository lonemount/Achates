#!/usr/bin/env python3
"""M6-T2a round-2 inventory: every tracked file, no path/suffix/type filter.

This read-only search pins the trees before the repair. Candidate discovery
includes binary blobs and expected files. Headers are retained in full where
present; interpreting a candidate is the accompanying note's responsibility.
"""
import subprocess


def git(*args):
    return subprocess.check_output(["git", *args])


snapshots = [
    ("M6-T2a review round 1", "31d5529e"),
    ("main", "4927fbcd"),
    ("M6-F1", "1fa17634"), ("M6-F2", "03ab940f"),
    ("M6-F4", "3d975ba3"), ("M6-F5", "934da4d0"),
    ("M6-T1a", "054389b9"), ("M6-T3a", "f7df5da5"),
    ("M6-T4a", "1d75b373"), ("M6-T5", "c4f6270d"),
]
patterns = {
    "unsigned": r"UByte|UShort|UInt|ULong|toU(Byte|Short|Int|Long)|"
                r"divideUnsigned|remainderUnsigned|compareUnsigned|toUnsignedLong|"
                r"UnsignedKt|[0-9][uU]([lL])?",
    "class-path": r"[Cc]lass.?[Pp]ath|Multi-Release|META-INF/|INDEX[.]LIST|"
                  r"module-info|ACC_MODULE|CAFEBABE|defineClass|createSymbolicLink|"
                  r"Jar(OutputStream|Entry|File)|Zip(OutputStream|Entry|File)|"
                  r"backslash|wrong.name|Junk[.]class|package kotlin[.;/ ]|"
                  r"[.]class.*kotlin/|kotlin/(jvm/internal/Intrinsics|"
                  r"KotlinNullPointerException|UInt[$]Companion)",
}
seen = {}
print("Scope: every tracked file; no path, suffix or file-type filter; -a includes binary blobs.")
print("Patterns:")
for kind, rx in patterns.items():
    print(f"  {kind}: {rx}")
print("Snapshots (later files need another inventory):")
for label, ref in snapshots:
    tree = git("rev-parse", ref).decode().strip()
    print(f"  {label}: {tree}")
    entries = git("ls-tree", "-r", "-z", tree).split(b"\0")
    blobs = {}
    for entry in entries:
        if entry:
            meta, path = entry.split(b"\t", 1)
            blobs[path.decode()] = meta.split()[2].decode()
    for kind, rx in patterns.items():
        found = subprocess.run(
            ["git", "grep", "-a", "-l", "-z", "-E", rx, tree],
            capture_output=True,
        )
        if found.returncode not in (0, 1):
            raise RuntimeError(found.stderr.decode(errors="replace"))
        for hit in found.stdout.split(b"\0"):
            if not hit:
                continue
            path = hit.split(b":", 1)[1].decode()
            key = (path, blobs[path])
            item = seen.setdefault(key, {"trees": [], "kinds": set()})
            if label not in item["trees"]:
                item["trees"].append(label)
            item["kinds"].add(kind)

print("\nCandidates (identical path/blobs across trees once; TSV):")
print("path\tblob\tcategories\ttrees")
marked = 0
for (path, blob), item in sorted(seen.items()):
    print("\t".join([path, blob, ",".join(sorted(item["kinds"])), "; ".join(item["trees"])]))
    source = git("cat-file", "blob", blob)
    lines = source.decode(errors="replace").splitlines()
    if lines and lines[0] == "// achates-fixture":
        marked += 1
        header = []
        for line in lines[1:]:
            if not line.startswith("//"):
                break
            header.append(line)
        selectors = [line.partition(":")[2].strip() for line in header if line.startswith("// method:")]
        print("  fixture selectors: " + (", ".join(selectors) if selectors else "* (file part)"))
        for line in header:
            print("  " + line)
print(f"\nTotals: {len(seen)} distinct matching path/blobs; {marked} with fixture headers.")
