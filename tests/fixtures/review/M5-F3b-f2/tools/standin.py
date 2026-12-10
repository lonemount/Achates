"""The stand-in checkout of review/M5-F3b-f2 (a helper program, no marker).

    python3 standin.py <dir> <runner>   writes <dir>/root (a checkout as RunCatalog's phase A reads it) and <dir>/toolchains/<pin>/bin

RunCatalog --check-planting runs its own code on this root: the catalog parser, the selection, copyLean, apply, plant (cp, git apply,
javac with the Gradle build's options, the jar of a copied install), the dumps and their readers, oneRewrite and judge, buildVerdict,
judgeOne and suiteOutcome. Only the programs it starts are stand-ins: `bin/achates` (the install's start script, a bash program that
answers --version, `fixtures build`, `fixtures dump`, `conformance`, `diff` and the hidden `mutation-tool` from the planted marks it reads)
and the build tool in <dir>/toolchains/<pin, / as -- and : as --->/bin, which the runner's commands find first on their PATH.
Read again for f2's launch and runner (2026-10-16; plan/M5-tasks.md, the twenty-eighth note of 2026-10-16 to the fourth amendment, Ц2
and Ц3): the root is a git work tree with one commit of everything written here; mutation/RunCatalog.java holds <runner>'s bytes (the
runner launched); lean/ holds the pin (the build tool's own Lean version) and a package manifest with no packages, in the closed shape
phase A reads; the module jars are compiled with plant's javac list (Δ1, Δ2), so the unpatched rebuild is the install's module. The CLI
answers in f2's forms (docs/mutation.md, from "A verdict requires" to the hidden mutation-tool's sentence; MC6, MC7): `achates 0.1.0`;
each command the runner judges by ends its stdout with its one mutation-close record (fixtures dump; conformance and diff with
--mutation-rows, which write their mutation-result records on stderr first, as MutationRows does; mutation-tool's build and check,
through the build tool, read as L1 or L2); it takes the words the runner passes, and a word it does not take is no answer. An answer
planted with no closing line or summary has none; every other mark, part line and count is round 2's.
Brought to the Lake route (M8-T5s; decision "M8-T5b", round 9, item 96): phase A starts the build tool as `<root>/scripts/lake.sh --root
<root> -C <root>/lean --version` and refuses a snapshot whose route is no regular file, so the root holds a stand-in of the route (ROUTE:
its arguments and the three tests of its check, then the build tool on PATH in the package directory) and what that check requires of a
checkout: lean/ a directory with lakefile.toml, lake-manifest.json and lean-toolchain, each equal to its copy under
lean/AchatesProof/BuildConfig/, no lean/lakefile.lean, nothing tracked under lean/.lake. The CLI's mutation-tool starts the build tool
through the route of the root it is given, as the CLI does since M8-T5s.

Each entry of the catalog plants one broken (or working) planting path: a patch that does not apply, does not compile, changes nothing,
crashes the patched component (F3), crashes another (F2), ends with an Error root or an untrusted frame (F4), a dump that cannot start
(a class missing from the copied install), a patch that is missing or touches another module; a replacement whose definition is absent,
whose text names another definition, that Lean refuses (L1), that Lake cannot build (L2); a suite that cannot start, that exits 0 or 1
without its closing line, a proof module that is not there; a rewrite that matches nothing, that matches nothing and fails, whose run stops
before any method, whose name the CLI does not know, whose package does not build (L1, L2, emitter refusal), whose part ends as F3 or F4;
and (round 2) an internal-failure part beside CF2's decided parts at the dump, or beside a mismatch in a suite.
expected/standin.tsv says what the preflight must print for each; the first entry of each (kind, component) works, so --one-per-path
exits 0. A rewrite declared at quick runs at smoke all the same.
"""
import difflib
import os
import re
import stat
import subprocess
import sys
from pathlib import Path

A_JAVA = """package achates.own;

/** Stand-in module of review/M5-F3b-f2. */
public final class A {
    private A() {}

    // the mode the stand-in CLI reads
    public static final String MODE = "MODE_BASE";
}
"""

B_JAVA = """package achates.lift;

/** Stand-in module of review/M5-F3b-f2. */
public final class B {
    private B() {}

    // the mode the stand-in CLI reads
    public static final String MODE = "MODE_BASE";
}
"""

JAVA_LEAN = """namespace Java

/-- an operation the stand-in conformance passes -/
def okop (a : Int) : Int := a

def failop (a : Int) : Int := a

def nostart (a : Int) : Int := a

def silent (a : Int) : Int := a

end Java
"""

