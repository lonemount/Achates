#!/usr/bin/env python3
"""Fetch the catalog's historical source evidence into build/, never the memo store."""
import hashlib
from pathlib import Path
from urllib.request import urlopen

ROOT = Path("build/m6-t5/history")
ARTIFACTS = [
    ("kotlin-runtime", "1.0.0", ""),
    ("kotlin-runtime", "1.0.0", "-sources"),
    ("kotlin-runtime", "1.0.7", ""),
    ("kotlin-stdlib", "1.0.0", ""),
    ("kotlin-stdlib", "1.1.0", ""),
    ("kotlin-stdlib", "1.1.0", "-sources"),
    ("kotlin-stdlib", "1.3.50", ""),
    ("kotlin-stdlib", "1.3.60", ""),
    ("kotlin-stdlib", "1.3.60", "-sources"),
    ("kotlin-stdlib", "1.3.61", ""),
    ("kotlin-stdlib", "1.3.70", ""),
    ("kotlin-stdlib", "1.3.72", ""),
    ("kotlin-stdlib", "1.3.72", "-sources"),
    ("kotlin-stdlib", "1.4.0", ""),
    ("kotlin-stdlib", "1.4.0", "-sources"),
]

if __name__ == "__main__":
    ROOT.mkdir(parents=True, exist_ok=True)
    print("artifact\tsha256\turl")
    for artifact, version, suffix in ARTIFACTS:
        name = f"{artifact}-{version}{suffix}.jar"
        url = f"https://repo.maven.apache.org/maven2/org/jetbrains/kotlin/{artifact}/{version}/{name}"
        path = ROOT / name
        if not path.exists():
            with urlopen(url, timeout=30) as response:
                path.write_bytes(response.read())
        print(f"{name}\t{hashlib.sha256(path.read_bytes()).hexdigest()}\t{url}")
