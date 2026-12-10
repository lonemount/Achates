import os, subprocess, sys
subprocess.run(["bash", os.path.join(sys.argv[1], "scripts/lake.sh"), "--root", sys.argv[1], "--check"]).returncode == 0 or sys.exit(1)
from pathlib import Path
import shutil
import tempfile

ROOT = Path(sys.argv[1]).resolve()
(ROOT / "build").mkdir(exist_ok=True)   # M12-S3a: the copy of the declaration's proof (reads_prove) has no build/ yet
WORK = Path(tempfile.mkdtemp(prefix="m8-t7-r11-", dir=ROOT / "build"))
FAILURES = []


def run(args, **kw):
    return subprocess.run(list(map(str, args)), text=True, stdout=subprocess.PIPE,
                          stderr=subprocess.STDOUT, **kw)


def root_at(name):
    dest = WORK / name
    for rel in ["scripts/lake.sh", "lean/lakefile.toml", "lean/lake-manifest.json", "lean/lean-toolchain"]:
        p = dest / rel
        p.parent.mkdir(parents=True, exist_ok=True)
        shutil.copy2(ROOT / rel, p)
    shutil.copytree(ROOT / "lean/AchatesProof/BuildConfig", dest / "lean/AchatesProof/BuildConfig")
    run(["git", "-C", dest, "init", "-q"])
    return dest


def census(root):
    return run(["bash", ROOT / "scripts/lake.sh", "--root", root, "--census"])


def check(label, holds, detail):
    print(("PASS " if holds else "FAIL ") + label + ": " + detail.strip())
    if not holds:
        FAILURES.append(label)


# Round 12: F1/F2's measurements of programs run by hand are outside the
# narrowed guarantee. Do not read or execute notes as package evidence.
# Their original observations remain in README.md; the literal-form lint
# and the prelude limit below remain executable checks of the stated scope.

# A function definition is explicitly permitted before the shell check line.
# Test both the ordinary check and the same literal line with a local bash.
r = root_at("check-function")
p = r / "tests/fixtures/review/CheckFunction/probe.sh"
p.parent.mkdir(parents=True)
header = '#!/usr/bin/env bash\nroot="$1"\n'
guard = 'bash "$root/scripts/lake.sh" --root "$root" --check || exit 1\n'
body = 'lake() { printf "DIRECT_START stand-in\\n"; }\nlake --version\n'
(r / "lean/lakefile.lean").write_text("#check rootMustNotRun\n")
for label, prelude in [("control", ""), ("local bash", "bash() { :; }\n")]:
    p.write_text(header + prelude + guard + body)
    run(["git", "-C", r, "add", p.relative_to(r)])
    c = census(r)
    result = run(["bash", p, r])
    refused = result.returncode == 1 and "lake: REFUSED" in result.stdout and "DIRECT_START" not in result.stdout
    check("F3 " + label, (c.returncode == 0 and result.returncode == 0 and "DIRECT_START stand-in" in result.stdout) if prelude else (c.returncode == 0 and refused),
          "census=" + str(c.returncode) + "; execution=" + str(result.returncode) + "; " + result.stdout)

# Round 13 retires F4's session-specific branch inspection from this gate
# set. Its completed round-12 evidence is in that review. A gate runs the
# checked-out tree, which need not retain the three prover branch refs;
# the census and each merged prover set check their actual files there.

print("Evidence directory:", WORK)
print("Failed expectations:", len(FAILURES))
sys.exit(1 if FAILURES else 0)
