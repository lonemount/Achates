#!/usr/bin/env python3
"""M7-T1: class names a jar references outside itself, the JDK (java/, javax/, jdk/, sun/ prefixes) and the
pinned Kotlin standard library's packages, from every CONSTANT_Class entry and every class name in a field or
method descriptor of its class files (standing condition 1: linking finds each class it needs).
usage: python3 -I foreign.py STDLIB_JAR JAR [DEP_JAR...]   (prints owner-package counts and the referencing classes)"""
import os, re, sys, zipfile
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
src = open(os.path.join(os.path.dirname(os.path.abspath(__file__)), "census.py")).read().replace("\nmain()\n", "\n")
ns = {}; exec(compile(src, "census", "exec"), ns); ClassFile = ns["ClassFile"]
std = zipfile.ZipFile(sys.argv[1]); std_pkgs = {os.path.dirname(n) for n in std.namelist() if n.endswith(".class") and not n.startswith("META-INF/")}
own = set(); refs = {}
for jar in sys.argv[2:]:
    z = zipfile.ZipFile(jar)
    for n in z.namelist():
        if n.endswith(".class") and not n.startswith("META-INF/versions/"): own.add(n[:-6])
z = zipfile.ZipFile(sys.argv[2])
for n in z.namelist():
    if not n.endswith(".class") or n.startswith("META-INF/versions/"): continue
    data = z.read(n)
    if data[:4] != b"\xca\xfe\xba\xbe": continue
    cf = ClassFile(data); names = set()
    for i, e in enumerate(cf.cp):
        if e is None: continue
        # CONSTANT_Class entries hold an index to a Utf8; tell them from other u2 entries by re-reading the tag: simpler, collect all Utf8 that look like internal names or descriptors
    for e in cf.cp:
        if isinstance(e, str):
            for m in re.finditer(r"L([A-Za-z_$][\w$/]*);", e): names.add(m.group(1))
            if re.fullmatch(r"[A-Za-z_$][\w$]*(/[A-Za-z_$][\w$]*)+", e): names.add(e)
    for c in names:
        if c in own or c.startswith(("java/", "javax/", "jdk/", "sun/")) or os.path.dirname(c) in std_pkgs: continue
        refs.setdefault(c, set()).add(n)
by_pkg = {}
for c, users in refs.items(): by_pkg.setdefault(os.path.dirname(c), set()).update(users)
print(f"# {os.path.basename(sys.argv[2])}: {len(refs)} foreign class names in {len(by_pkg)} packages")
for p, users in sorted(by_pkg.items()):
    print(f"  {p}: classes {sorted(c for c in refs if os.path.dirname(c)==p)[:6]} referenced by {len(users)} class files, e.g. {sorted(users)[:3]}")