JDK_LEAN = """namespace Jdk

def absI (a : Int) : Int := a

end Jdk
"""

CLI = r"""#!/usr/bin/env bash
# The stand-in `achates` of review/M5-F3b-f2: the install's start script. It answers from the marks it reads (MODE_* in the module jars of
# its own install, in the copied runtime of a diff root, or the rewrite's name), never from the entry's id. Its lines have the CLI's forms:
# a method's error as achates.diff.Report prints it ("<method> (<unit>): error: <note>"), a part's error as FixtureError, the summary.
# f2's forms (MC6, MC7): each command the runner judges by ends its stdout with its one mutation-close record, as MutationRows.close writes
# it; a suite run with --mutation-rows that reaches its summary writes one mutation-result record per unit on stderr first, and closes with
# DiffCommand's and ConformanceCommand's counts (an L1 error is the code's fail, any other error the harness's); the hidden mutation-tool
# builds and checks through the build tool first on its PATH, as MutationToolCommand does. A word a command does not take is no answer.
set -u
home="$(dirname "$(dirname "$(readlink -f "$0")")")"
all=("$@")
mark() { python3 -c 'import re,sys,zipfile; z=zipfile.ZipFile(sys.argv[1]); m=re.search(rb"MODE_[A-Z0-9]+", z.read(sys.argv[2])); print(m.group(0).decode() if m else "MODE_NONE")' "$1" "$2"; }
arg() { local want="$1"; shift; while [ $# -gt 0 ]; do if [ "$1" = "$want" ]; then echo "$2"; return; fi; shift; done; }
has() { local want="$1"; shift; for a in "$@"; do [ "$a" = "$want" ] && return 0; done; return 1; }
summary() { echo "$1 method(s) in 1 unit(s): $2 pass, $3 fail, 0 not modeled, $4 error(s); 40 row(s), $5 mismatch(es); 0 memoized"; }
noanswer() { echo "stand-in achates: no answer for: ${all[*]}" >&2; exit 2; }
# takes <flags> <options with a value> <word>...: each word is a flag or an option with its value; mutation-tool's targets are words of their own
takes() {
  local flags=" $1 " valued=" $2 "; shift 2
  while [ $# -gt 0 ]; do
    case "$flags" in *" $1 "*) shift; continue ;; esac
    case "$valued" in *" $1 "*) [ $# -ge 2 ] || return 1; shift 2; continue ;; esac
    [ "${all[0]}" = mutation-tool ] && [[ "$1" =~ ^[A-Za-z][A-Za-z0-9_.]*$ ]] || return 1
    targets+=("$1"); shift
  done
}
rows() { has --mutation-rows "${all[@]}"; }
# record <unit> <rows> (<method> <pass|fail|error>)...: the units' mutation-result records, on stderr (MutationRows.differential and
# .conformance); a failed unit's first mismatch is its first row, a unit in error ran none
record() {
  rows || return 0
  local unit="$1" n="$2"; shift 2
  while [ $# -ge 2 ]; do
    case "$2" in
      pass) printf 'mutation-result\t%s\t%s\t%s\t-1\t\tpass\n' "$1" "$unit" "$n" >&2 ;;
      fail) printf 'mutation-result\t%s\t%s\t%s\t1\toracle\tfail\n' "$1" "$unit" "$n" >&2 ;;
      error) printf 'mutation-result\t%s\t%s\t0\t-1\terror\terror\n' "$1" "$unit" >&2 ;;
    esac
    shift 2
  done
}
# closed <command> <exit> <pass> <fail> <error>: a suite's closing record (error when any unit is the harness's or none was judged)
closed() {
  rows || return 0
  local j=pass units=$(($3 + $4 + $5))
  [ "$4" -gt 0 ] && j=fail
  [ "$5" -gt 0 ] || [ "$units" = 0 ] && j=error
  printf 'mutation-close\t%s\t%s\t%s\t%s\t%s\t%s\t%s\t\n' "$1" "$j" "$2" "$units" "$3" "$4" "$5"
}
targets=()
case "${1:-}" in
  --version) [ $# = 1 ] || noanswer; echo "achates 0.1.0"; exit 0 ;;
  fixtures)
    case "${2:-}" in
      build) takes "--with-waiting" "--root --out" "${@:3}" || noanswer; mkdir -p "$(arg --out "$@")"; echo "stand-in fixtures build"; exit 0 ;;
      dump)
        takes "--with-waiting" "--root --built --out --cache-below" "${@:3}" || noanswer
        out="$(arg --out "$@")"
        own="$(mark "$home"/lib/own-0.1.0.jar achates/own/A.class)"
        lift="$(mark "$home"/lib/lift-0.1.0.jar achates/lift/B.class)"
        if [ "$own" = MODE_DUMPFAIL ]; then
          echo 'Exception in thread "main" java.lang.NoClassDefFoundError: achates/own/Missing' >&2
          echo '	at achates.cli.Main.main(Main.java:1)' >&2
          exit 1
        fi
        mkdir -p "$out/javac/p"
        echo base > "$out/javac/p/B.ir.json"
        [ "$lift" = MODE_LIFTCHANGE ] && echo changed > "$out/javac/p/B.ir.json"
        if [ "$lift" = MODE_LIFTINTERNAL ]; then   # lift-cf2-name-only's dump on today's trees: CF2's decided part beside L15's TOOL
          rm "$out/javac/p/B.ir.json"
          echo "ir-extract-failed: javac: p.B#f(I)I: the class file cannot be read: CF2: duplicate method wait:()V" > "$out/javac/p/B.error"
          echo "internal-failure: javac: p.C#g(I)I: the JVM's check class failed for another reason than the verifier: java.lang.IllegalStateException: the reader failed during a link" > "$out/javac/p/C.error"
        fi
        case "$own" in
          MODE_CHANGE) echo changed > "$out/javac/p/A.ir.json" ;;
          MODE_CRASH) echo "internal-error: javac: java.lang.IllegalStateException at achates.own.A.run: planted" > "$out/javac/p/A.error" ;;
          MODE_OTHER) echo "internal-error: javac: java.lang.IllegalStateException at achates.emit.Flow.refuseFrozenWrite: internal: guard" > "$out/javac/p/A.error" ;;
          MODE_UNTRUSTED) echo "internal-error: javac: java.lang.IllegalStateException at achates.cli.GoldenIr.unit: planted" > "$out/javac/p/A.error" ;;
          MODE_ERRROOT) echo "internal-error: javac: java.lang.OutOfMemoryError at achates.own.A.run: planted" > "$out/javac/p/A.error" ;;
          MODE_REFUSED) echo "ir-extract-failed: javac: p.A#f(I)I: the lifted document is invalid (a bug of the lifter): V-IDX-1" > "$out/javac/p/A.error" ;;
          *) echo base > "$out/javac/p/A.ir.json" ;;
        esac
        echo "2 document(s) written to $out"
        printf 'mutation-close\tfixtures dump\tdumped\t0\t2\t2\t0\t0\t\n'; exit 0 ;;
    esac ;;
  conformance)
    takes "--mutation-rows" "--root --cases --ops --profile --jobs --cache-below" "${@:2}" || noanswer
    [ "$(arg --profile "$@")" = smoke ] || { echo "stand-in: the preflight runs suites at smoke, not $(arg --profile "$@")" >&2; exit 2; }
    op="$(arg --ops "$@")"
    case "$op" in
      okop|absI) record "" 60 "$op" pass; echo "okop pass 60 0 0 0 0"; echo "1 operation(s) run, 0 failed"; closed conformance 0 1 0 0; exit 0 ;;
      failop) record "" 60 failop fail; echo "failop fail 60 3 1 0 0"; echo "1 operation(s) run, 1 failed"; closed conformance 1 0 1 0; exit 1 ;;
      nostart) echo "Error: Could not find or load main class achates.cli.Main" >&2; exit 1 ;;
      silent) exit 0 ;;
    esac ;;
  diff)
    takes "--mutation-rows --stop-at-first-mismatch" "--root --built --method --profile --jobs --cache-below --ir-rewrite --lean-rewrite --rewrite-report" "${@:2}" || noanswer
    report="$(arg --rewrite-report "$@")"
    name="$(arg --ir-rewrite "$@")"; [ -n "$name" ] || name="$(arg --lean-rewrite "$@")"
    places() { [ -n "$report" ] && echo "rewrite=x:$name places=$1 units=1 changed=$1 skipped=0" > "$report"; }
    has --stop-at-first-mismatch "$@" || { echo "stand-in: a mutant's differential runs with --stop-at-first-mismatch" >&2; exit 2; }
    [ "$(arg --profile "$@")" = smoke ] || { echo "stand-in: the preflight runs suites at smoke, not $(arg --profile "$@")" >&2; exit 2; }
    if [ -z "$name" ]; then
      runtime="$(arg --root "$@")/lean/AchatesExec"
      if grep -rqs MODE_DIFFNOSUM "$runtime"; then exit 1; fi
      if grep -rqs MODE_DIFFINTERNAL "$runtime"; then
        record javac/p 20 "p.A#f(I)I" fail "p.C#g(I)I" error
        echo "tests/fixtures/java/p/C.java:1: internal-failure: javac: internal: java.lang.IllegalStateException: guard"
        echo "fail 1 2 0 3 0 p.A#f(I)I"; summary 2 0 1 1 3; closed diff 1 0 1 1; exit 1
      fi
      if grep -rqs MODE_DIFFUNTRUSTED "$runtime"; then
        record javac/p 20 "p.A#f(I)I" error
        echo "tests/fixtures/java/p/A.java:1: internal-error: javac: java.lang.IllegalStateException at achates.cli.DiffUnits.generated: planted"
        summary 1 0 0 1 0; closed diff 1 0 0 1; exit 1
      fi
      record javac/p 20 "p.A#f(I)I" pass "p.B#f(I)I" pass; summary 2 2 0 0 0; closed diff 0 2 0 0; exit 0
    fi
    case "$name" in
      plant-caught|lean-caught) places 2; record javac/p 20 "p.A#f(I)I" fail "p.B#f(I)I" pass; echo "fail 1 2 0 3 0 p.A#f(I)I"; summary 2 1 1 0 3; closed diff 1 1 1 0; exit 1 ;;
      plant-survives) places 1; record javac/p 20 "p.A#f(I)I" pass "p.B#f(I)I" pass; summary 2 2 0 0 0; closed diff 0 2 0 0; exit 0 ;;
      plant-none) places 0; record javac/p 20 "p.A#f(I)I" pass "p.B#f(I)I" pass; summary 2 2 0 0 0; closed diff 0 2 0 0; exit 0 ;;
      plant-none-fails) places 0; record javac/p 20 "p.A#f(I)I" fail "p.B#f(I)I" pass; echo "fail 1 2 0 3 0 p.A#f(I)I"; summary 2 1 1 0 3; closed diff 1 1 1 0; exit 1 ;;
      plant-before-run) places 3
        echo "tests/fixtures/java/p/A.java:1: ir-extract-failed: javac: p.A#f(I)I: the rewritten document is invalid: V-CST-1"
        echo "achates diff: 45 error(s) before any run (run \`achates fixtures build\`)"; exit 1 ;;
      plant-lean-error|lean-lean-error) places 1; record javac/p 20 "p.A#f(I)I" error; echo "p.A#f(I)I (javac/p): error: L1: \`lake build\` failed in /scratch/p: error: p/A.lean:3:2: type mismatch" >&2; summary 1 0 0 1 0; closed diff 1 0 1 0; exit 1 ;;
      plant-lake-error) places 1; record javac/p 20 "p.A#f(I)I" error; echo "p.A#f(I)I (javac/p): error: L2: \`lake build\` failed in /scratch/p: error: unknown package" >&2; summary 1 0 0 1 0; closed diff 2 0 0 1; exit 2 ;;
      plant-nosummary) places 1; exit 1 ;;
      plant-silent-pass) places 1; exit 0 ;;
      plant-untrusted) places 1; record javac/p 20 "p.A#f(I)I" error; echo "tests/fixtures/java/p/A.java:1: internal-error: javac: java.lang.IllegalStateException at achates.cli.IrRewrites.apply: planted"; summary 1 0 0 1 0; closed diff 1 0 0 1; exit 1 ;;
      plant-own-crash) places 1; record javac/p 20 "p.A#f(I)I" error; echo "tests/fixtures/java/p/A.java:1: internal-error: javac: java.lang.IllegalStateException at achates.structure.Regions.arm: planted"; summary 1 0 0 1 0; closed diff 1 0 0 1; exit 1 ;;
      plant-internal-beside) places 1; record javac/p 20 "p.A#f(I)I" error "p.C#g(I)I" error "p.B#f(I)I" fail
        echo "tests/fixtures/java/p/A.java:1: ir-extract-failed: javac: p.A#f(I)I: the class file cannot be read: CF2: duplicate method wait:()V"
        echo "tests/fixtures/java/p/C.java:1: internal-failure: javac: p.C#g(I)I: internal error: java.lang.IllegalStateException: planted"
        echo "fail 1 2 0 3 0 p.B#f(I)I"; summary 3 0 1 2 3; closed diff 1 0 1 2; exit 1 ;;
      plant-crash-beside) places 1; record javac/p 20 "p.A#f(I)I" error "p.B#f(I)I" fail "p.C#g(I)I" pass
        echo "tests/fixtures/java/p/A.java:1: internal-error: javac: java.lang.IllegalStateException at achates.cli.IrRewrites.apply: planted"
        echo "fail 1 2 0 3 0 p.B#f(I)I"; summary 3 1 1 1 3; closed diff 1 1 1 1; exit 1 ;;
      plant-emit-refused) places 1; record javac/p 20 "p.A#f(I)I" error; echo "tests/fixtures/java/p/A.java:1: lean-emit-failed: javac: refused"; summary 1 0 0 1 0; closed diff 1 0 0 1; exit 1 ;;
      *) echo "no ir-rewrite $name" >&2; exit 2 ;;
    esac ;;
  mutation-tool)
    takes "" "--root --check" "${@:2}" || noanswer
    root="$(arg --root "$@")"; module="$(arg --check "$@")"
    [ -n "$root" ] || noanswer
    if [ -n "$module" ] && [ ${#targets[@]} -gt 0 ]; then echo "mutation-tool: --check takes no build target" >&2; exit 2; fi
    cd "$root/lean" || exit 2
    route=("$root/scripts/lake.sh" --root "$root" -C "$root/lean")   # the Lake route of the root, as the CLI's LakeRoute builds it
    if [ -n "$module" ]; then log="$("${route[@]}" env lean "$module" 2>&1)"; code=$?; else log="$("${route[@]}" build "${targets[@]}" 2>&1)"; code=$?; fi
    [ -z "$log" ] || printf '%s\n' "$log" >&2
    # MC6: L1 is exit 1, a failed module job, a positioned Lean error and no process exit code; anything else that is not exit 0 is L2
    if [ "$code" = 0 ] && { [ -z "$module" ] || ! grep -q '^error' <<<"$log"; }; then kind=0
    elif [ "$code" = 1 ] && grep -q '^✖ \[[0-9]*/[0-9]*\] Building ' <<<"$log" && grep -Eq '^error: .+\.lean:[0-9]+:[0-9]+:' <<<"$log" && ! grep -q 'exited with code' <<<"$log"; then kind=1
    else kind=2; fi
    if [ -n "$module" ]; then
      j=(checked refused failed); n=1; pass=$((kind == 0)); detail=""
    else
      j=(built refused failed); n=${#targets[@]}; pass=$((kind == 0 ? n : 0))
      detail="$(sed -n 's/^✖ \[[0-9]*\/[0-9]*\] Building \([A-Za-z_][A-Za-z0-9_.]*\).*$/\1/p' <<<"$log" | paste -sd, -)"
    fi
    printf 'mutation-close\t%s\t%s\t%s\t%s\t%s\t%s\t%s\t%s\n' "$([ -n "$module" ] && echo check || echo build)" "${j[$kind]}" "$kind" "$n" "$pass" $((kind == 1)) $((kind == 2)) "$detail"
    exit "$kind" ;;
esac
noanswer
"""

