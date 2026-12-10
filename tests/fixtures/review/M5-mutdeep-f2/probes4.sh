#!/usr/bin/env bash
# Reviewer step 0 of M5-mutdeep-f2, round 4 (docs/reviews/M5-mutdeep-f2.md, "Step 0, round 4"): probes of round 4's amendments, MC5 (a)'s key
# and copy rule, MC5 (d)'s plant by its effect, MC4's progress and MC6. No code of the form exists, so each probe runs today's install, Lake
# and Lean as round 4's form would run them, with MC5 (d)'s environment.
#
#   probes4.sh [repo root]      one foreground run; about 25 CPU s, under 1 min; no Lean build of lean/
#
# Sections (the record names them):
#   exit1   MC6's hidden command reads L1 from exit 1: what exit the install's JVM gives when it cannot start (the address space refused,
#           standing in for the machine), and when a command meets an exception it does not handle (picocli's default); where RunCatalog
#           reads a command's exit 1 without its output.
#   lake    MC6's classifier on the pinned Lake: what Lake writes when Lean ends by itself (exit 1 or 137, with and without an error of its
#           own before), when an imported .olean is cut short, for a missing import, an import cycle and a late import, for deep recursion
#           at three stack limits; and what Lean writes when it cannot make a thread.
#   copy    MC5 (a)'s copy rule against `git ls-files -z -co --exclude-standard`: an untracked FIFO, a tracked file replaced by a FIFO, a
#           tracked directory replaced by a link, an untracked repository, a tracked file under an ignored link; each listed path's own kind.
#   cap     N19: the capabilities of this session, and which tool that a command of a run starts is set-user-id or has file capabilities.
#   equiv   the equivalence check: where RunCatalog reads its proof, where it builds and runs Lean, what the key holds (lines, no run).
#   launch  RunCatalog is started from its source: a source-launched stand-in that judges by a constant, then copies its own source as
#           the snapshot does, with the source edited between the two.
#
# Scratch: build/rv4md2-<pid>-<time>/ (a new directory each run). Record: <scratch>/record.txt (also on stdout).
set -euo pipefail
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
repo="${1:-$here/../../../..}"
repo="$(cd "$repo" && pwd)"
bash "$repo/scripts/lake.sh" --root "$repo" --check || exit 1
work="$repo/build/rv4md2-$$-$(date +%s)"
mkdir -p "$work"
toolchain="$(cat "$repo/lean/lean-toolchain")"
elan_real="${ELAN_HOME:-$HOME/.elan}"
tcname="$(printf '%s' "$toolchain" | sed -e 's|/|--|' -e 's|:|---|')"
TC="$elan_real/toolchains/$tcname"
JH="$(dirname "$(dirname "$(readlink -f "$(command -v java)")")")"
install="$repo/frontend/cli/build/install/achates"
norm() { sed -e "s|$work|<work>|g" -e "s|$repo|<repo>|g" -e "s|$TC|<toolchain>|g" -e "s|$JH|<jdk>|g" -e 's/([0-9.]*m\?s)/(<t>)/'; }
say() { printf '%s\n' "$*"; }
exec > >(tee "$work/record.txt") 2>&1

# MC5 (d)'s environment for a directory of its own ($1), as probes3.sh's `fixed`.
fixed() {
  local own="$1"; shift
  mkdir -p "$own/elan" "$own/home" "$own/cache" "$own/config" "$own/tmp" "$own/store"
  chmod 555 "$own/elan"
  env -i PATH="$TC/bin:$JH/bin:/usr/local/bin:/usr/bin:/bin" JAVA_HOME="$JH" ELAN_HOME="$own/elan" HOME="$own/home" XDG_CACHE_HOME="$own/cache" \
    XDG_CONFIG_HOME="$own/config" TMPDIR="$own/tmp" JAVA_OPTS="-Duser.home=$own/home -Djava.io.tmpdir=$own/tmp -XX:ActiveProcessorCount=1" \
    GIT_CEILING_DIRECTORIES="$own" ACHATES_CACHE="$own/store" ACHATES_NO_REBUILD=1 LANG="${LANG:-C.UTF-8}" "$@"
}
g() { git -C "$1" -c core.hooksPath=/dev/null -c user.name=probe -c user.email=probe@example.invalid -c init.defaultBranch=main "${@:2}"; }
first() { (grep -v -e '^\s*at ' -e '^trace:' || true) | head -"${1:-3}" | norm | tr '\n' '|' | cut -c1-300; }

