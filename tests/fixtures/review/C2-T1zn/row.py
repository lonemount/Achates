"""Public command, genuine packages, real receipts, and stock-worker controls. All edits are to the scratch run."""
from pathlib import Path
import hashlib
import json
import os
import shutil
import subprocess
import sys

row, root = map(Path, sys.argv[1:])
stock = row / "build/gen/s7-n3/lean/javac/c0002"
chunk = row / "build/gen-step/chunk"
cli = str(root / "scripts/generated-tv-cover.sh")
failures = []


def run(name, whole, *, cache=None, rewrite=None, interrupt_after=None, first_lock=False, cover_lock=False):
    log = row / (name + ".log")
    settings = dict(os.environ, C2_REVIEW_CHANGING_UNIT=str(stock))
    if rewrite:
        settings["C2_REVIEW_REWRITE"] = str(rewrite)
    if first_lock:
        settings["C2_REVIEW_FIRST_LOCK"] = "1"
    if cover_lock:
        settings["C2_REVIEW_COVER_LOCK"] = "1"
    if cache:
        settings["ACHATES_CACHE"] = str(cache)
    cmd = [cli, "--root", str(row), "--whole-units", str(whole), "--jobs", "1" if interrupt_after else "2"]
    with log.open("w") as out:
        if interrupt_after:
            with subprocess.Popen(cmd, stdout=subprocess.PIPE, stderr=subprocess.STDOUT, text=True, env=settings) as child:
                for line in child.stdout:
                    out.write(line)
                    if line.startswith(interrupt_after + "\tok\t"):
                        child.terminate()
                rc = child.wait()
        else:
            rc = subprocess.run(cmd, stdout=out, stderr=subprocess.STDOUT, env=settings).returncode
    return rc, log.read_text()


def judge(label, success, detail=""):
    print(("PASS " if success else "FAIL ") + label, flush=True)
    if not success:
        failures.append(label)
        lines = detail.splitlines()
        selected = [line for line in lines if line.startswith("javac: ") and
                    ("stock theorems " in line or "repeated shapes" in line or "not built" in line)]
        print("DETAIL " + " | ".join(selected or lines[-3:]), flush=True)


def real_worker(variant):
    # Use the exact stock unit, including its real checkout library dependency.
    # The fresh reports and cache ensure every call runs the worker.
    reports = row / ("stock-" + variant)
    reports.mkdir()
    honest_report = next((row / "build/generated-tv-cover").glob("run-*/reports/classes-javac.sha256"))
    shutil.copyfile(honest_report, reports / honest_report.name)
    settings = dict(os.environ, GEN_TV_SEM_REPORTS=str(reports), GEN_TV_SEM_CACHE=str(reports / "cache"))
    for variable, name in {"TV_LAKE": "lake.sh", "TV_VALIDATION": "tv-check.sh",
                           "TV_CHECK_STATEMENTS": "check_statements.lean", "TV_AUDIT_AXIOMS": "audit-axioms.sh",
                           "TV_CHECK_PROOF": "check-proof-statements.sh"}.items():
        settings[variable] = str(root / "scripts" / name)
    unit = "gen/javac/s7/c0002"
    cmd = ["bash", str(root / "scripts/generated-tv-sem.sh"), "--root", str(root), "--worker",
           "tv", "review-twin", str(stock.parents[2]), str(stock)]
    log = reports / "worker.log"
    with log.open("w") as out:
        rc = subprocess.run(cmd, env=settings, stdout=out, stderr=subprocess.STDOUT).returncode
    tag = hashlib.sha256(unit.encode()).hexdigest()[:20]
    verdict = reports / (tag + ".result")
    return verdict.read_text().splitlines()[0] if rc == 0 and verdict.exists() else log.read_text()[-800:]


rc, text = run("honest", 1, cover_lock=True)
good = rc == 0 and text.count("stock theorems 3, distinct shapes 1, validated theorems 2") == 3 and text.count("not built 2") == 3
judge("three compilers, honest whole and covering results, two unbuilt stock IDs each", good, text)
if not good:
    sys.exit(1)
runs = row / "build/generated-tv-cover"
honest_run, = runs.iterdir()
cover_lock = honest_run / "packages/javac/d0000/lake-manifest.json"
cover_id = "cover/javac/s7-n3/d0000"
judge("a live covering document acquiring its first matching lock still counts",
      cover_lock.is_file() and cover_id + "\tok\t" in text and
      "javac: stock theorems 3, distinct shapes 1, validated theorems 2 (1 whole units, 1 covering documents)" in text, text)
unit = "gen/javac/s7/c0002"
control = real_worker("honest")
judge("stock worker builds and audits the intact one-theorem twin", control == f"ok\t{unit}\t1\t1", control)
if control != f"ok\t{unit}\t1\t1":
    sys.exit(1)

# Gen-step records the new chunk before rebuilding. The old c0000 and c0001 exist and look current.
chunk.write_text("2\n")
rc, text = run("chunk", 1)
judge("the interrupted rechunk cannot drop the third program", rc != 0, text)
chunk.write_text("1\n")

resume_cache = row / "resume-cache"
first = "cover/ecj/s7-n3/d0000"
rc, interrupted = run("interrupt", 0, cache=resume_cache, interrupt_after=first)
if rc == 0 or first + "\tok\t" not in interrupted:
    raise AssertionError("interruption did not follow the first completed covering worker: " + interrupted[-500:])