LAKE = r"""#!/usr/bin/env bash
# The stand-in `lake` of review/M5-F3b-f2: reads the marks of the runtime it is asked to build in the current directory.
if [ "${1:-}" = "--version" ]; then echo "Lake version 5.0.0-standin (Lean version 4.34.1)"; exit 0; fi
if grep -rqs MODE_L1 AchatesExec; then
  printf '%s\n' "✔ [1/3] Built AchatesExec.Base" "✖ [2/3] Building AchatesExec.Java" "error: AchatesExec/Java.lean:3:2: type mismatch" "error: build failed"
  exit 1
fi
if grep -rqs MODE_L2 AchatesExec; then echo "error: unknown package 'Mathlib'"; exit 1; fi
echo "Build completed successfully."
exit 0
"""

ROUTE = r"""#!/usr/bin/env bash
# The stand-in Lake route of review/M5-F3b-f2 (scripts/lake.sh's arguments and its check, by lstat, in the header's order): then the build
# tool on PATH in the package directory. A refusal is one line on stderr and exit 1, before the build tool starts.
root=""; pkg=""
while [ $# -gt 0 ]; do case "$1" in --root) root="$2"; shift 2 ;; -C) pkg="$2"; shift 2 ;; *) break ;; esac; done
[ -n "$root" ] || root="$(cd "$(dirname "$0")/.." && pwd)"
[ -n "$pkg" ] || pkg="$root/lean"
refuse() { echo "lake: REFUSED, $*" >&2; exit 1; }
{ [ -d "$root/lean" ] && [ ! -L "$root/lean" ]; } || refuse "$root/lean is no directory"
{ [ ! -e "$root/lean/lakefile.lean" ] && [ ! -L "$root/lean/lakefile.lean" ]; } || refuse "$root/lean/lakefile.lean has an entry"
for f in lakefile.toml lake-manifest.json lean-toolchain; do
  for p in "$root/lean/$f" "$root/lean/AchatesProof/BuildConfig/$f"; do { [ -f "$p" ] && [ ! -L "$p" ]; } || refuse "$p is no regular file"; done
  cmp -s "$root/lean/$f" "$root/lean/AchatesProof/BuildConfig/$f" || refuse "$root/lean/$f differs from its copy under lean/AchatesProof/BuildConfig"
done
if [ "$(git -C "$root" rev-parse --is-inside-work-tree 2> /dev/null)" = true ] && [ -n "$(git -C "$root" ls-files --full-name -- lean/.lake)" ]; then
  refuse "lean/.lake is tracked in $root"
fi
exec env -C "$pkg" lake "$@"
"""

