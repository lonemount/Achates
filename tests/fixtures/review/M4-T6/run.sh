#!/usr/bin/env bash
# Reviewer fixtures for M4-T6 (`achates evidence`: `static-write`, `shared-vs-copied`, instance methods and constructors, and
# ALIAS_ARGS by check (5) at a call). Usage, from anywhere:
#   tests/fixtures/review/M4-T6/run.sh [--deep] [<repo root>]     (default: the current directory)
# Exit 0 when all pass. The gate runs this script (scripts/gate.sh, review_runs). Needs java, javac and bin/achates (fixtures build,
# evidence); tools/Judge6.java is compiled against the CLI's install (frontend/cli/build/install/achates/lib).
#
# The property (docs/fixture-format.md 6.2, 8 and 12.1; PLAN 9.4; decision "M4-S2" item 6): for a judged method M,
#   - `monitor` with ALIAS_ARGS passes only on a violation of check (5) in an activation of M: at a call that the activation makes to
#     a method of the fixture's classes (recursive calls included, the witness's own call into M not), or, since C1-S4-f1, at an
#     invokestatic, invokevirtual or invokeinterface whose named owner is a class of the JDK's image (fixture-format 6.2), an object
#     reachable from two or more reference arguments (the receiver included; value-class objects left out) whose own cells differ at
#     the call's return.
#     The overlap must be one the activation made: one the witness made before it is not the rejected pattern (PLAN 9.4), as the
#     sharing the arguments already had at entry is not the method's for checks (1) to (4) (review M3-T6 F1, F2);
#   - `static-write` passes when, after every class of the fixture is initialised (the primary first, then by binary name), a deep
#     snapshot of all their statics (primitives, String and boxed values by value, arrays by element, objects of fixture classes by
#     field, sharing tracked) differs after some activation of M from the one before it;
#   - `shared-vs-copied` passes when the witness, run with true and with false in two fresh loaders, completes both times with an
#     activation of M in each and two different results (arrays by element);
#   - instance methods and constructors are activations like static methods (the receiver is argument 0; a constructor's arguments
#     are its declared ones and its result the new object), for every kind.
#
#   1. The probes of tools/probes (javac, ECJ) as fixtures of a scratch root of milestone M4: `achates evidence --all --verbose`
#      must give every line of tools/attribution.txt: check (5) at calls (Calls5: 23 methods; Implicit5: two targets of one run;
#      Jdk5, C1-S4-f1: at JDK calls, the cells compared and the forest at entry as at a fixture call), F1 (PreAlias: the witness aliases
#      the arguments, then takes the innocent call), F3 (FreshShared, round 2: the activation moves a fresh row into the matrix the
#      witness passed twice, then takes the innocent call), static-write (StaticShapes, StaticOrder, F2: StaticEnum and StaticThrowable;
#      StaticBodies, round 2: an enum constant's class body, JDK caches), shared-vs-copied (Paired), one witness for two kinds (Mixed),
#      F6 (M4-T6b: Swallow.asm, SwallowPre.asm, VerifyCatch.asm under the assembler: a refusal of Weave, or a VerifyError of a woven
#      class, caught by the judged method; round 2: PairSwallow.asm, PairVerify.asm, the same under shared-vs-copied). The exit
#      code is 1: the probes' headers contradict the manifests of this branch on purpose (their verdict lines are not pinned).
#      A second run gives the same lines from the witness memo.
#   2. tools/Judge6.java over tools/objects: the object shapes through MonitorRun with the classification OwnChecker.classify gives
#      for their class records (the documents of this branch have none until M4-T2a's activation): check (5) with a receiver, an
#      object and its array, value objects, nested objects, F1 with objects and with fields; checks (1) to (3) on instance methods and
#      constructors, and the entry discount of review M3-T6 for objects; F3 with objects, a receiver and a constructor; F4 (round 3:
#      tools/objects/asm6/PreWrite.asm through the fixture assembler, the pins' compiler "assembler"): a constructor entered through a
#      this(...) whose caller stored the argument into the receiver first (tools/objects.txt); round 4: tools/objects/asm6/Reorder.asm,
#      the same with the store placed after the this(...) call in the code array and reached by a goto. Each listing is assembled
#      and classified alone, so one listing's refusal cannot pass another's pins. Round 5: four more orderings (asm6/Catch, Old,
#      Copy, Switch) that the frame-based refusal must see; asm6/Local0, F5 (a constructor's result read from an overwritten local 0;
#      open in round 5, judged since M4-T6b). M4-T6b: five more shapes of F5 (asm6/Handler0, Early0, Old0, Fresh0), Copy's F4 guard
#      with local 0 kept (asm6/Keep), and instance methods that overwrite local 0, woven and judged (asm6/Inst0).
#   --deep: (3) the kotlinc probe KtCalls.kt; (4) the waiting ownership fixtures with --with-waiting: every static-write and
#      shared-vs-copied check passes; (5) seven plants of frontend/evidence (copies compiled ahead of the install, never the tree):
#      each must change some expected line of step 1 against the unplanted run.
# About 25 CPU s in the gate part.
set -u
deep=0
if [ "${1:-}" = "--deep" ]; then deep=1; shift; fi
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
root="$(cd "${1:-.}" && pwd)"
jvm=(-XX:TieredStopAtLevel=1 -XX:+UseSerialGC -XX:-UsePerfData -XX:ActiveProcessorCount=1)
[ "$deep" = 1 ] && jvm=(-XX:+UseSerialGC -XX:-UsePerfData)
JAVA_OPTS="${jvm[*]}${JAVA_OPTS:+ $JAVA_OPTS}"; export JAVA_OPTS
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT
# M5-T10b (R3): the JVMs this set starts write the gate's class-loading log as well, the trace that cuts its install (`cli loaded`):
# a `java` first on PATH that adds JAVA_OPTS' -Xlog:class+load option and no other.
mkdir -p "$tmp/jvm" && printf '#!/bin/sh\nlog=""; for o in ${JAVA_OPTS:-}; do case "$o" in -Xlog:class+load*) log="$log $o" ;; esac; done\nexec "%s" $log "$@"\n' \
  "$(command -v java)" > "$tmp/jvm/java" && chmod +x "$tmp/jvm/java" && PATH="$tmp/jvm:$PATH"
