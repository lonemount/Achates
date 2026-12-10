#!/usr/bin/env python3
"""Run after ./gradlew :frontend:emit:test; all plants and logs stay under build/."""
import os
import hashlib
from pathlib import Path
import shutil
import subprocess

root = Path(__file__).resolve().parents[3]
work = root / "build/m8-t5t-acceptance"
work.mkdir(parents=True, exist_ok=True)
plant = work / "checkout"
if plant.exists():
    shutil.rmtree(plant)
plant.mkdir()
archive = subprocess.Popen(["git", "archive", "HEAD"], cwd=root, stdout=subprocess.PIPE)
try:
    subprocess.run(["tar", "-x", "-C", str(plant)], stdin=archive.stdout, check=True)
finally:
    archive.stdout.close()
assert archive.wait() == 0
for name in ("LeanScratch.java", "EmitterTest.java"):
    rel = Path("frontend/emit/src/test/java/achates/emit") / name
    shutil.copyfile(root / rel, plant / rel)
probe = subprocess.check_output(
    ["git", "show", "1bf989e9292aa2cdb6f8c2ab55ce2da46a9c8ddf:tests/fixtures/review/M8-T7-r7/lakefile.lean"], cwd=root)
assert hashlib.sha256(probe).hexdigest() == "0b473983505e8f9c55593f7d8d00fbd4dc93d74b4591e8e15bb0aa74cb21e2de"
assert b'run_cmd Lean.logError "M8_T7_R7_CONFIG_EXECUTED"' in probe
(plant / "lean/lakefile.lean").write_bytes(probe)

# A textual sentinel, never a marker file or a child process. No Gradle configuration
# runs with this PATH: it still calls `lake --version` directly until M8-T5s merges.
bin_dir = work / "bin"
bin_dir.mkdir(exist_ok=True)
standin = bin_dir / "lake"
standin.write_text("#!/bin/sh\nprintf '%s\\n' M8_T5T_LAKE_STARTED >&2\nexit 97\n")
standin.chmod(0o755)
env = dict(os.environ, PATH=str(bin_dir) + os.pathsep + os.environ["PATH"])
gradle = Path(os.environ.get("GRADLE_USER_HOME", str(Path.home() / ".gradle")))
dependencies = []
for group, name in (("org.junit.jupiter", "junit-jupiter-api"),
                    ("org.junit.platform", "junit-platform-commons"),
                    ("org.opentest4j", "opentest4j"),
                    ("org.apiguardian", "apiguardian-api")):
    jars = sorted((gradle / "caches/modules-2/files-2.1" / group / name).glob("*/*/*.jar"))
    assert len(jars) == 1, (name, jars)
    dependencies.extend(jars)
classpath = os.pathsep.join(map(str, [
    root / "frontend/emit/build/classes/java/test",
    root / "frontend/cli/build/install/achates/lib/*", *dependencies]))
source = work / "Probe.java"
source.write_text('''package achates.emit;
import java.nio.file.*;
import java.util.*;
public final class Probe {
  public static void main(String[] args) throws Exception {
    Path dir = Path.of(args[1]);
    switch (args[0]) {
      case "route" -> {
        Path root = LeanScratch.leanDir().toRealPath().getParent();
        var expected = List.of(root.resolve("scripts/lake.sh").toString(), "--root",
            root.toString(), "-C", dir.toString(), "env", "lean", "a file.lean");
        if (!expected.equals(LeanScratch.lake(dir, "env", "lean", "a file.lean")))
          throw new AssertionError("route arguments differ");
        System.out.println("route ok: " + root);
      }
      case "tokens" -> new EmitterTest().theListOfReservedWordsIsTheTokenTableOfTheInstalledLean(dir);
      case "constructors" -> new EmitterTest().theListOfConstructorsIsWhatTheInstalledLeanSaysAboutTheTypesOfLocals(dir);
      case "build" -> {
        try (var scratch = LeanScratch.build(new Emitted(Map.of(), List.of(), List.of()))) {
          System.out.println(scratch.buildOutput);
        }
      }
      case "attempt" -> {
        var result = LeanScratch.attempt(new Emitted(Map.of(), List.of(), List.of()), 60);
        if (!result.built()) throw new AssertionError(result.output());
      }
      default -> throw new AssertionError(args[0]);
    }
  }
}
''')
subprocess.run(["javac", "-cp", classpath, "-d", str(work), str(source)], check=True)
classpath = str(work) + os.pathsep + classpath


def run(label, lean, case):
    directory = work / (label + " package with spaces")
    directory.mkdir(exist_ok=True)
    cmd = ["java", "-cp", classpath, "-Dachates.lean.dir=" + str(lean),
           "achates.emit.Probe", case, str(directory)]
    result = subprocess.run(cmd, cwd=root, env=env, text=True, stdout=subprocess.PIPE,
                            stderr=subprocess.STDOUT, timeout=90)
    (work / (label + ".log")).write_text(result.stdout)
    return result


for case in ("tokens", "constructors", "build", "attempt"):
    result = run(case, plant / "lean", case)
    refusal = "lake: REFUSED, lean/lakefile.lean exists (a file, a directory or a link, a dangling one too): Lake would read it before lean/lakefile.toml"
    assert result.returncode != 0, case
    assert refusal in result.stdout, result.stdout
    assert "M8_T5T_LAKE_STARTED" not in result.stdout, result.stdout
    assert "M8_T7_R7_CONFIG_EXECUTED" not in result.stdout, result.stdout
    print(f"{case}: exit {result.returncode}; {refusal}; neither sentinel executed")

# Show that the stand-in is observable when the route admits the tree.
(plant / "lean/lakefile.lean").unlink()
control = run("standin-control", plant / "lean", "tokens")
assert control.returncode != 0 and "M8_T5T_LAKE_STARTED" in control.stdout, control.stdout
print("standin control: marker observed after removing the refused configuration")
route = run("route", root / "lean", "route")
assert route.returncode == 0, route.stdout
link = work / "linked-lean"
if not link.is_symlink():
    link.symlink_to(root / "lean", target_is_directory=True)
linked = run("symlink-route", link, "route")
assert linked.returncode == 0 and linked.stdout == route.stdout, linked.stdout
print("route and symlink-route: same real checkout; package and file arguments with spaces preserved")
missing = work / "missing-route"
(missing / "lean").mkdir(parents=True, exist_ok=True)
result = run("missing-route", missing / "lean", "route")
assert result.returncode != 0, result.stdout
assert "AssertionError: Lake route is not a regular file: " + str(missing / "scripts/lake.sh") in result.stdout
assert "M8_T5T_LAKE_STARTED" not in result.stdout
print("missing-route: AssertionError names the script before any process starts")
grep = subprocess.run(["git", "grep", "-n", '"lake"', "--", "frontend/emit"], cwd=root,
                      text=True, stdout=subprocess.PIPE, stderr=subprocess.STDOUT)
assert grep.returncode == 1 and not grep.stdout, grep.stdout
print('git grep -n \'"lake"\' -- frontend/emit: exit 1, no matches')
