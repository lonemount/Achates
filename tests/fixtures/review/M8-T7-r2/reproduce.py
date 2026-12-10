#!/usr/bin/env python3
import argparse
import io
import os
from pathlib import Path
import shutil
import subprocess
import sys
import tarfile
subprocess.run(["bash", os.path.join(Path(__file__).resolve().parents[4], "scripts/lake.sh"), "--root", Path(__file__).resolve().parents[4], "--check"]).returncode == 0 or sys.exit(1)
"""M8-T7 round 2: explicit, untimed promise probes; writes only under build/.
Exit 1 when a finding remains, 0 when all probes meet the documented rules.
These are Lean/checker probes, not JVM verdict fixtures (fixture-format §1).
"""

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[3]
p = argparse.ArgumentParser()
p.add_argument("--snapshot", type=Path, default=ROOT / "build/m8-t7-r2-reproduce")
a = p.parse_args()
work = a.snapshot.resolve()
if not work.is_relative_to((ROOT / "build").resolve()):
    p.error("snapshot must be under this worktree's build/")
work.mkdir(parents=True, exist_ok=True)
logs = work / "build/review-r2"
logs.mkdir(parents=True, exist_ok=True)

def run(label, argv, cwd=ROOT):
    with (logs / (label + ".log")).open("w") as out:
        return subprocess.run(argv, cwd=cwd, stdout=out, stderr=subprocess.STDOUT).returncode

def require(label, argv, cwd=ROOT):
    if run(label, argv, cwd):
        raise SystemExit(f"setup/control failed: {logs / (label + '.log')}")

# A source snapshot, never a worktree, and never notes or earlier reviews.
if not (work / "lean/AchatesProof/Templates.lean").exists():
    for ref, paths in [("main", ["lean", "scripts/check-proof-statements.sh", "scripts/check_statements.lean"])] + [
        (b, ["lean/ProofRegression"]) for b in ("M8-T3a", "M8-T3b", "M8-T3c")
    ]:
        data = subprocess.check_output(["git", "archive", ref, *paths], cwd=ROOT)
        with tarfile.open(fileobj=io.BytesIO(data)) as t:
            t.extractall(work, filter="data")
    (work / "docs/promise").mkdir(parents=True, exist_ok=True)
    shutil.copy(ROOT / "docs/promise/proof-templates.md", work / "docs/promise/proof-templates.md")
suite = work / "lean/ProofRegression"
probe_names = [f.name for f in HERE.glob("Review*.lean")]
for name in probe_names:
    (suite / name).unlink(missing_ok=True)
require("build", ["lake", "build", "AchatesProof", "ProofRegression"], work / "lean")
require("baseline-check", ["bash", str(work / "scripts/check-proof-statements.sh")])
findings = []
witness = (HERE / "ReviewWitness.lean").read_text()
cases = [
    ("F1", {"ReviewHidden.lean": (HERE / "ReviewHidden.lean").read_text()}),
    ("F2-reach", {"ReviewWitness.lean": witness.replace("achates_witness exnFree returns boxed", "")}),
    ("F2-coercion", {"ReviewWitness.lean": witness.replace(
        "achates_witness exnFree returns (let f := _root_.tricky.AlgoPopCount.popTricks; 0#32)", "")}),
    ("F3", {name: (HERE / name).read_text() for name in ("ReviewFakeModel.lean", "ReviewFakeClaim.lean")}),
]
for label, files in cases:
    for name, text in files.items():
        (suite / name).write_text(text)
    rc = run(label, ["bash", str(work / "scripts/check-proof-statements.sh")])
    if rc == 0:
        findings.append(label + ": forbidden case accepted")
    elif "REFUSED" not in (logs / (label + ".log")).read_text() and "error:" not in (work / "build/check-statements.log").read_text():
        raise SystemExit(f"unexpected failure in {label}: {logs}")
    shutil.copy(work / "build/check-statements.log", logs / (label + "-build.log"))
    listing = work / "build/proof-statements.txt"
    if listing.exists():
        shutil.copy(listing, logs / (label + "-listing.txt"))
    for name in files:
        (suite / name).unlink()

for case, reason in [("Controls", None), ("BinderBad", "binders type rule"),
                     ("PreBad", "hole reach rule"), ("FalseBad", "decide")]:
    rc = run(case, ["lake", "env", "lean", str(HERE / (case + ".lean"))], work / "lean")
    text = (logs / (case + ".log")).read_text()
    if (reason is None and rc != 0) or (reason is not None and (rc == 0 or reason not in text)):
        raise SystemExit(f"control did not behave as expected: {case}: {logs}")

# F4: the emitter admits a genuine method whose last component is loop1.
names = logs / "names"
(names / "classes").mkdir(parents=True, exist_ok=True)
(names / "Names.java").write_text("public final class Names { public static int loop1(int x) { return x; } }\n")
require("javac", ["javac", "-d", str(names / "classes"), str(names / "Names.java")])
cli = str(ROOT / "bin/achates")
require("extract", [cli, "extract", "--compiler", "javac", "--classpath", str(names / "classes"),
                    "--entry", "Names#loop1(I)I", "--out", str(names / "ir.json")])
require("check", [cli, "check", str(names / "ir.json"), "--out", str(names / "manifest.json")])
require("emit", [cli, "lean", str(names / "ir.json"), "--manifest", str(names / "manifest.json"),
                 "--out", str(names / "pkg")])
dest = work / "lean/ProofRegression/Models/ReviewNames"
dest.mkdir(parents=True, exist_ok=True)
for stem in ("Types", "Consts", "Funs"):
    text = (names / "pkg" / (stem + ".lean")).read_text()
    for dep in ("Types", "Consts"):
        text = text.replace("import " + dep + "\n", "import ProofRegression.Models.ReviewNames." + dep + "\n")
    (dest / (stem + ".lean")).write_text(text)
require("names-build", ["lake", "build", "ProofRegression.Models.ReviewNames.Funs"], work / "lean")
rc = run("name", ["lake", "env", "lean", str(HERE / "NameBad.lean")], work / "lean")
if rc != 0 and "loop, outline and join functions are forbidden" in (logs / "name.log").read_text():
    findings.append("F4: generated Names.loop1 is refused as an auxiliary")
elif rc != 0:
    raise SystemExit(f"unexpected name probe failure: {logs / 'name.log'}")
for finding in findings:
    print(finding)
print(f"Evidence: {logs}")
raise SystemExit(1 if findings else 0)
