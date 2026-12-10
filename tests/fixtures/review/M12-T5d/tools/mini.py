#!/usr/bin/env python3
"""A package keeping only the named methods' records and theorems of a generated package, the theorems one at a time
(`Elab.async false`) with `#print axioms` after each. Usage: mini.py <package dir> <out dir> <method id>..."""
import pathlib, re, shutil, sys

src, dst, keep = pathlib.Path(sys.argv[1]), pathlib.Path(sys.argv[2]), sys.argv[3:]
if dst.exists():
    shutil.rmtree(dst)
shutil.copytree(src, dst)
tv = (dst / "Tv.lean").read_text()
head, body = tv.split("\n-- tv-method: ", 1)
recs = re.findall(r'(-- tv-method: "([^"]+)"\n-- tv-kinds: [^\n]*\n-- tv-covered: (?:yes|no)\n(?:theorem [^\n]*\n  achates_tv\n)?)', "-- tv-method: " + body)
out = head.replace("-- Translation validation,", "set_option Elab.async false\n\n-- Translation validation,", 1)
found = []
for text, mid in recs:
    if mid in keep:
        out += "\n" + text
        found.append(mid)
if sorted(found) != sorted(keep):
    print(f"FAIL mini: records not found: {sorted(set(keep) - set(found))}"); sys.exit(1)
for text, mid in recs:
    if mid in keep:
        m = re.search(r"^theorem (\S+)\.tv", text, re.M)
        if m:
            out += f"\n#print axioms {m[1]}.tv"
(dst / "Tv.lean").write_text(out + "\n")
lf = (dst / "lakefile.toml").read_text()
lf = re.sub(r"^roots = .*$", 'roots = ["Types", "Consts", "Funs", "Ir", "Tv"]', lf, flags=re.M)
lf = re.sub(r"^defaultTargets = .*\n", "", lf, flags=re.M)
(dst / "lakefile.toml").write_text(lf)
