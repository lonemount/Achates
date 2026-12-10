#!/usr/bin/env python3
"""Print every testcase of Gradle's JUnit XML files under a directory: file, classname, name, child elements (the result)."""
import sys, os, xml.etree.ElementTree as ET
d = sys.argv[1]
files = sorted(f for f in os.listdir(d)) if os.path.isdir(d) else []
if not files:
    print(f"(no xml under {d})")
for f in files:
    if not f.endswith('.xml'): continue
    t = ET.parse(os.path.join(d, f)).getroot()
    print(f"{f}: tests={t.get('tests')} skipped={t.get('skipped')} failures={t.get('failures')} errors={t.get('errors')}")
    for c in t.findall('testcase'):
        kids = [k.tag for k in c if k.tag not in ('system-out', 'system-err')]
        print(f"  {c.get('classname')} | {c.get('name')} | {','.join(kids) or 'pass'}")
