#!/usr/bin/env python3
"""M6-F6b: one CLI install per planted lift patch. Usage: variant.py <install> <compiled dir> <stems file> <out>

<stems file> has one line `<variant> <Stem>` per patch, Stem the touched file of achates/lift (one per patch, run.sh checks it). For
each, <out>/<variant>/ is the install with its own copy of the launcher, every jar of lib/ but the lift jar linked, and a lift jar
whose classes of that file (achates/lift/<Stem>.class and <Stem>$*.class) are the compiled patched ones and every other entry the
install's, byte for byte. The patched file must give the same class names as the install's jar, and its top class other bytes.
"""
import os
import re
import shutil
import sys
import zipfile


def main():
    install, compiled, stems, out = sys.argv[1:5]
    lib = os.path.join(install, "lib")
    lift = os.path.join(lib, "lift-0.1.0.jar")
    bad = 0
    for line in open(stems, encoding="utf-8"):
        if not line.strip():
            continue
        variant, stem = line.split()
        pattern = re.compile(r"achates/lift/" + re.escape(stem) + r"(\$[^/]*)?\.class")
        new = {}
        cdir = os.path.join(compiled, "achates", "lift")
        for name in os.listdir(cdir):
            if pattern.fullmatch("achates/lift/" + name):
                new["achates/lift/" + name] = open(os.path.join(cdir, name), "rb").read()
        with zipfile.ZipFile(lift) as z:
            old = {i.filename for i in z.infolist() if pattern.fullmatch(i.filename)}
            if old != set(new):
                print(f"FAIL {variant}: the patched {stem}.java gives classes {sorted(set(new) ^ old)} that the install's jar lacks or holds alone")
                bad += 1
                continue
            top = f"achates/lift/{stem}.class"
            if z.read(top) == new[top]:
                print(f"FAIL {variant}: {top} is the install's, byte for byte (the patch changed nothing)")
                bad += 1
                continue
            vdir = os.path.join(out, variant)
            os.makedirs(os.path.join(vdir, "bin"))
            os.makedirs(os.path.join(vdir, "lib"))
            shutil.copy2(os.path.join(install, "bin", "achates"), os.path.join(vdir, "bin", "achates"))
            for jar in os.listdir(lib):
                if jar != "lift-0.1.0.jar":
                    os.symlink(os.path.join(lib, jar), os.path.join(vdir, "lib", jar))
            with zipfile.ZipFile(os.path.join(vdir, "lib", "lift-0.1.0.jar"), "w", zipfile.ZIP_DEFLATED) as w:
                for info in z.infolist():
                    w.writestr(info, new.get(info.filename) or z.read(info.filename))
        print(f"ok   {variant}: lift jar with {len(new)} class(es) of {stem}.java replaced")
    return 1 if bad else 0


if __name__ == "__main__":
    sys.exit(main())