fails=0
fail() { echo "FAIL $1"; fails=$((fails + 1)); }
ok() { echo "ok   $1"; }

for t in java javac; do
  command -v "$t" > /dev/null || { echo "M4-T6 review: FAIL $t is not on PATH" >&2; exit 1; }
done
achates="$root/bin/achates"
[ -x "$achates" ] || { echo "M4-T6 review: FAIL $achates is missing" >&2; exit 1; }
"$achates" --version > /dev/null || { echo "M4-T6 review: FAIL bin/achates does not run" >&2; exit 1; }
export ACHATES_NO_REBUILD=1   # --version above built it when stale; nothing below may start Gradle beside the gate
lib="$root/frontend/cli/build/install/achates/lib"
[ -f "$lib/evidence-0.1.0.jar" ] || { echo "M4-T6 review: FAIL the CLI's install has no evidence jar under $lib" >&2; exit 1; }

mkroot() {   # mkroot <dir> <probe>...: versions.toml, lean/lean-toolchain, a STATUS.md of milestone M4, the probes with the marker
  local r="$1"; shift
  mkdir -p "$r/tests/fixtures/review/probe" "$r/lean"
  cp "$root/versions.toml" "$r/"; cp "$root/lean/lean-toolchain" "$r/lean/"
  printf '# STATUS\n\n**Milestone:** M4\n\n## Waiting fixtures\n\n## Needs a human\n' > "$r/STATUS.md"
  local p
  for p in "$@"; do { echo "// achates-fixture"; tail -n +2 "$here/tools/probes/$p"; } > "$r/tests/fixtures/review/probe/$p"; done
}
build() {   # build <root>
  local r="$1"
  "$achates" fixtures build --root "$r" --out "$r/build/fixtures" --cache "$r/.achates-cache" > "$tmp/build.txt" 2>&1 || { tail -5 "$tmp/build.txt"; fail "fixtures build in $r"; return 1; }
  grep -q ' 0 error(s)' "$tmp/build.txt" || { tail -5 "$tmp/build.txt"; fail "fixtures build in $r reports errors"; return 1; }
}
evidence() {   # evidence <root> <log name> [--cache DIR] [--launcher CMD...]: sets rc
  local r="$1" name="$2"; shift 2
  "$achates" evidence --root "$r" --built "$r/build/fixtures" --cache "$r/.achates-cache" --show 0 --all --verbose "$@" > "$tmp/$name.txt" 2>&1; rc=$?
}
# expect <log name> <compilers>: every line of tools/attribution.txt whose compilers apply; prints "<n> <bad>", the missing lines
# (with what the run has for the id) to $tmp/<log name>.missing
expect() {
  local log="$1" comps="$2" n=0 bad=0 line file id cs text c want
  : > "$tmp/$log.missing"
  while IFS= read -r line; do
    case "$line" in ''|'#'*) continue ;; esac
    file="$(sed -E 's/^([^ ]+)  +.*/\1/' <<<"$line")"
    id="$(sed -E 's/^[^ ]+  +([^ ]+)  +.*/\1/' <<<"$line")"
    cs="$(sed -E 's/^[^ ]+  +[^ ]+  +([^ ]+)  +.*/\1/' <<<"$line")"
    text="$(sed -E 's/^[^ ]+  +[^ ]+  +[^ ]+  +//; s/  +#.*$//' <<<"$line")"
    [ "$cs" = all ] && { case "$file" in *.kt) cs=kotlinc ;; *) cs=javac,ecj ;; esac; }
    for c in ${cs//,/ }; do
      [[ " $comps " == *" $c "* ]] || continue
      n=$((n + 1))
      want="review/probe/$file [$c] $id: $text"
      grep -qF -- "$want" "$tmp/$log.txt" || { bad=$((bad + 1)); { echo "   missing: $want"; grep -F -- "review/probe/$file [$c] $id: ${text%% *}" "$tmp/$log.txt" | head -2 | sed 's/^/   got:     /'; } >> "$tmp/$log.missing"; }
    done
  done < "$here/tools/attribution.txt"
  echo "$n $bad"
}