say "== probes4: toolchain $toolchain at $(echo "$TC" | norm) (by elan's naming, elan not run); jdk $(echo "$JH" | norm); $(nproc) cores; load $(cut -d' ' -f1-3 /proc/loadavg)"
[ -x "$TC/bin/lake" ] || { say "no toolchain at $TC"; exit 2; }
[ -x "$install/bin/achates" ] || { say "no install at $install"; exit 2; }

# ---------------------------------------------------------------- exit1
X="$work/exit1"
mkdir -p "$X"
say "== exit1: the exit of a CLI command (the install, MC5 (d)'s environment) that fails for no reason of Lean's"
set +e
fixed "$X/a" "$install/bin/achates" --version > "$X/a.out" 2>&1; e=$?
say "(a) \`achates --version\`: exit $e :: $(first 1 < "$X/a.out")"
fixed "$X/b" bash -c 'ulimit -v 2000000; exec "$0" --version' "$install/bin/achates" > "$X/b.out" 2>&1; e=$?
say "(b) the same, with the JVM's address space refused (ulimit -v 2000000, standing in for a machine that refuses memory): exit $e :: $(first 3 < "$X/b.out")"
fixed "$X/c" "$install/bin/achates" conformance --ops aaload --profile smoke --root "$repo" --cache /dev/null/x > "$X/c.out" 2>&1; e=$?
say "(c) \`achates conformance --ops aaload --profile smoke --cache /dev/null/x\` (an exception the command does not handle: picocli's default): exit $e :: $(first 2 < "$X/c.out")"
set -e
say "(d) where RunCatalog reads a command's exit without its output (mutation/RunCatalog.java, as on this branch):"
grep -n -e 'if (build.exit != 0)' -e 'if (r.exit == 124 || r.exit == 2)' -e 'if (r.exit == 1) {' -e 'static final Set<String> KEPT' "$repo/mutation/RunCatalog.java" | sed 's/^/    /' | cut -c1-200
say "    and where it reads the output too: judge (a rewrite) needs the differential's summary, judgePatch (a java patch) a reported failure:"
grep -n -e 'if (r.exit() == 1 && fail > 0)' -e 'suite exits 1 without a reported failure' "$repo/mutation/RunCatalog.java" | sed 's/^/    /' | cut -c1-200

