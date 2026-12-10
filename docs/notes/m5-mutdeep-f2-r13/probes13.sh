#!/usr/bin/env bash
# Round 13's probes (architect, M5-mutdeep-f2, 2026-10-12; decision "M5-mutdeep-f2, round 13's form"). Not K (d): each shows that a
# mechanism the form names runs, once, in the agent image, in a clean environment (env -i, the JDK's bin and /usr/local/bin:/usr/bin:/bin).
#   confine   P31: a Landlock domain (confine13.py) whose writable places are a scratch directory and /dev, and in which the shared
#             store is not readable: a write in the scratch, a write in a decoy outside it (refused), a read of the shared store
#             (refused), a read of the toolchain's home (allowed; counted, not named), and two CLI JVMs under it: `fixtures list --json`
#             and `gen --seed 1 --count 1` through the install's own launcher, each with ACHATES_CACHE a store in the scratch; the Lean
#             toolchain through its proxy, in lean/ (it reads the toolchain's home and writes nothing there); and a JVM's temporary
#             directory (Tmp13.java): java.io.tmpdir is /tmp whatever TMPDIR says, so a domain for the CLI's suites grants /tmp
#   walk      P32: walk13.py over that store and over a store holding the gate's own memo of a step (scripts/memo.sh's memo_record,
#             as memo_step and bg_end write it, and gate.sh's cost_record, as bg_end writes it): the generator's root entry (F25's) is
#             red under the exact pattern; the records of a step named by the listing pass; with the step not named, a stray
#             temporary file, and an entry at the store's root, red; the layout scan of the scratch finds the generator's entry and
#             nothing else outside the store
#   bytecode  P33: by javap over the install's own jars (those holding classes of the achates packages), the invocations of the
#             two methods that set a result's hit flag (OpResult.asCached, MethodResult.asCached, and OpResult.withCached) and of the
#             two result types' constructors, by class: only Harness and Diff call asCached, nothing calls withCached, the CLI's jar
#             calls none of them; the call sites of EvidenceJudge.run in the CLI's jar; the method handles that run, read and write name
#   bash docs/notes/m5-mutdeep-f2-r13/probes13.sh [confine walk bytecode]      (from the worktree's root; writes only under a new
#   temporary directory, which it removes; never ACHATES_CACHE's store or the checkout)
set -u
CO=$(pwd); here=$(cd "$(dirname "$0")" && pwd)
[ -x "$CO/bin/achates" ] || { echo "run from the worktree's root"; exit 2; }
S=$(mktemp -d); trap 'rm -rf "$S"' EXIT
mkdir -p "$S/w/store" "$S/w/tmp" "$S/w/home" "$S/w/cwd" "$S/decoy"
JDK=/opt/java/openjdk; INSTALL="$CO/frontend/cli/build/install/achates"
SHARED=$(readlink -f "${ACHATES_CACHE:-/cache/achates}")
ENV=(env -i PATH="$JDK/bin:/usr/local/bin:/usr/bin:/bin" HOME="$S/w/home" TMPDIR="$S/w/tmp" LANG=C.UTF-8 ACHATES_NO_REBUILD=1)
TOOLCHAINS=$(dirname "$(dirname "$(readlink -f "$(command -v lean 2>/dev/null || echo /nonexistent/x/y)")")")   # the toolchain's own directory, outside the shared store
CONFINE=(python3 "$here/confine13.py" --write "$S/w" --deny-read "$SHARED" --)
mask() { sed -e "s#$S#<scratch>#g" -e "s#$CO#<worktree>#g" -e "s#$TOOLCHAINS#<toolchain>#g"; }   # paths only: the output names no tool
secs=("$@"); [ ${#secs[@]} -eq 0 ] && secs=(confine walk bytecode)
bad=0
expect() { if [ "$2" = "$3" ]; then echo "   ok   $1: $3"; else echo "   BAD  $1: wanted $2, got $3"; bad=$((bad + 1)); fi; }
for sec in "${secs[@]}"; do case $sec in
confine)
  echo "== confine (P31): host load $(cut -d' ' -f1 /proc/loadavg)"
  out=$("${ENV[@]}" "${CONFINE[@]}" bash -c '
    (echo a > "$0/store/../w-ok") 2>/dev/null && echo "scratch-write ok" || echo "scratch-write refused"
    (echo b > "$1/x") 2>/dev/null && echo "decoy-write ok" || echo "decoy-write refused"
    ls "$2" >/dev/null 2>&1 && echo "shared-read ok" || echo "shared-read refused"
    ls "$3" >/dev/null 2>&1 && echo "toolchain-read ok" || echo "toolchain-read refused"
    ls "$(dirname "$2")" >/dev/null 2>&1 && echo "parent-listing ok" || echo "parent-listing refused"
  ' "$S/w" "$S/decoy" "$SHARED" "$TOOLCHAINS" 2>&1 | mask)
  printf '%s\n' "$out" | sed 's/^/   /'
  expect "a write in the scratch" "scratch-write ok" "$(printf '%s\n' "$out" | grep -o 'scratch-write [a-z]*')"
  expect "a write in a decoy outside it" "decoy-write refused" "$(printf '%s\n' "$out" | grep -o 'decoy-write [a-z]*')"
  expect "a read of the shared store" "shared-read refused" "$(printf '%s\n' "$out" | grep -o 'shared-read [a-z]*')"
  expect "a read of the toolchain's home" "toolchain-read ok" "$(printf '%s\n' "$out" | grep -o 'toolchain-read [a-z]*')"
  expect "nothing written in the decoy" "0" "$(find "$S/decoy" -mindepth 1 | wc -l)"
  t0=$(date +%s.%N)
  ( cd "$CO" && "${ENV[@]}" ACHATES_CACHE="$S/w/store" "${CONFINE[@]}" "$CO/bin/achates" fixtures list --json > "$S/w/list.json" 2> "$S/w/list.err" ); rc=$?
  t1=$(date +%s.%N)
  expect "fixtures list --json under the domain: exit" "0" "$rc"
  [ "$rc" = 0 ] || mask < "$S/w/list.err" | tail -5 | sed 's/^/      /'
  echo "   fixtures list: $(wc -c < "$S/w/list.json") bytes of JSON, $(awk "BEGIN{printf \"%.1f\", $t1-$t0}") s"
  ( cd "$S/w/cwd" && "${ENV[@]}" ACHATES_CACHE="$S/w/store" "${CONFINE[@]}" "$INSTALL/bin/achates" gen --seed 1 --count 1 --out "$S/w/gen-out" > "$S/w/gen.out" 2> "$S/w/gen.err" ); rc=$?
  expect "gen --seed 1 --count 1 --out <scratch> through the install's launcher under the domain: exit" "0" "$rc"
  [ "$rc" = 0 ] || mask < "$S/w/gen.err" | tail -5 | sed 's/^/      /'
  v=$(cd "$CO/lean" && "${ENV[@]}" ELAN_HOME="$TOOLCHAINS" PATH="$TOOLCHAINS/bin:$JDK/bin:/usr/local/bin:/usr/bin:/bin" "${CONFINE[@]}" lean --version 2>&1); rc=$?
  expect "the Lean toolchain through its proxy on PATH under the domain: exit" "0" "$rc"
  echo "   $(printf '%s\n' "$v" | grep -i 'version' | head -1 | cut -c1-60)"
  "$JDK/bin/javac" -d "$S/w/tmp" "$here/Tmp13.java" 2>&1 | mask
  out=$("${ENV[@]}" "${CONFINE[@]}" "$JDK/bin/java" -cp "$S/w/tmp" Tmp13 2>&1 | mask)
  printf '%s\n' "$out" | sed 's/^/   without \/tmp: /'
  expect "a JVM's temporary directory, /tmp not granted" "refused" "$(printf '%s\n' "$out" | grep -o '^refused')"
  out=$("${ENV[@]}" python3 "$here/confine13.py" --write "$S/w:/tmp" --deny-read "$SHARED" -- "$JDK/bin/java" -cp "$S/w/tmp" Tmp13 2>&1 | mask)
  printf '%s\n' "$out" | sed 's/^/   with \/tmp: /'
  expect "a JVM's temporary directory, /tmp granted" "made under tmpdir" "$(printf '%s\n' "$out" | grep -o '^made under tmpdir')"
  ;;
walk)
  echo "== walk (P32)"
  st="$S/w/store"
  echo "   the store after confine's two CLI runs:"; python3 "$here/walk13.py" list "$st" | sed -E 's/[0-9a-f]{64}/<key>/g'
  : > "$S/names"
  python3 "$here/walk13.py" gate-memo "$st" "$S/names" > /dev/null; expect "the exact pattern over it (the generator's root entry)" "1" "$?"
  python3 "$here/walk13.py" layout "$S/w" "$st" > /dev/null; expect "the layout scan of the scratch outside the store" "0" "$?"
  python3 "$here/walk13.py" layout "$S/w" | sed -E 's/[0-9a-f]{30,}/<key>/g'
  python3 "$here/walk13.py" layout "$S/w" > /dev/null; expect "the layout scan of the whole scratch (finds the generator's entry)" "1" "$?"
  m="$S/memo"; mkdir -p "$m"
  ( cd "$CO" && ACHATES_CACHE="$m" bash -c '. scripts/memo.sh; e=$(memo_path "$(memo_key tree "lint the fixtures")"); memo_record "$e" "achates fixtures lint"' )
  printf 'achates fixtures lint\n' > "$S/names"
  python3 "$here/walk13.py" gate-memo "$m" "$S/names" > /dev/null; expect "a memo record of a listed step" "0" "$?"
  ( cd "$CO" && ACHATES_CACHE="$m" bash -c '. scripts/gate.sh > /dev/null 2>&1; cost_record "achates fixtures lint" 3000000' )
  python3 "$here/walk13.py" gate-memo "$m" "$S/names" > /dev/null; expect "and gate.sh's cost_record of it (bg_end's)" "0" "$?"
  python3 "$here/walk13.py" list "$m" | sed -E 's/[0-9a-f]{64}/<key>/; s/ [0-9a-f]{16}$/ <bytes>/'
  : > "$S/none"; python3 "$here/walk13.py" gate-memo "$m" "$S/none" > /dev/null; expect "the same record, its step not listed" "1" "$?"
  cp -r "$m" "$S/memo2"; d=$(ls "$S/memo2/gate" | grep -E "^[0-9a-f]{2}$"); : > "$S/memo2/gate/$d/.tmp-1.part"
  python3 "$here/walk13.py" gate-memo "$S/memo2" "$S/names" > /dev/null; expect "a stray temporary file beside it" "1" "$?"
  cp -r "$m" "$S/memo3"; : > "$S/memo3/stray"
  python3 "$here/walk13.py" gate-memo "$S/memo3" "$S/names" > /dev/null; expect "an entry at the store's root" "1" "$?"
  e="$S/empty"; mkdir -p "$e"; python3 "$here/walk13.py" empty "$e" > /dev/null; expect "an empty store under 'empty'" "0" "$?"
  python3 "$here/walk13.py" empty "$m" > /dev/null; expect "the memo store under 'empty'" "1" "$?"
  python3 "$here/walk13.py" same "$m" "$m" > /dev/null; expect "a store against itself under 'same'" "0" "$?"
  python3 "$here/walk13.py" same "$m" "$S/memo2" > /dev/null; expect "the store against one with a stray file" "1" "$?"
  ;;
bytecode)
  echo "== bytecode (P33)"
  jars=(); for j in "$INSTALL"/lib/*.jar; do unzip -l "$j" 2>/dev/null | grep -q ' achates/' && jars+=("$j"); done
  echo "   jars holding achates classes: ${#jars[@]} of $(ls "$INSTALL"/lib/*.jar | wc -l)"
  : > "$S/calls"
  for j in "${jars[@]}"; do
    classes=$(unzip -Z1 "$j" | grep '^achates/.*\.class$' | sed 's/\.class$//; s#/#.#g')
    [ -n "$classes" ] || continue
    "$JDK/bin/javap" -c -p -cp "$j" $classes 2>/dev/null | awk -v jar="$(basename "$j")" '
      /^[a-z].* class |^class |^public .*class |^final class |^abstract class / { for (i = 1; i <= NF; i++) if ($i == "class" || $i == "interface") { cls = $(i + 1); break } }
      /^  [a-zA-Z].*\(.*\)( throws [^;]*)?;$/ { m = $0; sub(/ throws .*/, "", m) }
      /invoke[a-z]+ .*Method achates\/(conformance\/OpResult|diff\/MethodResult)\.(asCached|withCached|"<init>")/ { sub(/.*Method /, ""); print jar "\t" cls "\t" $0 }
      /invoke[a-z]+ .*Method achates\/cli\/EvidenceJudge\.run:/ || (cls == "achates.cli.EvidenceJudge" && /invoke[a-z]+ .*\/\/ Method run:\(/) { print jar "\t" cls "\trun-call in " m }
    ' >> "$S/calls"
  done
  echo "   the hit flag's setters and the two constructors, called from (jar, class, target):"
  grep -v 'run-call' "$S/calls" | awk -F'\t' '{ split($3, t, ":"); print "      " $1 "  " $2 "  " t[1] }' | sort | uniq -c
  expect "asCached called by classes other than Harness and Diff" "0" "$(grep -v run-call "$S/calls" | grep asCached | grep -vcE $'\tachates\\.(conformance\\.Harness|diff\\.Diff)\t')"
  expect "withCached called anywhere" "0" "$(grep -c withCached "$S/calls")"
  expect "the CLI's jar: setters or constructors called" "0" "$(grep -v run-call "$S/calls" | grep -c '^cli-')"
  echo "   EvidenceJudge.run's call sites in the CLI's jar:"
  grep 'run-call' "$S/calls" | awk -F'\t' '{ print "      " $2 ": " $3 }' | sed -E 's/ +/ /g; s/\([^)]*\)/(...)/; s/ (private|static|final|public) / /g' | sort | uniq -c
  expect "call sites of EvidenceJudge.run, all in EvidenceJudge" "3" "$(grep run-call "$S/calls" | grep -c $'\tachates\\.cli\\.EvidenceJudge\t')"
  expect "call sites of EvidenceJudge.run outside EvidenceJudge" "0" "$(grep run-call "$S/calls" | grep -vc $'\tachates\\.cli\\.EvidenceJudge\t')"
  echo "   the method handles named in run, read and write (invokedynamic):"
  "$JDK/bin/javap" -c -p -cp "$INSTALL/lib/cli-0.1.0.jar" achates.cli.EvidenceJudge | awk '
    /^  [a-zA-Z].*\(.*\)( throws [^;]*)?;$/ { m = $0; inm = (m ~ / (run|read|write)\(/) }
    inm && /invokedynamic/ { print "      in " m ": " $0 }' | sed -E 's/ +/ /g'
  "$JDK/bin/javap" -v -p -cp "$INSTALL/lib/cli-0.1.0.jar" achates.cli.EvidenceJudge | grep -oE 'REF_invokeStatic achates/cli/EvidenceJudge\.lambda\$run\$[0-9]+' | sort -u | sed 's/^/      handle: /'
  ;;
*) echo "unknown section $sec"; exit 2 ;;
esac; done
echo "probes13: $bad BAD"
exit $((bad > 0))