PROBES=(Calls5.java Implicit5.java Jdk5.java PreAlias.java FreshShared.java StaticShapes.java StaticOrder.java StaticEnum.java StaticThrowable.java StaticBodies.java Paired.java Mixed.java Swallow.asm SwallowPre.asm VerifyCatch.asm PairSwallow.asm PairVerify.asm)
echo "== 1. the probes through achates evidence (javac, ECJ, the assembler): tools/attribution.txt"
A="$tmp/rootA"
mkroot "$A" "${PROBES[@]}"
if build "$A"; then
  evidence "$A" probesA
  [ "$rc" = 1 ] || fail "achates evidence on the probes: exit $rc (wanted 1: the probes contradict the manifests on purpose)"
  summary="$(grep '^evidence: ' "$tmp/probesA.txt" | tail -1)"
  read -r n bad < <(expect probesA "javac ecj assembler")
  if [ "$bad" = 0 ] && [ "$n" -ge 159 ]; then ok "every expected line, $n under javac, ECJ and the assembler ($summary)"
  else cat "$tmp/probesA.missing"; fail "$bad of $n expected lines are missing from the run ($summary)"; fi
  # VerifyCatch.asm and PairVerify.asm (F6) are left out: a refusal of their runs, VerifyError included, is an outcome their lines accept.
  vbad="$(grep 'VerifyError\|ClassFormatError\|did not complete' "$tmp/probesA.txt" | grep -v '^review/probe/\(VerifyCatch\|PairVerify\)\.asm ')"
  [ -n "$vbad" ] && { head -3 <<<"$vbad"; fail "a woven class did not load or verify, or a call did not close"; }
  evidence "$A" probesA2
  kinds=': monitor \|: static-write \|: shared-vs-copied '
  if diff <(grep "$kinds" "$tmp/probesA.txt" | sort) <(grep "$kinds" "$tmp/probesA2.txt" | sort) > /dev/null; then ok "a second run (the witness results from the memo) gives the same $(grep -c "$kinds" "$tmp/probesA2.txt") lines"
  else fail "the second run's evidence lines differ from the first's"; fi
  [ -d "$A/.achates-cache/evidence" ] && ok "the witness runs are stored under <cache>/evidence" || fail "no <cache>/evidence directory after the runs"