# ---------------------------------------------------------------- lake
K="$work/lake"
P="$K/pkg"
mkdir -p "$P/P"
printf 'name = "P"\ndefaultTargets = ["P"]\n\n[[lean_lib]]\nname = "P"\nglobs = ["P.*"]\n' > "$P/lakefile.toml"
printf '%s\n' "$toolchain" > "$P/lean-toolchain"
printf 'def a : Nat := 1\n' > "$P/P/A.lean"
printf 'import P.A\ndef b : Nat := a + 1\n' > "$P/P/B.lean"
printf 'def bad : Nat := "s"\n' > "$P/P/Bad.lean"
printf 'def w (x : Nat) : Nat := 1\n#eval (IO.Process.exit 1 : IO Unit)\n' > "$P/P/Exit1.lean"
printf 'def w (x : Nat) : Nat := 1\ndef bad : Nat := "s"\n#eval (IO.Process.exit 1 : IO Unit)\n' > "$P/P/ErrExit1.lean"
printf 'def w (x : Nat) : Nat := 1\ndef bad : Nat := "s"\n#eval (IO.Process.exit 137 : IO Unit)\n' > "$P/P/ErrExit137.lean"
printf 'import P.Nope\ndef c : Nat := 1\n' > "$P/P/BadImport.lean"
printf 'import P.Cyc2\ndef c1 : Nat := 1\n' > "$P/P/Cyc1.lean"
printf 'import P.Cyc1\ndef c2 : Nat := 1\n' > "$P/P/Cyc2.lean"
printf 'def x : Nat := 1\nimport P.A\n' > "$P/P/LateImport.lean"
printf 'def f : Nat -> Nat\n  | 0 => 0\n  | n+1 => f n + 1\ntheorem t : f 20000 = 20000 := rfl\n' > "$P/P/Deep.lean"
printf 'def big : Nat := (List.replicate 200000000 7).foldl Nat.add 0\n#eval big\n' > "$P/P/Mem.lean"
lk() { (cd "$P" && fixed "$K/own" bash -c "$1" > "$K/lk.out" 2>&1); }
lkline() {   # $1 label, $2 the shell line run in the package
  set +e; lk "$2"; local e=$?; set -e
  local jobs codes pos
  jobs="$( (grep -oE '^(✖|⚠) \[[0-9]+/[0-9]+\] [A-Za-z]+ [^ ]+' "$K/lk.out" || true) | tr '\n' ' ')"
  codes="$( (grep -oE 'exited with code [0-9]+' "$K/lk.out" || true) | sort -u | tr '\n' ' ')"
  pos="$(grep -cE '^error: [^ ]+\.lean:[0-9]+:[0-9]+: ' "$K/lk.out" || true)"
  say "  $1: lake exit $e; failed jobs: ${jobs:-none}; exit-code lines: ${codes:-none}; positioned errors: $pos :: $((grep -E '^error:' "$K/lk.out" || true) | (grep -v 'build failed' || true) | head -2 | norm | tr '\n' '|' | cut -c1-200)"
}
say "== lake: Lake's report for each kind of failure (the pinned Lake, MC5 (d)'s environment); L1 needs exit 1, failed jobs of modules with errors at positions, no exit-code line"
lkline "P.A, the control" 'exec lake build P.A'
lkline "P.Bad, a type error (P11)" 'exec lake build P.Bad'
lkline "P.Exit1, a warning, then Lean exits 1 by itself" 'exec lake build P.Exit1'
lkline "P.ErrExit1, an error at a position, then Lean exits 1 by itself" 'exec lake build P.ErrExit1'
lkline "P.ErrExit137, an error at a position, then Lean exits 137" 'exec lake build P.ErrExit137'
lk 'exec lake build P.B' || true
sz="$(stat -c %s "$P/.lake/build/lib/lean/P/A.olean")"
truncate -s $((sz / 2)) "$P/.lake/build/lib/lean/P/A.olean"
printf 'import P.A\ndef b : Nat := a + 2\n' > "$P/P/B.lean"
lkline "P.B after its import's .olean is cut to half (a torn write)" 'exec lake build P.B'
lkline "P.BadImport, an import of a module that does not exist" 'exec lake build P.BadImport'
lkline "P.Cyc1, an import cycle" 'exec lake build P.Cyc1'
lkline "P.LateImport, an import after a declaration" 'exec lake build P.LateImport'
for s in 1024 8192 65536; do
  rm -f "$P/.lake/build/lib/lean/P/Deep."*
  lkline "P.Deep, f 20000 = 20000 by rfl, ulimit -s $s" "ulimit -s $s; exec lake build P.Deep"
done
for v in 3500000 5000000; do
  set +e; (cd "$P" && fixed "$K/own" bash -c "ulimit -v $v; exec lean --json P/Mem.lean" > "$K/mem.out" 2>&1); e=$?; set -e
  say "  lean --json P/Mem.lean alone, ulimit -v $v: exit $e :: $( (grep -v '^/' "$K/mem.out" || true) | head -2 | norm | tr '\n' '|' | cut -c1-200)"
done

# ---------------------------------------------------------------- copy
C="$work/copy"
co="$C/co"
mkdir -p "$co/d" "$co/e" "$C/outside/d" "$C/outside/i"
printf 'one\n' > "$co/d/f"; printf 'two\n' > "$co/e/g"; printf 'three\n' > "$co/h"; mkdir -p "$co/i"; printf 'four\n' > "$co/i/k"
g "$co" init -q; g "$co" add -A; g "$co" commit -qm base
printf 'outside\n' > "$C/outside/d/f"; printf 'outside, ignored\n' > "$C/outside/i/k"
mkfifo "$co/fifo1"
rm "$co/h"; mkfifo "$co/h"
rm -r "$co/d"; ln -s "$C/outside/d" "$co/d"
printf 'i\n' > "$co/.gitignore"; rm -r "$co/i"; ln -s "$C/outside/i" "$co/i"
mkdir -p "$co/sub"; g "$co/sub" init -q; printf 'x\n' > "$co/sub/y"; g "$co/sub" add -A; g "$co/sub" commit -qm s
say "== copy: a scratch checkout: an untracked FIFO fifo1; tracked h replaced by a FIFO; tracked d/ replaced by a link; tracked i/k under i/, replaced by a link that .gitignore names; an untracked repository sub/"
say "the listing (git ls-files -z -co --exclude-standard), each path's own kind (stat, which does not follow the last component) and its first bytes when a regular file:"
g "$co" ls-files -z -co --exclude-standard | while IFS= read -r -d '' p; do
  k="$(stat -c %F "$co/$p")"
  b=""; [ "$k" = "regular file" ] && b=" :: $(head -c 20 "$co/$p" | tr '\n' ' ')"
  say "    $p: $k$b"
