#!/usr/bin/env python3
"""One javac/CLI observation of F1 and its package neighbours, with no fixture writes."""
import json
from pathlib import Path
import subprocess
import tempfile

root = Path.cwd()
with tempfile.TemporaryDirectory(prefix="achates-f3-round1-") as scratch:
    for package in ["java.foo", "java", "javax.foo"]:
        directory = Path(scratch) / package
        directory.mkdir()
        holder, reader, cp, out = directory / "K.java", directory / "R.java", directory / "cp", directory / "out.json"
        cp.mkdir()
        holder.write_text(f"package {package}; public class K {{ public static final int F; static {{ F = 3; }} }}\n")
        reader.write_text(f"package p; public class R {{ public static int f() {{ return {package}.K.F + 1; }} }}\n")
        subprocess.run(["javac", "--release", "21", "-g", "-d", str(cp), str(holder), str(reader)], check=True)
        command = [str(root / "bin/achates"), "extract", "--compiler", "javac", "--classpath", str(cp), "--entry", "p.R#f()I", "--out", str(out)]
        result = subprocess.run(command, capture_output=True, text=True)
        print(f"{package}.K: exit={result.returncode}; document={out.exists()}")
        if result.stdout.strip():
            print(result.stdout.strip())
        if result.stderr.strip():
            print(result.stderr.strip())
        assert result.returncode == 0 and out.exists(), package
        text = out.read_text()
        print(json.dumps(json.loads(text), ensure_ascii=True, sort_keys=True))
        if package != "javax.foo":
            assert "CLINIT_SIDE_EFFECT" in text, package
        else:
            assert "CLINIT_SIDE_EFFECT" not in text and '"3"' in text, package
