import os, subprocess, sys
subprocess.run(["bash", os.path.join(sys.argv[1], "scripts/lake.sh"), "--root", sys.argv[1], "--check"]).returncode == 0 or sys.exit(1)
from pathlib import Path
import tempfile

root = Path(sys.argv[1]).resolve()
work = Path(tempfile.mkdtemp(prefix="m8-t7-r12-workers-", dir=root / "build"))

def run(args, **kw):
    return subprocess.run(list(map(str, args)), text=True, stdout=subprocess.PIPE,
                          stderr=subprocess.STDOUT, **kw)

# Establish the current library before the observation. Instrumentation changes
# only log messages in build/: the scanner's process command stays unchanged.
built = run(["bash", root / "scripts/lake.sh", "--root", root, "build", "AchatesProof"])
(work / "library.log").write_text(built.stdout)
if built.returncode:
    sys.exit("library control failed: " + str(work / "library.log"))
source = (root / "scripts/scan_sources.lean").read_text()
start = ('    let proc ← IO.Process.spawn { cmd := (← IO.appPath).toString, '
         'args := #["--run", script, "--root", dir, "--child"],\n'
         '                                  stdin := .piped, stdout := .piped, stderr := .inherit }')
if source.count(start) != 1:
    sys.exit("scanner worker route changed: re-review this fixture")
# Round 13 names this direct worker start and its invariant. Pin its entire
# spawn record: in particular no independent cwd or environment is supplied.
# The added observations only read process state and print messages.
context = ('(reprStr ((← IO.appPath), (← IO.Process.getCurrentDir), '
           '(← IO.getEnv "LEAN_SYSROOT"), (← IO.getEnv "LEAN_PATH"), '
           '(← IO.getEnv "PATH"))).replace "\\n" "\\\\n"')
source = source.replace(start,
    '    IO.eprintln s!"SCANNER_WORKER {(← IO.appPath)}"\n'
    '    IO.eprintln ("SCANNER_PARENT_CONTEXT " ++ ' + context + ')\n' + start)
child_point = '  let closure ← try importClosure suite files[0]! catch e =>'
if source.count(child_point) != 1:
    sys.exit("scanner child context point changed: re-review this fixture")
source = source.replace(child_point,
    '  IO.eprintln ("SCANNER_CHILD_CONTEXT " ++ ' + context + ')\n'
    '  IO.eprintln s!"SCANNER_CHILD_SYSROOT {(← IO.getEnv "LEAN_SYSROOT").getD ""}"\n'
    + child_point)
scan = work / "scan_sources.lean"
scan.write_text(source)
wrapper = (root / "scripts/lake.sh").read_text()
if wrapper.count('preflight() {') != 1:
    sys.exit("preflight control changed")
wrapper = wrapper.replace('preflight() {', 'preflight() {\n  echo CHECK_ROUTE >&2')
route = work / "lake.sh"
route.write_text(wrapper)
fixture = work / "WorkerInput.lean"
fixture.write_text('import AchatesProof\ndef workerInput : Nat := 0\n')
result = run(["bash", route, "--root", root, "env", "lean", "--run", scan,
              "--root", root / "lean", "--script", scan],
             input="ProofRegression.WorkerInput\t" + str(fixture) + "\n")
(work / "workers.log").write_text(result.stdout)
if result.returncode or "scan_sources: 1 files admitted" not in result.stdout:
    sys.exit("scanner control failed: " + str(work / "workers.log"))
checks = result.stdout.splitlines().count("CHECK_ROUTE")
workers = sum(line.startswith("SCANNER_WORKER ") for line in result.stdout.splitlines())
# Census the actual, uninstrumented code at its actual code-tree path.
census_root = work / "census"
(census_root / "scripts").mkdir(parents=True)
(census_root / "scripts/scan_sources.lean").write_text((root / "scripts/scan_sources.lean").read_text())
for command in [["git", "init", "-q", census_root],
                ["git", "-C", census_root, "add", "scripts/scan_sources.lean"]]:
    if run(command).returncode:
        sys.exit("census setup failed")
c = run(["bash", root / "scripts/lake.sh", "--root", census_root, "--census"])
(work / "census.log").write_text(c.stdout)
print(c.stdout.strip())
print(result.stdout.strip())
print(f"route checks={checks}; direct scanner workers={workers}")
print("Evidence directory:", work)
if c.returncode or workers != 1 or checks != 1:
    sys.exit("observation control changed: re-review this fixture")
def observations(prefix):
    return [line[len(prefix):] for line in result.stdout.splitlines()
            if line.startswith(prefix)]
parent = observations("SCANNER_PARENT_CONTEXT ")
child = observations("SCANNER_CHILD_CONTEXT ")
sysroot = observations("SCANNER_CHILD_SYSROOT ")
if len(parent) != 1 or parent != child or len(sysroot) != 1 or not sysroot[0]:
    sys.exit("FAIL: scanner worker does not retain the parent's executable, checkout and environment")
print("PASS: stated scanner-worker exception retains parent context; census does not check the route")