LAKEFILE = 'name = "Standin"\ndefaultTargets = ["AchatesExec"]\n\n[[lean_lib]]\nname = "AchatesExec"\n'


def patch(path, old, new):
    lines = difflib.unified_diff(old.splitlines(True), new.splitlines(True), "a/" + path, "b/" + path, n=3)
    return "diff --git a/" + path + " b/" + path + "\n" + "".join(lines)


def mode(text, m):
    return text.replace('"MODE_BASE"', '"' + m + '"')


def entry(**kv):
    out = ["[[mutant]]"]
    for k, v in kv.items():
        if "\n" in v:
            out += [k + ' = """', v.rstrip("\n"), '"""']
        else:
            out.append(k + ' = "' + v + '"')
    return "\n".join(out) + "\n"


def replace_def(id, target, replacement, caught_by, component="runtime"):
    return entry(id=id, component=component, target=target, kind="replace-def", jvms="JVMS §6.5", caught_by=caught_by, replacement=replacement)


def rewrite(id, kind, component, name, caught_by="diff:smoke"):
    return entry(id=id, component=component, kind=kind, rewrite=name, jvms="JVMS §2.11", caught_by=caught_by)


def java_patch(id, component):
    return entry(id=id, component=component, kind="java-patch", bug="a planted path of review/M5-F3b-f2", spec="docs/mutation.md", caught_by="diff:smoke")