fi

echo "== 2. the object shapes through MonitorRun with the checker's classification (tools/Judge6.java, tools/objects.txt)"
mkdir -p "$tmp/j6" "$tmp/j6out"
if javac -nowarn -d "$tmp/j6" -cp "$lib/*" "$here/tools/Judge6.java" > "$tmp/j6c.txt" 2>&1; then
  java "${jvm[@]}" -Dprimary=obj6.Objs -cp "$tmp/j6:$lib/*" Judge6 "$here/tools/objects" "$tmp/j6out" "$here/tools/objects.txt" > "$tmp/j6.txt" 2>&1; rc=$?
  s="$(grep '^judge6: ' "$tmp/j6.txt" | tail -1)"
  pins="$(sed -E 's/^judge6: ([0-9]+) pins.*/\1/' <<<"$s")"; [[ "$pins" =~ ^[0-9]+$ ]] || pins=0
  if [ "$rc" = 0 ] && [[ "$s" == *" 0 failed" ]] && [ "$pins" -ge 87 ]; then ok "the object shapes ($s)"
  else grep -v '^ok \|^classes \|^OPEN ' "$tmp/j6.txt" | head -12; fail "the object shapes: exit $rc, '$s'"; fi
  # Open findings (pins "open:"): outside a round's scope, reported here and not failed (README, "Open findings").
  grep '^OPEN \|open finding' "$tmp/j6.txt" | sed 's/^/     /'
else head -5 "$tmp/j6c.txt"; fail "tools/Judge6.java does not compile against $lib"; fi

