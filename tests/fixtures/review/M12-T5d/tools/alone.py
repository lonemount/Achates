#!/usr/bin/env python3
"""The plant that must be judged in a package of its own: the row of expected/plants.tsv with use=alone (a marker helper's id in
both tables, `lean-1-id-in-both-tables`), applied to a copy of the control package whose Tv.lean keeps only the theorem of that
helper's caller (rv.Plant#useLen) and the helper's own `achates_tv_helper` line (decision "M12-T5d, marker helpers" items 10 to
19: the command refuses an id with a row of Ir.entries); a duplicate id refuses every reference call of a package (the two-table
parser of Tv/ReferenceCall.lean), so it cannot share the planted package. The command must fail with `achates_tv_helper: <id>: `
and the caller's theorem must fail. Since C2-T1n the tables are prepared by commands above the theorems, which the package
keeps (everything above the first record): the visit of Ir.helpers must stop at the repeated id (`tv.metadata.repeated_part`,
once, at its own line), and the helper's command and the caller's theorem must still fail. Usage: alone.py <control package dir> <out package dir> <set dir>; exit 0 when both fail, 1
when either raises no error or the package does not build."""
import pathlib, re, shutil, subprocess, sys

control, out, here = (pathlib.Path(a) for a in sys.argv[1:4])
root = here.resolve().parents[3]
if out.exists():
    shutil.rmtree(out)
shutil.copytree(control, out)
rows = [l.split("\t") for l in (here / "expected/plants.tsv").read_text().splitlines() if l and not l.startswith("#")]
alone = [r for r in rows if r[5] == "alone"]
if len(alone) != 1:
    print(f"FAIL plants.tsv: {len(alone)} rows with use=alone, expected one"); sys.exit(1)
patch, function, file, old, new, _ = alone[0]
old, new = old.replace("\\n", "\n"), new.replace("\\n", "\n")
text = (out / f"{file}.lean").read_text()
if text.count(old) != 1:
    print(f"FAIL {patch}: the old text is not exactly once in {file}.lean"); sys.exit(1)
(out / f"{file}.lean").write_text(text.replace(old, new))
tv = (out / "Tv.lean").read_text()
head, body = tv.split("\n-- tv-method: ", 1)
recs = re.findall(r'(-- tv-method: "([^"]+)"\n-- tv-kinds: [^\n]*\n-- tv-covered: yes\ntheorem [^\n]*\n  achates_tv\n)', "-- tv-method: " + body)
caller = "rv.Plant#useLen([I)I"
kept = [t for t, m in recs if m == caller]
if len(kept) != 1:
    print(f"FAIL the control package has no theorem for {caller}"); sys.exit(1)
helper = "rv.Plant#len$default([ILjava/lang/Object;)I"
hline = re.search(r'^achates_tv_helper _root_\.Ir\.doc "' + re.escape(helper) + r'" .*$', tv, re.M)
if not hline:
    print(f"FAIL the control package has no helper line for {helper}"); sys.exit(1)
head = head.replace("-- Translation validation,", "set_option Elab.async false\n\n-- Translation validation,", 1)
(out / "Tv.lean").write_text(head + "\n" + hline[0] + "\n\n" + kept[0])
lakefile = re.sub(r"^roots = .*$", 'roots = ["Types", "Consts", "Funs", "Ir", "Tv"]', (out / "lakefile.toml").read_text(), flags=re.M)
# since C2-T1n every preparation line that reads the tables stops too (below): the cap on reported errors (100) is lifted in the
# package's own lakefile, as tools/plant.py does, so that the helper's command and the caller's theorem are reached
capped = re.sub(r"^(leanOptions = .*\n)", r'\1moreLeanArgs = ["-DmaxErrors=0"]\n', lakefile, count=1, flags=re.M)
if capped == lakefile:
    print("FAIL the package's lakefile.toml has no leanOptions line to put moreLeanArgs after"); sys.exit(1)
lakefile = capped
(out / "lakefile.toml").write_text(re.sub(r"^defaultTargets = .*\n", "", lakefile, flags=re.M))
r = subprocess.run([str(root / "scripts/lake.sh"), "-C", str(out), "build", "Tv"], capture_output=True, text=True)
log = r.stdout + r.stderr
(out.parent / (out.name + ".log")).write_text(log)
failure = re.search(r"^error: Tv\.lean:\d+:\d+: (achates_tv: " + re.escape(caller) + r": .*)$", log, re.M)
other = [l for l in re.findall(r"^error: (?!Tv\.lean:|build failed$).*$", log, re.M)]
if other:
    print(f"FAIL the package does not build: {other[0][:200]}"); sys.exit(1)
# since C2-T1n the id in both tables is refused first where the tables are prepared (decision "C2-T1m", item 1 (a)): the visit of
# Ir.helpers stops at the repeated id, once, and what reads the tables after it has nothing prepared
written = (out / "Tv.lean").read_text().split("\n")
repeated = [int(n) for n, msg in re.findall(r"^error: Tv\.lean:(\d+):\d+: (.*)$", log, re.M) if msg == "tv.metadata.repeated_part"]
if len(repeated) != 1 or not written[repeated[0] - 1].startswith('achates_tv_metadata_visit _root_.Ir.doc "helpers" '):
    print(f"FAIL {helper}: the visit of Ir.helpers does not refuse the id in both tables (tv.metadata.repeated_part, once, at its line)"); sys.exit(1)
command = re.search(r"^error: Tv\.lean:\d+:\d+: (achates_tv_helper: " + re.escape(helper) + r": .*)$", log, re.M)
if not command:
    print(f"FAIL {helper}: the command of a helper whose id is in both tables raises no error"); sys.exit(1)
if not failure:
    print(f"FAIL {caller}: the caller of a helper whose id is in both tables proves its theorem"); sys.exit(1)
print(f"ok {helper}: the visit of Ir.helpers refuses the id in both tables (tv.metadata.repeated_part at Tv.lean:{repeated[0]})")
print(f"ok {helper}: its command fails with its id in both tables, {command[1][:120]}")
print(f"ok {caller}: fails with its helper's id in both tables, {failure[1][:120]}")