# Catalog order: the first entry of each (kind, component) works.
CATALOG = [
    replace_def("rd-ok", "Java.okop", "def Java.okop (a : Int) : Int := a + 1", "conformance:okop"),
    replace_def("rd-caught", "Java.failop", "def Java.failop (a : Int) : Int := a + 1", "conformance:failop"),
    replace_def("rd-no-definition", "Java.absent", "def Java.absent (a : Int) : Int := a", "conformance:okop"),
    replace_def("rd-other-name", "Java.okop", "def Java.other (a : Int) : Int := a", "conformance:okop"),
    replace_def("rd-lean-refuses", "Java.okop", "def Java.okop (a : Int) : Int := MODE_L1", "conformance:okop"),
    replace_def("rd-lake-fails", "Java.okop", "def Java.okop (a : Int) : Int := a -- MODE_L2", "conformance:okop"),
    replace_def("rd-suite-cannot-start", "Java.nostart", "def Java.nostart (a : Int) : Int := a + 1", "conformance:nostart"),
    replace_def("rd-suite-silent", "Java.silent", "def Java.silent (a : Int) : Int := a + 1", "conformance:silent"),
    replace_def("rd-proof-module-absent", "Java.okop", "def Java.okop (a : Int) : Int := a + 1", "proofs:AchatesProof.Absent"),
    replace_def("rd-proof-module", "Java.okop", "def Java.okop (a : Int) : Int := a + 1", "proofs:AchatesProof.Present"),
    replace_def("rd-diff", "Java.okop", "def Java.okop (a : Int) : Int := a + 1", "diff:quick, then evidence:all (prose)"),
    replace_def("rd-diff-no-summary", "Java.okop", "def Java.okop (a : Int) : Int := a -- MODE_DIFFNOSUM", "diff:smoke"),
    replace_def("rd-diff-untrusted", "Java.okop", "def Java.okop (a : Int) : Int := a -- MODE_DIFFUNTRUSTED", "diff:smoke"),
    replace_def("rd-jdk", "Jdk.absI", "def Jdk.absI (a : Int) : Int := a + 1", "conformance:absI", component="jdk"),
    rewrite("ir-caught", "ir-rewrite", "structure", "plant-caught"),
    rewrite("ir-survives", "ir-rewrite", "structure", "plant-survives"),
    rewrite("ir-declared-quick", "ir-rewrite", "structure", "plant-survives", caught_by="diff:quick, then diff:smoke"),
    rewrite("ir-changes-nothing", "ir-rewrite", "structure", "plant-none"),
    rewrite("ir-changes-nothing-and-fails", "ir-rewrite", "structure", "plant-none-fails"),
    rewrite("ir-stops-before-any-run", "ir-rewrite", "structure", "plant-before-run"),
    rewrite("ir-unknown-name", "ir-rewrite", "structure", "plant-unknown"),
    rewrite("ir-lean-refuses", "ir-rewrite", "structure", "plant-lean-error"),
    rewrite("ir-lake-fails", "ir-rewrite", "structure", "plant-lake-error"),
    rewrite("ir-no-summary", "ir-rewrite", "structure", "plant-nosummary"),
    rewrite("ir-exit0-no-summary", "ir-rewrite", "structure", "plant-silent-pass"),
    rewrite("ir-untrusted-crash", "ir-rewrite", "structure", "plant-untrusted"),
    rewrite("ir-own-crash", "ir-rewrite", "structure", "plant-own-crash"),
    rewrite("ir-emitter-refuses", "ir-rewrite", "structure", "plant-emit-refused"),
    rewrite("ir-lift", "ir-rewrite", "lift", "plant-caught"),
    rewrite("lean-caught", "lean-rewrite", "emit", "lean-caught"),
    rewrite("lean-refuses", "lean-rewrite", "emit", "lean-lean-error"),
    java_patch("jp-change", "own"),
    java_patch("jp-changes-nothing", "own"),
    java_patch("jp-stale", "own"),
    java_patch("jp-does-not-compile", "own"),
    java_patch("jp-own-crash", "own"),
    java_patch("jp-other-component-crash", "own"),
    java_patch("jp-untrusted-crash", "own"),
    java_patch("jp-error-root", "own"),
    java_patch("jp-class-missing", "own"),
    java_patch("jp-no-patch", "own"),
    java_patch("jp-other-module", "own"),
    java_patch("jp-refused", "own"),
    java_patch("jp-lift", "lift"),
    # round 2 (decision "M5-F3b-f2, round 2"): an internal-failure part beside CF2's decided parts or a mismatch is a harness error
    replace_def("rd-diff-internal", "Java.okop", "def Java.okop (a : Int) : Int := a -- MODE_DIFFINTERNAL", "diff:smoke"),
    rewrite("ir-internal-beside", "ir-rewrite", "structure", "plant-internal-beside"),
    rewrite("ir-crash-beside-mismatch", "ir-rewrite", "structure", "plant-crash-beside"),
    java_patch("jp-lift-internal", "lift"),
]

