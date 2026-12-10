#!/usr/bin/env python3
"""Read-only, pinned-source inventory for M6-T2a's rule-3(c) text.

Run from the repository root. git grep discovers candidates; full headers and
probe declarations are retained, so unnamed/default parts are not dropped.
No fixture is compiled, run, edited or given a new verdict.
"""
import re
import subprocess


def git(*args):
    return subprocess.check_output(["git", *args], text=True)


snapshots = [
    ("M6-T2a before text", "8b24cf10"),
    ("M6-F1", "1fa17634"), ("M6-F2", "03ab940f"),
    ("M6-F4", "3d975ba3"), ("M6-F5", "934da4d0"),
    ("M6-T1a", "1548d2e8"), ("M6-T3a", "f7df5da5"),
    ("M6-T4a", "8dcd6a19"), ("M6-T5", "c4f6270d"),
]
patterns = {
    "unsigned": r"UByte|UShort|UInt|ULong|toU(Byte|Short|Int|Long)|"
                r"divideUnsigned|remainderUnsigned|compareUnsigned|toUnsignedLong|"
                r"UnsignedKt|[0-9][uU]([lL])?",
    "index-or-shadow": r"Multi-Release|META-INF/versions|Class-Path|INDEX[.]LIST|"
                       r"module-info|ACC_MODULE|CAFEBABE|defineClass|createSymbolicLink|"
                       r"package kotlin[.;/ ]|[.]class.*kotlin/|"
                       r"kotlin/(jvm/internal/Intrinsics|KotlinNullPointerException|UInt[$]Companion)",
}
seen = {}
print("Snapshots (committed trees only; later files require a new inventory):")
for label, ref in snapshots:
    print(f"  {label}: {git('rev-parse', ref).strip()}")
    for kind, rx in patterns.items():
        found = subprocess.run(
            ["git", "grep", "-l", "-E", rx, ref, "--",
             "tests/fixtures", "conformance/cases"],
            text=True, capture_output=True,
        )
        if found.returncode not in (0, 1):
            raise RuntimeError(found.stderr)
        for hit in found.stdout.splitlines():
            path = hit.split(":", 1)[1]
            if "/expected/" in path or not path.endswith((".java", ".kt", ".asm", ".py", ".sh")):
                continue
            source = git("show", ref + ":" + path)
            key = (path, git("rev-parse", ref + ":" + path).strip())
            item = seen.setdefault(key, {"source": source, "snapshots": [], "kinds": set()})
            if label not in item["snapshots"]:
                item["snapshots"].append(label)
            item["kinds"].add(kind)

marked = 0
probes = 0
print("\nDiscovered files (identical blobs across branches shown once):")
for (path, blob), item in sorted(seen.items()):
    source = item["source"]
    print(f"\n{path} [{blob}]")
    print("  kinds: " + ", ".join(sorted(item["kinds"])))
    print("  trees: " + ", ".join(item["snapshots"]))
    lines = source.splitlines()
    if lines and lines[0] == "// achates-fixture":
        marked += 1
        header = []
        for line in lines[1:]:
            if not line.startswith("//"):
                break
            header.append(line)
        selectors = [line.partition(":")[2].strip() for line in header if line.startswith("// method:")]
        print("  fixture selectors: " + (", ".join(selectors) if selectors else "* (file part)"))
        # Keep every header line, not only a regex-selected method or verdict.
        for line in header:
            print("  " + line)
    else:
        probes += 1
        print("  no fixture marker (probe/driver/helper, not a verdict part)")
        if "/tools/" not in path and path.endswith(".kt"):
            names = re.findall(r"^\s*(?:private\s+)?fun\s+(?:<[^>]*>\s*)?([^\s(]+)", source, re.M)
            print("  declarations: " + ", ".join(names))
print(f"\nTotals: {marked} marked source blobs; {probes} unmarked probe/driver/helper blobs.")
