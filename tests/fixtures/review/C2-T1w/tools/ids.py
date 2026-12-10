#!/usr/bin/env python3
# ids.py <classes dir> <Class>: the method ids of the class's static methods, from javap -p -s.
import re, subprocess, sys
out = subprocess.run(["javap", "-cp", sys.argv[1], "-p", "-s", sys.argv[2]], capture_output=True, text=True, check=True).stdout.split("\n")
for i, l in enumerate(out):
    m = re.match(r"\s+.*\bstatic\b.*?([A-Za-z_$][\w$]*)\(.*\);", l)
    if m and i + 1 < len(out) and "descriptor:" in out[i + 1]:
        print("%s#%s%s" % (sys.argv[2], m.group(1), out[i + 1].split("descriptor:")[1].strip()))