A_PATH = "frontend/own/src/main/java/achates/own/A.java"
B_PATH = "frontend/lift/src/main/java/achates/lift/B.java"
PATCHES = {
    "jp-change": patch(A_PATH, A_JAVA, mode(A_JAVA, "MODE_CHANGE")),
    "jp-changes-nothing": patch(A_PATH, A_JAVA, A_JAVA.replace("// the mode the stand-in CLI reads", "// the mode that the stand-in CLI reads")),
    "jp-stale": patch(A_PATH, mode(A_JAVA, "MODE_OLD"), mode(A_JAVA, "MODE_CHANGE")),
    "jp-does-not-compile": patch(A_PATH, A_JAVA, A_JAVA.replace('"MODE_BASE";', '"MODE_CHANGE"')),
    "jp-own-crash": patch(A_PATH, A_JAVA, mode(A_JAVA, "MODE_CRASH")),
    "jp-other-component-crash": patch(A_PATH, A_JAVA, mode(A_JAVA, "MODE_OTHER")),
    "jp-untrusted-crash": patch(A_PATH, A_JAVA, mode(A_JAVA, "MODE_UNTRUSTED")),
    "jp-error-root": patch(A_PATH, A_JAVA, mode(A_JAVA, "MODE_ERRROOT")),
    "jp-class-missing": patch(A_PATH, A_JAVA, mode(A_JAVA, "MODE_DUMPFAIL")),
    "jp-other-module": patch(B_PATH, B_JAVA, mode(B_JAVA, "MODE_LIFTCHANGE")),
    "jp-refused": patch(A_PATH, A_JAVA, mode(A_JAVA, "MODE_REFUSED")),
    "jp-lift": patch(B_PATH, B_JAVA, mode(B_JAVA, "MODE_LIFTCHANGE")),
    "jp-lift-internal": patch(B_PATH, B_JAVA, mode(B_JAVA, "MODE_LIFTINTERNAL")),
}