if [ "$deep" = 1 ]; then
  echo "== deep 3. the kotlinc probe"
  K="$tmp/rootK"
  mkroot "$K" KtCalls.kt
  if build "$K"; then
    evidence "$K" kt
    read -r n bad < <(expect kt "kotlinc")
    if [ "$bad" = 0 ] && [ "$n" -ge 7 ]; then ok "the kotlinc lines ($n)"; else cat "$tmp/kt.missing"; fail "$bad of $n kotlinc lines missing"; fi
  fi
  echo "== deep 4. the waiting ownership fixtures with --with-waiting: every static-write and shared-vs-copied check passes"
  ( cd "$root" && "$achates" fixtures build --with-waiting --out "$tmp/own-built" --cache "$tmp/own-cache" tests/fixtures/java/ownership tests/fixtures/kotlin/ownership > "$tmp/own-build.txt" 2>&1 ) || { tail -3 "$tmp/own-build.txt"; fail "the ownership fixtures do not build"; }
  ( cd "$root" && "$achates" evidence --with-waiting --built "$tmp/own-built" --cache "$tmp/own-cache" --verbose --show 0 tests/fixtures/java/ownership tests/fixtures/kotlin/ownership > "$tmp/own.txt" 2>&1 )
  passes="$(grep -c ': static-write pass: \|: shared-vs-copied pass: ' "$tmp/own.txt")"; bad="$(grep -c ': static-write fail: \|: shared-vs-copied fail: ' "$tmp/own.txt")"
  if [ "$passes" -ge 48 ] && [ "$bad" = 0 ]; then ok "ownership witnesses: $passes static-write and shared-vs-copied checks pass, none fails"
  else grep ': static-write fail: \|: shared-vs-copied fail: ' "$tmp/own.txt" | head -5; fail "ownership witnesses: $passes pass, $bad fail"; fi
  echo "== deep 5. plants of frontend/evidence, each compiled ahead of the install: some line of step 1 must change"
  src="$root/frontend/evidence/src/main/java/achates/evidence"
  plant() {   # plant <name> <file> <old> <new>
    local name="$1" file="$2" old="$3" new="$4" d="$tmp/plant-$1"
    mkdir -p "$d/src/achates/evidence" "$d/classes"
    cp "$src"/*.java "$d/src/achates/evidence/"
    python3 - "$d/src/achates/evidence/$file" "$old" "$new" <<'EOF' || { fail "plant $name: the text to replace is not in $file"; return; }
import sys
p, old, new = sys.argv[1:4]
s = open(p).read()
if s.count(old) != 1: sys.exit(1)
open(p, "w").write(s.replace(old, new))
EOF
    javac -nowarn -d "$d/classes" -cp "$lib/*" "$d"/src/achates/evidence/*.java > "$d/javac.txt" 2>&1 || { head -3 "$d/javac.txt"; fail "plant $name does not compile"; return; }
    java "${jvm[@]}" -cp "$d/classes:$lib/*" achates.cli.Main evidence --root "$A" --built "$A/build/fixtures" --cache "$d/cache" --show 0 --all --verbose > "$tmp/plant-$name.txt" 2>&1
    read -r n bad < <(expect "plant-$name" "javac ecj assembler")
    local changed; changed="$(diff <(grep '^   missing: ' "$tmp/probesA.missing") <(grep '^   missing: ' "$tmp/plant-$name.missing") | grep -c '^[<>]')"
    if [ "$changed" -gt 0 ]; then ok "plant $name: $changed expected line(s) change against the unplanted run ($bad of $n missing)"; else fail "plant $name: no line of step 1 changes against the unplanted run"; fi
  }
  plant witness-call Probe.java 'if (depth[i] > 0) active.add(i);' 'if (depth[i] > 0 || i == slot) active.add(i);'
  plant no-recursion Probe.java 'if (depth[i] > 0) active.add(i);' 'if (depth[i] > 0 && i != slot) active.add(i);'
  plant every-method Probe.java 'for (String finding : token.overlap().after()) for (int slot : token.active()) add(slot, finding);' 'for (String finding : token.overlap().after()) for (int slot = 0; slot < depth.length; slot++) add(slot, finding);'
  plant sorted-only MonitorRun.java "names.add(options.primary().replace('/', '.')); names.addAll(options.classes());" 'names.addAll(options.classes());'
  plant link-monitor-only MonitorRun.java 'for (String name : names) Class.forName(name, false, loader).getDeclaredMethods();' 'if (options.mode() == Mode.MONITOR) for (String name : names) Class.forName(name, false, loader).getDeclaredMethods();'
  # C1-S4-f1: no token at a JDK call (main's monitor before it: platform, shift, rows and refs fail again), and a JDK token that
  # credits [5] when two arguments are one object, with no comparison and no forest (equalCells, samePath, atEntry and bounds pass).
  plant jdk-closed Weave.java '|| !imageOwners.computeIfAbsent(owner, key -> imageOwner(key, content))) {' '|| true) {'
  plant jdk-count Probe.java 'var overlap = active.isEmpty() ? null : HeapMonitor.callEntry(arguments, owned);' 'var overlap = active.isEmpty() ? null : HeapMonitor.callEntry(arguments, owned); if (owner == null && overlap != null) { var seen = new IdentityHashMap<Object, Boolean>(); for (Object a : arguments) if (a != null && seen.put(a, Boolean.TRUE) != null) for (int i : active) { findings.get(i).add("rule 5: two arguments are one object"); rules.get(i).add(5); } }'
fi

echo "M4-T6 review: $fails failed ($([ "$deep" = 1 ] && echo '--deep: kotlinc, the waiting ownership fixtures, seven plants' || echo 'the gate part'))"
if [ "$fails" = 0 ]; then echo "M4-T6 review fixtures: all ok"; else echo "M4-T6 review fixtures: FAILED" >&2; exit 1; fi
