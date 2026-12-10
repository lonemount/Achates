#!/usr/bin/env bash
# C1-codecache probe: the live nmethods of one `jcmd <pid> Compiler.codelist` by owner, sized from the header to the end of the
# code (a lower bound of each nmethod's space: its data sections after the code are not counted).
# usage: build/cc/attrib.sh <codelist file>
python3 - "$1" <<'PY'
import re, sys, collections
pat = re.compile(r'^\d+ \d+ \d+ (\S+) \[0x([0-9a-f]+), 0x[0-9a-f]+ - 0x([0-9a-f]+)\]')
def owner(m):
    for pre, name in (("org.jetbrains.kotlin.", "kotlinc (org.jetbrains.kotlin.*)"), ("kotlin.", "Kotlin stdlib (kotlin.*)"),
                      ("com.sun.tools.javac.", "javac (com.sun.tools.javac.*)"), ("jdk.internal.", "JDK (java.*, jdk.*, sun.*)"),
                      ("org.eclipse.jdt.", "ECJ (org.eclipse.jdt.*)"), ("org.objectweb.asm.", "ASM"), ("achates.", "the tool (achates.*)"),
                      ("java.", "JDK (java.*, jdk.*, sun.*)"), ("javax.", "JDK (java.*, jdk.*, sun.*)"), ("jdk.", "JDK (java.*, jdk.*, sun.*)"),
                      ("sun.", "JDK (java.*, jdk.*, sun.*)"), ("com.sun.", "JDK (java.*, jdk.*, sun.*)"), ("picocli.", "other"), ("com.google.", "other")):
        if m.startswith(pre): return name
    return "other"
size = collections.Counter(); count = collections.Counter()
for line in open(sys.argv[1]):
    m = pat.match(line)
    if not m: continue
    s = int(m.group(3), 16) - int(m.group(2), 16)
    o = owner(m.group(1)); size[o] += s; count[o] += 1
total = sum(size.values())
print("owner\tnmethods\tKiB\tshare")
for o, s in size.most_common():
    print(f"{o}\t{count[o]}\t{s/1024:.0f}\t{100*s/total:.1f}%")
print(f"total\t{sum(count.values())}\t{total/1024:.0f}\t100%")
PY