def write(path, text, executable=False):
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_text(text, encoding="utf-8")
    if executable:
        path.chmod(path.stat().st_mode | stat.S_IXUSR | stat.S_IXGRP | stat.S_IXOTH)


# plant's javac list (mutation/RunCatalog.java, compileMemory; Δ2): the install's module jars are what phase B's unpatched rebuild makes (Δ1)
PLANT_JAVAC = ["--release", "21", "-encoding", "UTF-8", "-Xlint:all", "-Werror", "-proc:none", "-g"]
# the pin is the build tool's own Lean version; the package manifest lists no package, in the closed shape phase A reads (emptyPackages)
PIN = "leanprover/lean4:v" + re.search(r"\(Lean version ([0-9.]+)\)", LAKE).group(1)
MANIFEST = '{"version": "1.2.0", "packagesDir": ".lake/packages", "packages": [], "name": "Standin", "lakeDir": ".lake", "fixedToolchain": false}\n'
# git as the class E_G runs it (round 8's form): no inherited variable, no system or global configuration; the identity as -c options
GIT = ["git", "-c", "user.name=standin", "-c", "user.email=standin@invalid", "-c", "commit.gpgsign=false"]
GIT_ENV = {"PATH": "/usr/local/bin:/usr/bin:/bin", "GIT_CONFIG_NOSYSTEM": "1", "GIT_CONFIG_GLOBAL": "/dev/null"}


