#!/usr/bin/env python3
"""M7-T1: the dependencies a pom declares. usage: python3 -I deps.py POM...
One line per dependency: pom  group:artifact:version  scope  optional. Scope defaults to compile."""
import sys, xml.etree.ElementTree as ET
NS = "{http://maven.apache.org/POM/4.0.0}"
def t(e, name):
    x = e.find(NS + name)
    return (x.text or "").strip() if x is not None else ""
for p in sys.argv[1:]:
    root = ET.parse(p).getroot()
    lic = [t(l, "name") + " | " + t(l, "url") for l in root.findall(f"{NS}licenses/{NS}license")]
    parent = root.find(NS + "parent")
    print(f"{p}  licenses={lic}  parent={t(parent,'groupId')+':'+t(parent,'artifactId')+':'+t(parent,'version') if parent is not None else '-'}")
    deps = root.findall(f"{NS}dependencies/{NS}dependency")
    if not deps: print(f"{p}  (no dependencies)")
    for d in deps:
        print(f"{p}  {t(d,'groupId')}:{t(d,'artifactId')}:{t(d,'version')}  scope={t(d,'scope') or 'compile'}  optional={t(d,'optional') or 'false'}")