done
say "  fifo1 listed: $(g "$co" ls-files -z -co --exclude-standard | tr '\0' '\n' | grep -cx fifo1 || true)"

# ---------------------------------------------------------------- cap
say "== cap: this session's $(grep -E '^Cap(Eff|Prm|Amb|Bnd)' /proc/self/status | tr '\t\n' ' ')(bit 1 of CapEff is CAP_DAC_OVERRIDE)"
tools=""
for t in java javac lake lean leanc clang ld.lld git cp tar bash sh env uname dirname xargs sed; do
  p="$(PATH="$TC/bin:$JH/bin:/usr/local/bin:/usr/bin:/bin" command -v "$t" || true)"
  [ -n "$p" ] && tools="$tools $(readlink -f "$p")"
done
say "  set-user-id, set-group-id or with file capabilities among the tools a command starts:$(python3 - $tools <<'EOF'
import os, stat, sys
hits = []
for p in sys.argv[1:]:
    m = os.stat(p).st_mode
    try:
        cap = os.getxattr(p, "security.capability")
    except OSError:
        cap = None
    if m & (stat.S_ISUID | stat.S_ISGID) or cap:
        hits.append(p)
print(" " + (" ".join(hits) if hits else "none") + " (of %d)" % len(sys.argv[1:]))
EOF
)"

# ---------------------------------------------------------------- equiv
say "== equiv: the equivalence check (docs/mutation.md, mutation/equivalent/<id>.lean), as on this branch: where it reads the proof, where it builds and runs Lean, and what the key holds"
grep -n -e 'v = equivalent(one(m' -e 'store(memo, memoKey(m, stamp), v)' -e 'proofDigest(root, m), stamp' -e 'Path proof = proofPath(root, v.m())' \
  -e 'Files.writeString(module, equivalenceSource' -e 'Path dir = scratch.resolve("control");' -e 'List.of("lake", "build", "AchatesExec"), Map.of(), 900);' \
  -e 'List.of("lake", "env", "lean", module.toString())' "$repo/mutation/RunCatalog.java" | sed 's/^/    RunCatalog.java:/' | cut -c1-190
say "  the form's list of RunCatalog's own reads (plan/M5-tasks.md): $(grep -o 'RunCatalog reads from `shared/tree` too [^.]*' "$repo/plan/M5-tasks.md" | head -1)"
say "  who writes the proofs (agents/paths.toml, triage): $(grep -A1 '^\[triage\]' "$repo/agents/paths.toml" | grep -o '"mutation/equivalent/\*\*"' || echo none); C1's target (plan/C1.md): $(grep -c 'mutation/equivalent/' "$repo/plan/C1.md") line(s)"
say "  proofs in this checkout's listing: $(g "$repo" ls-files -co --exclude-standard -- mutation/equivalent | wc -l)"

# ---------------------------------------------------------------- launch
N="$work/launch"
mkdir -p "$N"
cat > "$N/Judge.java" <<'EOF'
import java.nio.file.*;
public class Judge {
  static final int RULE = 1;   // stands for RunCatalog's judging code
  public static void main(String[] a) throws Exception {
    Path src = Path.of(a[0]), go = Path.of(a[1]), snap = Path.of(a[2]);
    while (!Files.exists(go)) Thread.sleep(50);   // stands for `bin/achates --version`, before the snapshot
    Files.copy(src, snap);                         // the snapshot copies the listed file
    String kept = Files.readString(snap).replaceAll("(?s).*RULE = (\\d+);.*", "$1");
    System.out.println("judged by the rule compiled at launch: " + RULE + "; the snapshot (and so the key) holds the rule " + kept);
  }
}
EOF
java -XX:ActiveProcessorCount=1 "$N/Judge.java" "$N/Judge.java" "$N/go" "$N/snap.java" > "$N/out" 2>&1 &
jp=$!
sleep 3
sed -i 's/RULE = 1;/RULE = 2;/' "$N/Judge.java"
touch "$N/go"
wait "$jp" || true
say "== launch: a source-launched stand-in (java Judge.java, as MutateCommand starts java mutation/RunCatalog.java), its source edited after launch and before its snapshot: $(cat "$N/out")"

say "probes4: record in $(echo "$work" | norm)/record.txt"