def main():
    out = Path(sys.argv[1])
    runner = Path(sys.argv[2])
    root = out / "root"
    write(root / "bin/achates", '#!/usr/bin/env bash\nexec "$(dirname "$(dirname "$(readlink -f "$0")")")/frontend/cli/build/install/achates/bin/achates" "$@"\n', True)
    install = root / "frontend/cli/build/install/achates"
    write(install / "bin/achates", CLI, True)
    write(root / A_PATH, A_JAVA)
    write(root / B_PATH, B_JAVA)
    classes = out / "installed-classes"
    subprocess.run(["javac", *PLANT_JAVAC, "-d", str(classes), str(root / A_PATH), str(root / B_PATH)], check=True)
    (install / "lib").mkdir(parents=True, exist_ok=True)
    write(out / "resources/standin.txt", "a resource the module jar keeps\n")
    subprocess.run(["jar", "cf", str(install / "lib/own-0.1.0.jar"), "-C", str(classes), "achates/own", "-C", str(out / "resources"), "standin.txt"], check=True)
    subprocess.run(["jar", "cf", str(install / "lib/lift-0.1.0.jar"), "-C", str(classes), "achates/lift"], check=True)
    subprocess.run(["jar", "cf", str(install / "lib/base-0.1.0.jar"), "-C", str(out / "resources"), "standin.txt"], check=True)
    write(root / "lean/AchatesExec/Java.lean", JAVA_LEAN)
    write(root / "lean/AchatesExec/Jdk.lean", JDK_LEAN)
    write(root / "lean/AchatesProof/Present.lean", "-- a proof module that is there\n")
    # the Lake route and what its check requires of a checkout (M8-T5s): the three configuration files, each equal to its BuildConfig copy
    write(root / "scripts/lake.sh", ROUTE, True)
    for name, text in (("lakefile.toml", LAKEFILE), ("lake-manifest.json", MANIFEST), ("lean-toolchain", PIN + "\n")):
        write(root / "lean" / name, text)
        write(root / "lean/AchatesProof/BuildConfig" / name, text)
    write(root / "tests/values/int.txt", "0\n")
    for op in ["okop", "failop", "nostart", "silent", "absI"]:
        write(root / "conformance/cases" / (op + ".case"), "# stand-in case of " + op + "\n")
    write(root / "mutation/catalog.toml", "# The stand-in catalog of review/M5-F3b-f2 (tools/standin.py)\n\n" + "\n".join(CATALOG))
    for id, text in PATCHES.items():
        write(root / "mutation/patches" / (id + ".patch"), text)
    (root / "mutation/RunCatalog.java").write_bytes(runner.read_bytes())   # the runner launched is the runner phase A snapshots
    write(out / "toolchains" / PIN.replace("/", "--").replace(":", "---") / "bin/lake", LAKE, True)
    for words in (["init", "-q"], ["add", "-A"], ["commit", "-q", "-m", "the stand-in checkout of review/M5-F3b-f2"]):
        subprocess.run(GIT + words, cwd=root, env=GIT_ENV, check=True)


main()
