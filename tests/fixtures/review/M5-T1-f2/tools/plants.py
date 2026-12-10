#!/usr/bin/env python3
"""The power of tools/Probe1f2.java (run.sh --deep).

Each plant is a copy of one class of frontend/lift with one rule of CF1 to CF4, or of CF3's reach, changed; it is compiled in a scratch
directory that goes first on the class path, and the probes must fail on every plant. Usage:
    plants.py <repo root> <scratch> <compiled tools dir> <lib dir>
Reads frontend/lift/src/main/java/achates/lift/{ClassFiles,World,Lifter}.java (the gate part of the set does not).
"""
import os
import subprocess
import sys

PLANTS = [
    ("cf1-off", "ClassFiles", "if (!Arrays.equals(bytes, start, payload.limit, standard, 0, standard.length)) {", "if (false) {"),
    ("cf1-nul-one-byte", "ClassFiles", "if (ch >= 1 && ch <= 0x7f) {", "if (ch <= 0x7f) {"),
    ("cf2-off", "ClassFiles", "if (!seen.add(member)) {", "if (false) {"),
    ("cf4-off", "ClassFiles", "if (first != 0 && (major < first || (major == first && minor < firstMinor))) {", "if (false) {"),
    ("cf4-minor-ignored", "ClassFiles", "int firstMinor = first == 45 ? 3 : 0;", "int firstMinor = 0;"),
    ("cf4-code-not-walked", "ClassFiles", 'if (location == Location.METHOD && name.equals("Code")) {', "if (false) {"),
    ("cf4-record-not-walked", "ClassFiles", '} else if (location == Location.CLASS && name.equals("Record")) {', "} else if (false) {"),
    ("cf4-nest-at-54", "ClassFiles", 'case "NestHost", "NestMembers" -> 55;', 'case "NestHost", "NestMembers" -> 54;'),
    ("cf3-no-index-in-m3", "World", "if (indexed) {", "if (!objects || indexed) {"),
    ("cf3-no-index-in-lift", "Lifter", "world.index(); // CF3 applies to the historical straight-line API too.", ""),
    # Round 2 (section 5b): the index leaves a class-path file unread because of its name. Since M6-T2g the index is PathIndex, which
    # reads every candidate of every element through the shared reader (2.6, "Stops and their order"), so the plants are there: a
    # candidate skipped when its path is a class of any module of the image (jrt:/modules), and one skipped by the prefix jdk/. (Until
    # M6-T2g they were World.jdkClass by the whole image and World.index skipping every jdk/ name: the stop then was World.index's.)
    ("cf3-jdk-by-whole-image", "PathIndex", "        boolean magic = magic(bytes);",
     "        if (relative.endsWith(\".class\")) { try (java.util.stream.Stream<java.nio.file.Path> s = java.nio.file.Files.list("
     "java.nio.file.FileSystems.getFileSystem(java.net.URI.create(\"jrt:/\")).getPath(\"/modules\")))"
     " { if (s.anyMatch(m -> java.nio.file.Files.exists(m.resolve(relative)))) { return; } } catch (java.io.IOException e) { } }\n"
     "        boolean magic = magic(bytes);"),
    ("cf3-skip-jdk-prefix", "PathIndex", "        boolean magic = magic(bytes);",
     '        if (relative.startsWith("jdk/")) { return; }\n        boolean magic = magic(bytes);'),
    # M6-G3's reviewer step on the sets (docs/notes/m6-g3.md 8): the reader without UD1 (an entry cut inside a character decoded past its
    # end, so the stop names no rule). Its sign is no FAIL line but the count of mutants "stopped under another rule than the second
    # reading's first" (expected/summary.txt, line 22: 0 with UD1, 19 without): this plant alone is seen when the summary leaves the pin.
    ("ud1-off", "ClassFiles",
     "                int b = bytes[payload.at] & 0xff;\n"
     "                int width = (b & 0x80) == 0 ? 1 : (b & 0xe0) == 0xc0 ? 2 : 3;\n"
     "                if (width > payload.limit - payload.at) {\n"
     "                    break; // The re-encoding comparison below rejects this incomplete entry by CF1.\n"
     "                }\n"
     "                payload.u1();\n",
     "                int b = payload.u1();\n", "summary"),
]
PIN = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "expected", "summary.txt")
JVM = ["-XX:ActiveProcessorCount=1", "-XX:TieredStopAtLevel=1", "-XX:+UseSerialGC", "-XX:-UsePerfData"]


def main():
    root, tmp, tools, lib = sys.argv[1:5]
    src = os.path.join(root, "frontend/lift/src/main/java/achates/lift")
    seen = missed = 0
    for name, cls, text, replacement, *by in PLANTS:
        d = os.path.join(tmp, "plant-" + name)
        for sub in ("src/achates/lift", "cls", "work"):
            os.makedirs(os.path.join(d, sub), exist_ok=True)
        original = open(os.path.join(src, cls + ".java")).read()
        if original.count(text) != 1:
            print(f"FAIL plant {name}: the planted text is not in {cls}.java once (the plant must be updated)")
            missed += 1
            continue
        planted = os.path.join(d, "src/achates/lift", cls + ".java")
        open(planted, "w").write(original.replace(text, replacement))
        c = subprocess.run(["javac", "-J-XX:ActiveProcessorCount=1", "-nowarn", "-proc:none", "-cp", lib + "/*", "-d",
                            os.path.join(d, "cls"), planted], capture_output=True, text=True)
        if c.returncode != 0:
            print(f"FAIL plant {name}: does not compile: {c.stderr[:300]}")
            missed += 1
            continue
        r = subprocess.run(["java", *JVM, "-Xmx1g", "-Xss16m", "-cp", os.path.join(d, "cls") + ":" + tools + ":" + lib + "/*",
                            "review.Probe1f2", root, os.path.join(d, "work")], capture_output=True, text=True)
        failing = [line for line in r.stdout.splitlines() if line.startswith("FAIL ")]
        moved = []
        if by == ["summary"]:   # seen when the probe's summary is not the gate's pin (the probe runs here without --deep)
            summary = os.path.join(d, "work", "summary.txt")
            got = open(summary).read().splitlines() if os.path.isfile(summary) else ["(no summary)"]
            want = open(PIN).read().splitlines()
            moved = [f"line {i + 1}: {g[:150]}" for i, (w, g) in enumerate(zip(want, got)) if w != g] + (["the length"] if len(want) != len(got) else [])
        if failing:
            print(f"ok   plant {name} seen: {len(failing)} FAIL line(s), the first: {failing[0][:170]}")
            seen += 1
        elif moved:
            print(f"ok   plant {name} seen: the summary leaves expected/summary.txt at {len(moved)} line(s), the first {moved[0]}")
            seen += 1
        else:
            print(f"FAIL plant {name} not seen: the probes pass with it (exit {r.returncode})")
            missed += 1
    print(f"plants: {seen} seen, {missed} missed")
    sys.exit(0 if missed == 0 else 1)


if __name__ == "__main__":
    main()
