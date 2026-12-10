#!/usr/bin/env python3
"""The power of tools/Review1d.java (run.sh --deep).

Each plant is a copy of one class of frontend/lift with one rule of L38 or 2.7 changed; it is compiled in a scratch directory that goes
first on the class path, and the judge must print a FAIL block that the unplanted run does not print. Usage:
    plants1d.py <repo root> <scratch> <compiled tools dir> <lib dir> <baseline output>
Reads frontend/lift/src/main/java/achates/lift/{ExtractedConstants,ConstantGrammar,ConstantValues,ConstantExtraction,Code}.java (the
gate part of the set does not). The baseline output is the unplanted judge's stdout with the same arguments. A plant with a mode is
judged by run.sh's check of that mode instead (round 2): "interrupt" (Review1d --env interrupt 50 must not say ok) and "docs" (Review1d
--env docs under two configurations of L38.4's list must not give one hash).
"""
import os
import subprocess
import sys

PLANTS = [
    # D1 (L38.1): access and the reference
    ("d1-private-as-package", "ExtractedConstants", "return (flags & Opcodes.ACC_PRIVATE) != 0 ? reader.equals(holder) : samePackage;", "return samePackage;"),
    ("d1-class-access-off", "ExtractedConstants", "if (field == null || (holder.access & Opcodes.ACC_PUBLIC) == 0 && !samePackage", "if (field == null"),
    # D2 (L38.2): the order, the class clauses, the writer scan
    ("d2-mutable-as-clinit", "ExtractedConstants", 'if ((field.access & (Opcodes.ACC_STATIC | Opcodes.ACC_FINAL)) != (Opcodes.ACC_STATIC | Opcodes.ACC_FINAL)) {\n            return one("MUTABLE_STATIC", null);',
     'if ((field.access & (Opcodes.ACC_STATIC | Opcodes.ACC_FINAL)) != (Opcodes.ACC_STATIC | Opcodes.ACC_FINAL)) {\n            return one("CLINIT_SIDE_EFFECT", null);'),
    ("d2-superinterface-allowed", "ExtractedConstants", " || !holder.interfaces.isEmpty()) {", ") {"),
    ("d2-writer-by-owner", "ExtractedConstants", "f.name.equals(field.name) && f.desc.equals(field.desc)) {", "f.owner.equals(holder.name) && f.name.equals(field.name) && f.desc.equals(field.desc)) {"),
    ("d2-writer-by-name", "ExtractedConstants", "f.name.equals(field.name) && f.desc.equals(field.desc)) {", "f.name.equals(field.name)) {"),
    # the names (L38.5) and the version (L38.4)
    ("names-field-off", "ExtractedConstants", "if (!World.className(holder.name) || !MethodIds.validPart(field.name)) {", "if (!World.className(holder.name)) {"),
    ("version-50-minor-0", "ExtractedConstants", "(holder.version & 0xffff) == 50", "holder.version == 50"),
    # D3 (L38.3): the grammar
    ("d3-backward-branch", "ConstantGrammar", "if (t <= branch || t >= code.size()) {", "if (t < 0 || t >= code.size()) {"),
    ("d3-wide-allowed", "ConstantGrammar", "if (code.rawOpcode[i] == 0xc4 || !instruction(cn, code, i)) {", "if (!instruction(cn, code, i)) {"),
    ("d3-ldc-any-tag", "ConstantGrammar", "case Opcodes.LDC -> (code.rawOpcode[i] == 0x12 || code.rawOpcode[i] == 0x13) && code.poolTag[i] == 3", "case Opcodes.LDC -> (code.rawOpcode[i] == 0x12 || code.rawOpcode[i] == 0x13)"),
    ("d3-bound-2048", "ConstantGrammar", "if (total.compareTo(BigInteger.valueOf(ELEMENT_BOUND)) > 0) {", "if (total.compareTo(BigInteger.valueOf(2048)) > 0) {"),
    ("d3-putstatic-any-field", "ConstantGrammar", "yield f.owner.equals(cn.name) && cn.fields.stream().anyMatch(d -> d.name.equals(f.name) && d.desc.equals(f.desc) && field(d));", "yield f.owner.equals(cn.name);"),
    ("d3-call-allowed", "ConstantGrammar", "Opcodes.ARRAYLENGTH, Opcodes.RETURN -> true;", "Opcodes.ARRAYLENGTH, Opcodes.RETURN, Opcodes.INVOKESTATIC, Opcodes.NOP -> true;"),
    # D5 and 2.7: the walk, the attribution, the values
    ("d5-sharing-off", "ConstantValues", "shared |= node.incoming > 1;", "shared |= node.incoming > 2;"),
    ("d5-null-at-root-only", "ConstantValues", "nulls |= node.hasNull;", "nulls |= node == root && node.hasNull;"),
    ("d5-boolean-inverted", "ConstantValues", 'case "Z" -> value instanceof Boolean b ? b ? "1" : "0" : null;', 'case "Z" -> value instanceof Boolean b ? b ? "0" : "1" : null;'),
    ("d5-char-signed", "ConstantValues", 'case "C" -> value instanceof Character c ? Integer.toString(c) : null;', 'case "C" -> value instanceof Character c ? Integer.toString((short) c.charValue()) : null;'),
    # L38.4: a failure to define, link, initialize or read D is CLINIT_SIDE_EFFECT
    ("d4-failure-as-null", "ConstantExtraction", "return ConstantValues.failed(keys.stream().map(k -> new ConstantValues.Value(k, null)).toList(), \"CLINIT_SIDE_EFFECT\");",
     "return ConstantValues.failed(keys.stream().map(k -> new ConstantValues.Value(k, null)).toList(), \"NULL_ELEMENTS\");"),
    # round 2: the raw reading of an initializer (Code.readInitializer, the F1 repair), seen by the enc and dbg families
    ("r2-ldc-w-unmapped", "Code", "case 0x13, 0x14 -> 0x12;", "case 0x14 -> 0x12;"),
    ("r2-goto-w-unmapped", "Code", "case 0xc8 -> 0xa7;", ""),
    ("r2-switch-padding", "Code", "int pad = (4 - (pc + 1) % 4) % 4;", "int pad = (4 - pc % 4) % 4;"),
    ("r2-f1-reverted", "ConstantGrammar", "code = Code.readInitializer(id, bytes, mn);", "code = Code.read(id, bytes, mn);"),
    # round 2: an interrupted wait taken as a failure of D (a refusal), seen by --env interrupt. Since M5-F3b-f3 (5bd6a34b) read() takes a
    # failure of D that is no JVM answer as the tool's, so the same change now stops the run with an internal error that does not name
    # the interrupted wait: seen as a stop of the wrong kind, no longer as a refusal
    # M12-S4: since J1 of M5-T2-f1 the caller's interrupt ends at the analysis thread's wait and never reached this line (the plant was
    # seen by no run); --env interrupt now also interrupts the analysis thread while extraction's worker lives, until n runs met this wait
    ("r2-interrupt-as-refusal", "ConstantExtraction", 'throw LiftFailure.internal(id, "interrupted while waiting for constant extraction", e);', "return e;", "interrupt"),
    # round 2: a value that depends on the JVM's heap, seen by --env docs under two configurations of L38.4's list
    ("r2-value-by-heap", "ConstantValues", 'case "J" -> value instanceof Long l ? l.toString() : null;',
     'case "J" -> value instanceof Long l ? Long.toString(l + (Runtime.getRuntime().maxMemory() > (200L << 20) ? 0 : 1)) : null;', "docs"),
]
JVM = ["-XX:ActiveProcessorCount=1", "-XX:TieredStopAtLevel=1", "-XX:+UseSerialGC", "-XX:-UsePerfData"]


