#!/usr/bin/env python3
"""M8-T5q: three-prover snapshot and two native-reduction refusals under build/."""
from pathlib import Path
import hashlib
import json
import os
import shutil
import subprocess
import time

ROOT = Path(__file__).resolve().parents[3]
WORK = ROOT / "build/m8-t5q"
SNAP = WORK / "snapshot"
ENV = dict(os.environ, ACHATES_CLI=str(ROOT / "bin/achates"))
if WORK.exists():
    raise SystemExit(f"refusing to overwrite {WORK}")
WORK.mkdir(parents=True)
revisions = {ref: subprocess.check_output(
    ["git", "rev-parse", ref], cwd=ROOT, text=True).strip()
    for ref in ["HEAD", "main", "M8-T3a", "M8-T3b", "M8-T3c", "M8-T5"]}
(WORK / "revisions.json").write_text(json.dumps(revisions, indent=2) + "\n")


def run(name, args, cwd=ROOT, want=0):
    start = time.monotonic()
    log = WORK / f"{name}.log"
    with log.open("w") as output:
        result = subprocess.run(args, cwd=cwd, env=ENV,
                                stdout=output, stderr=subprocess.STDOUT)
    data = log.read_bytes()
    row = (f"{name}\texit={result.returncode}\twall={time.monotonic()-start:.3f}"
           f"\tbytes={len(data)}\tsha256={hashlib.sha256(data).hexdigest()}")
    with (WORK / "timings.tsv").open("a") as table:
        table.write(row + "\n")
    print(row, flush=True)
    assert result.returncode == want, log
    return data.decode()


run("prepare", ["bash", "docs/notes/m8-t5m/snapshot.sh", str(SNAP)])
run("proofs", ["make", "proofs"], SNAP)
listing = (SNAP / "build/proofs/listing.txt").read_text().splitlines()
assert sum(line.startswith("statement\t") for line in listing) == 12
assert sum(line.startswith("witness\t") for line in listing) == 12
assert any("24 verified, 0 refused;" in line for line in listing)
assert not any(line.startswith("refused\t") for line in listing)

# Round 6 F20: exactly the trace-only Probe6 text recorded by the reviewer.
probe6 = '''import AchatesProof

-- Review probe, promise final round 6: every node is a kind of the scan's list; the only effect is a trace line.
def probeTrace : Bool := dbgTrace "M8_T5_R6_REDUCEBOOL: this file's own code ran while Lean elaborated it" fun _ => true

def probeRan : probeTrace = true := Lean.ofReduceBool probeTrace true rfl
'''
# Round 6 F20's second scenario: the same native step in the real CRC proof.
crc = (SNAP / "lean/ProofRegression/Crc32Step.lean").read_text()
assert crc.count("namespace ProofRegression.Crc32Step\n") == 1
assert crc.count("end ProofRegression.Crc32Step") == 1
assert crc.count(") := by\n") == 1
probe_rb = crc.replace("ProofRegression.Crc32Step", "ProofRegression.ProbeRB")
probe_rb = probe_rb.replace("namespace ProofRegression.ProbeRB\n",
    "namespace ProofRegression.ProbeRB\n\ndef rbFour := decide ((2 : Nat) + 2 = 4)\n")
probe_rb = probe_rb.replace(") := by\n",
    ") := by\n  have _h : rbFour = true := Lean.ofReduceBool rbFour true (rfl : true = true)\n")
for name, source in [("Probe6", probe6), ("ProbeRB", probe_rb)]:
    tree = WORK / name
    shutil.copytree(SNAP, tree)
    (tree / f"lean/ProofRegression/{name}.lean").write_text(source)
    out = run(name, ["bash", str(ROOT / "scripts/proofs.sh"), "--root", str(tree)], want=1)
    refusal = next(line for line in out.splitlines()
                   if line.startswith("scan_sources: REFUSED, ")
                   and f"/ProofRegression/{name}.lean:" in line)
    assert refusal.endswith(
        "Lean.ofReduceBool in nativeReductionNames (the component ofReduceBool)"), refusal
    assert "== 2. the source refusal" in out
    assert "== 5." not in out
    assert "M8_T5_R6_REDUCEBOOL" not in out
    assert not list((tree / "lean/.lake").rglob(f"{name}.olean"))
    print(refusal, flush=True)
print("snapshot: 39 files; 12 statements, 12 witnesses, 24 verified, 0 refused; both probes refused before build", flush=True)