prior = set(runs.iterdir())
rc, text = run("contexts-and-resume", 0, cache=resume_cache)
current, = set(runs.iterdir()) - prior
contexts = {"ecj": set(), "javac": set(), "kotlinc": set()}
for record in (current / "reports").glob("*.result"):
    status, unit_id, *counts = record.read_text().splitlines()[0].split("\t")
    if status == "ok" and counts == ["1", "1"]:
        contexts[unit_id.split("/")[1]].add(unit_id)
judge("two nearby occurrences pass in two distinct covering documents per compiler",
      rc == 0 and all(len(docs) == 2 for docs in contexts.values()), text)
judge("an interrupted row preserves the verified covering document on resume",
      rc == 0 and first + "\tok-memoized\t" in text, text)

tv = stock / "Tv.lean"
honest = tv.read_text()
# A truncated writer removed the last (here the only) record and declaration.
assert "\n-- tv-method:" in honest
tv.write_text(honest.split("\n-- tv-method:", 1)[0] + "\n")
rc, text = run("truncated", 1)
judge("truncating the unsampled theorem cannot reduce the stock census", rc != 0, text)
verdict = real_worker("truncated")
judge("stock worker rejects the same truncated theorem", verdict == f"fail\t{unit}\tvalidation check", verdict)
tv.write_text(honest)

# Leave the correct theorem statement and IR sidecars in place but supply a stale model.
funs = stock / "Funs.lean"
honest = funs.read_text()
assert "7" in honest and "G0002" in honest
funs.write_text(honest.replace(".ok 7#32", ".ok 8#32"))
assert funs.read_text() != honest
rc, text = run("stale-model", 1)
judge("stale model of an omitted occurrence cannot pass as an identical proof input", rc != 0, text)
verdict = real_worker("stale-model")
judge("stock worker rejects the same stale model", verdict == f"fail\t{unit}\tlake build Types Consts Funs Ir Tv", verdict)
funs.write_text(honest)
# Exercise both routes for the same existing lock. The third unit is omitted
# under a one-unit prefix and goes to the worker under a three-unit prefix.
lock = stock / "lake-manifest.json"
original_lock = lock.read_text()
rc, text = run("warm-up", 3)
judge("real worker seeds the whole-unit memo under its honest Lake manifest",
      rc == 0 and unit + "\tok\t" in text, text)
moved = json.loads(original_lock)
dep, = [d for d in moved["packages"] if d["name"] == "Achates"]
dep["dir"] = str(row / "previous-checkout" / "lean")
lock.write_text(json.dumps(moved))
rc, text = run("warm-stale-lock", 3)
judge("a changed Lake dependency cannot reuse the passing whole-unit memo",
      rc != 0 and "invalid package Lake resolution" in text, text)
rc, text = run("omitted-stale-lock", 1)
judge("a stale Lake dependency in the omitted third unit cannot disappear from the census",
      rc != 0, text)
verdict = real_worker("cold-stale-lock")
judge("fresh stock worker rejects the same stale Lake dependency",
      verdict == f"fail\t{unit}\tlake build Types Consts Funs Ir Tv", verdict)
lock.write_text(original_lock)

# Start from writer-checked bytes. Rewrite only the live generator product
# after the target snapshot starts building. Use a new cache to force the build.
broken = row / "broken-model.lean"
broken.write_text(honest.replace(".ok 7#32", ".ok 8#32"))
cache = row / "changed-cache"
rc, text = run("changed-during-build", 3, cache=cache, rewrite=broken)
judge("a live rewrite during the selected stock build stops the row",
      rc != 0 and funs.read_bytes() == broken.read_bytes() and "package inputs changed" in text, text)
receipts = (cache / "generated-tv-cover-v3/tv").glob("*/*")
judge("no passing memo for the changed package is published",
      all(f"ok\t{unit}\t" not in receipt.read_text() for receipt in receipts))
rc, text = run("retry-broken", 3, cache=cache)
judge("retrying the failing model cannot use the interrupted run's memo",
      rc != 0 and "saved Funs.lean differs" in text, text)
funs.write_text(honest)
fresh = row / "first-lock-cache"
shutil.copytree(cache, fresh)
lock.unlink()
prior = set(runs.iterdir())
rc, text = run("first-lock", 3, cache=fresh, first_lock=True)
current, = set(runs.iterdir()) - prior
tag = hashlib.sha256(unit.encode()).hexdigest()[:20]
receipt = (current / "reports" / (tag + ".result")).read_text().splitlines()[0]
if receipt != f"ok\t{unit}\t1\t1" or json.loads(lock.read_text()) != json.loads(original_lock):
    raise AssertionError("the real worker and first Lake lock did not reproduce the intact twin")
judge("first Lake build of the live unit preserves its successful snapshot validation",
      rc == 0 and unit + "\tok\t" in text, text)
judge("the successful snapshot with the matching first lock has a reusable receipt",
      any(p.read_text().splitlines()[0] == receipt for p in (fresh / "generated-tv-cover-v3/tv").glob("*/*")))
rc, text = run("retry-first-lock", 3, cache=fresh)
judge("retry reuses the first-lock receipt and counts all three javac theorems",
      rc == 0 and unit + "\tok-memoized\t" in text and
      "javac: stock theorems 3, distinct shapes 1, validated theorems 3 (3 whole units, 0 covering documents)" in text, text)
rc, text = run("retry-repaired", 3, cache=cache)
judge("restoring the honest model rebuilds the changed package", rc == 0 and unit + "\tok\t" in text, text)
judge("the unchanged whole unit reuses its checkpoint after its sibling failed",
      rc == 0 and "gen/ecj/s7/c0000\tok-memoized\t" in text, text)
sys.exit(bool(failures))