def blocks(text):
    """The FAIL blocks of the judge's output: a FAIL line and its indented detail lines, as one string each."""
    out, cur = set(), None
    for line in text.splitlines():
        if line.startswith("FAIL "):
            if cur is not None:
                out.add(cur)
            cur = line
        elif line.startswith("       ") and cur is not None:
            cur += "\n" + line
        else:
            if cur is not None:
                out.add(cur)
            cur = None
    if cur is not None:
        out.add(cur)
    return out


def main():
    root, tmp, tools, lib, baseline = sys.argv[1:6]
    args = sys.argv[6:]
    base = blocks(open(baseline).read())
    src = os.path.join(root, "frontend/lift/src/main/java/achates/lift")
    seen = missed = 0
    for name, cls, text, replacement, *mode in PLANTS:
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
        cp = os.path.join(d, "cls") + ":" + tools + ":" + lib + "/*"
        if mode == ["interrupt"]:
            r = subprocess.run(["java", *JVM, "-cp", cp, "Review1d", "--env", "interrupt", "50"], capture_output=True, text=True)
            got = (r.stdout.strip().splitlines() or [""])[-1]
            if got.startswith("env interrupt: ok "):
                print(f"FAIL plant {name} not seen: {got[:150]}")
                missed += 1
            else:
                print(f"ok   plant {name} seen: {got[:150]}")
                seen += 1
            continue
        if mode == ["docs"]:
            got = []
            for extra in ([], ["-Xmx96m"]):
                r = subprocess.run(["java", *JVM, *extra, "-cp", cp, "Review1d", "--env", "docs"], capture_output=True, text=True)
                got.append((r.stdout.strip().splitlines() or [""])[-1])
            if got[0] == got[1] and got[0].startswith("env docs: 121 documents, 0 stopped, sha256 "):
                print(f"FAIL plant {name} not seen: one hash under both configurations")
                missed += 1
            else:
                print(f"ok   plant {name} seen: {got[0][-20:]} and {got[1][-20:]}")
                seen += 1
            continue
        r = subprocess.run(["java", *JVM, "-Xmx1g", "-Xss16m", "-cp", cp, "Review1d", os.path.join(d, "work"), *args],
                           capture_output=True, text=True)
        new = sorted(blocks(r.stdout) - base)
        if new:
            print(f"ok   plant {name} seen: {len(new)} new FAIL block(s), the first: {new[0].splitlines()[0][:150]}")
            seen += 1
        else:
            print(f"FAIL plant {name} not seen: the judge prints no FAIL block that the unplanted run lacks (exit {r.returncode})")
            missed += 1
    print(f"plants: {seen} seen, {missed} missed")
    sys.exit(0 if missed == 0 else 1)


if __name__ == "__main__":
    main()
