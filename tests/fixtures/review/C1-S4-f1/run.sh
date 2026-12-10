#!/usr/bin/env bash
# Reviewer fixtures for C1-S4-f1 (check (5) opened at a JDK call whose named owner is a class of the JDK's image), step 4.
# Usage, from anywhere:
#   tests/fixtures/review/C1-S4-f1/run.sh [--deep] [<repo root>]     (default: the current directory)
# Exit 0 when all pass. The gate runs this script (scripts/gate.sh, review_runs). Needs java, javac, python3 and bin/achates
# (fixtures build, evidence); the tools of step4/tools are compiled against the CLI's install (frontend/cli/build/install/achates/lib).
# step0/ holds the probes of the step 0's three rounds: records, run by hand, not by this script.
#
# The property (docs/fixture-format.md 6.2 and docs/notes/c1-s4-f1-design.md sections 2 to 5, as the branch has them): the weave
# opens check (5) at an invokestatic, invokevirtual or invokeinterface exactly when its named owner N is an image owner: L (N's element
# type if N is an array, else N) is a primitive, or a class whose package is a package of a boot-layer module M defined to the boot or
# the platform loader, neither M open nor that package opened to every module, and M's content holds L's class file. It decides that
# from the boot layer and the image, asking no loader, so nothing a run does moves it (P1), and the class a token name resolves to is
# the image's own (P1'). The wrapper keeps the call as it was (operands, result, opcode, isInterface) and closes its token at return or,
# by unwind, at the handler that a throw reaches; the token is a fixture call's (ownership's 5.2 equal-path row still supplies it, O1).
#
#   1. step4/tools/Owners4.java: the product's answer (achates.evidence.Weave, read by weaving one call site and counting
#      Probe.open) against an independent reading of section 2, for every class file of the image, one array of each, 672 edges
#      (primitive arrays, 255 dimensions, the open packages, app-loader and non-boot modules, absent names in every eligible package,
#      the unnamed package, achates.evidence.Probe) and 18 malformed names (where the two differ, the JVM's format check refuses any
#      class file that names it); then P1 (two proxies, a class defined into sun.misc, a hidden class: no answer moves) and P1' (each
#      token name, through a loader whose parent is the platform loader, is the boot layer's own class of M).
#   2. step4/tools/Shapes4.java: 18 shapes through MonitorRun, each witness checking the values its code computes: an uninitialized
#      object under a JDK callback, MethodHandle.invokeExact and VarHandle, synchronized, a loop of caught throws, a JDK call in a
#      callback of a JDK call, a lambda body, a default method, an overlap made by the receiver alone (List.toArray), a null receiver,
#      interface statics, array clones, wide operands, FutureTask swallowing a callback's throw, a callback on another thread, the
#      static-write mode, and constructors: a JDK call before super(), one that throws out there, a pre-super handler before super()
#      in the code array, after it (main's weave and this branch's both leave that one unverifiable: kept as main's), after super(),
#      and kotlinc's layout (uninitializedThis spilled and on the stack across the call, assembled from javap of step4/tools/kt).
#   3. step4/tools/probes/Rows4.java (javac, ECJ) through `achates evidence` on a scratch root: the fixture's rejected copy under its
#      own witness passes, and under a witness that breaks one condition of O2 (no alias, no forest at entry, no cell change) fails;
#      an equal-path copy in the method or in a callee passes with no alias at the rejected site (O1): step4/tools/rows4.txt.
#   4. step4/tools/construct4.py: OwnArraycopyRowsMayOverlap's goldens (IR, evidence; javac, ECJ, kotlinc): each reject holds one call,
#      System.arraycopy(m[i], 0, m[j], 1, n) on two paths, and nothing else; its monitor evidence passes in one activation, checks [5].
#   --deep: (5) kotlinc's real output of step4/tools/kt/KPre.kt through MonitorRun (KtShapes4); (6) Sweep4 over <root>/build/fixtures
#      when present (every class woven with and without JDK tokens: per method, the tokens added are the oracle's sites, and every class
#      that verifies without them verifies with them); (7) ten plants of Weave.java (copies compiled ahead of the install, never the
#      tree): each must make step 1, 2 or 3 fail.
# About 20 CPU s in the gate part.
set -u
deep=0
if [ "${1:-}" = "--deep" ]; then deep=1; shift; fi
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
root="$(cd "${1:-.}" && pwd)"
jvm=(-XX:TieredStopAtLevel=1 -XX:+UseSerialGC -XX:-UsePerfData -XX:ActiveProcessorCount=1)
JAVA_OPTS="${jvm[*]}${JAVA_OPTS:+ $JAVA_OPTS}"; export JAVA_OPTS
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT
fails=0
fail() { echo "FAIL $1"; fails=$((fails + 1)); }
ok() { echo "ok   $1"; }

for t in java javac python3; do
  command -v "$t" > /dev/null || { echo "C1-S4-f1 review: FAIL $t is not on PATH" >&2; exit 1; }
done
achates="$root/bin/achates"
[ -x "$achates" ] || { echo "C1-S4-f1 review: FAIL $achates is missing" >&2; exit 1; }
"$achates" --version > /dev/null || { echo "C1-S4-f1 review: FAIL bin/achates does not run" >&2; exit 1; }
export ACHATES_NO_REBUILD=1   # --version above built it when stale; nothing below may start Gradle beside the gate
lib="$root/frontend/cli/build/install/achates/lib"
[ -f "$lib/evidence-0.1.0.jar" ] || { echo "C1-S4-f1 review: FAIL the CLI's install has no evidence jar under $lib" >&2; exit 1; }
stdlib="$(ls "$lib"/kotlin-stdlib-[0-9]*.jar 2>/dev/null | head -1)"
tools="$here/step4/tools"
javac -nowarn -d "$tmp/classes" -cp "$lib/*" "$tools"/Owners4.java "$tools"/Shapes4.java "$tools"/KtShapes4.java "$tools"/Sweep4.java > "$tmp/javac.txt" 2>&1 \
  || { cat "$tmp/javac.txt"; echo "C1-S4-f1 review: FAIL the tools do not compile" >&2; exit 1; }

# The three Java steps, with a class directory put ahead of the install (empty: the install's Weave; a plant's classes otherwise).
owners() { java "${jvm[@]}" -cp "$1:$tmp/classes:$lib/*" Owners4 diff 1 > "$2" 2>&1; }
shapes() { mkdir -p "$3"; java "${jvm[@]}" -cp "$1:$tmp/classes:$lib/*" Shapes4 "$3" > "$2" 2>&1; }
mkroot() {   # mkroot <dir>: versions.toml, lean/lean-toolchain, a STATUS.md of milestone M6, Rows4 with the marker
  local r="$1"
  mkdir -p "$r/tests/fixtures/review/probe" "$r/lean"
  cp "$root/versions.toml" "$r/"; cp "$root/lean/lean-toolchain" "$r/lean/"
  printf '# STATUS\n\n**Milestone:** M6\n\n## Waiting fixtures\n\n## Needs a human\n' > "$r/STATUS.md"
  { echo "// achates-fixture"; tail -n +2 "$tools/probes/Rows4.java"; } > "$r/tests/fixtures/review/probe/Rows4.java"
}
# rows <class dir or ""> <log>: `achates evidence` on the scratch root; prints "<n> <bad>", the missing lines to <log>.missing
rows() {
  local cp="$1" log="$2" n=0 bad=0 line part text c
  if [ -z "$cp" ]; then
    "$achates" evidence --root "$R" --built "$R/build/fixtures" --cache "$R/.achates-cache" --show 0 --all --verbose > "$log" 2>&1
  else
    java "${jvm[@]}" -cp "$cp:$lib/*" achates.cli.Main evidence --root "$R" --built "$R/build/fixtures" --cache "$cp.cache" --show 0 --all --verbose > "$log" 2>&1
  fi
  : > "$log.missing"
  while IFS= read -r line; do
    case "$line" in ''|'#'*) continue ;; esac
    part="${line%%  *}"; text="${line#*  }"
    for c in javac ecj; do
      n=$((n + 1))
      grep -qF -- "review/probe/Rows4.java [$c] probe.Rows4#$part: $text" "$log" || { bad=$((bad + 1)); echo "   missing [$c] $part: $text" >> "$log.missing"; }
    done
  done < "$tools/rows4.txt"
  echo "$n $bad"
}

echo "== 1. the owner test against section 2, name by name; P1; P1'"
if owners "$tmp/none" "$tmp/owners.txt"; then ok "$(grep -E '^image class files' "$tmp/owners.txt")"; ok "$(grep -E '^P1:' "$tmp/owners.txt")"; ok "$(grep -E "^P1'" "$tmp/owners.txt")"
else grep -E 'DISAGREE|MOVED|RUN-DEFINED|NOT THE|FAIL|Exception' "$tmp/owners.txt" | head -10; fail "Owners4"; fi

echo "== 2. the wrapper on 18 shapes through MonitorRun"
if shapes "$tmp/none" "$tmp/shapes.txt" "$tmp/shapes"; then ok "$(grep -c '^ok ' "$tmp/shapes.txt") shapes as step4/tools/Shapes4.java wants them"
else grep -E '^FAIL|Exception' "$tmp/shapes.txt" | cut -c1-300 | head -10; fail "Shapes4"; fi

echo "== 3. Rows4 through achates evidence (javac, ECJ): step4/tools/rows4.txt"
R="$tmp/root"
mkroot "$R"
if "$achates" fixtures build --root "$R" --out "$R/build/fixtures" --cache "$R/.achates-cache" > "$tmp/build.txt" 2>&1 && grep -q ' 0 error(s)' "$tmp/build.txt"; then
  read -r n bad < <(rows "" "$tmp/rows.txt")
  if [ "$bad" = 0 ]; then ok "Rows4: $n of $n lines"; else cat "$tmp/rows.txt.missing"; fail "Rows4: $bad of $n lines missing"; fi
else tail -5 "$tmp/build.txt"; fail "fixtures build of Rows4"; fi

echo "== 4. OwnArraycopyRowsMayOverlap's construct, from its goldens"
if python3 "$tools/construct4.py" "$root" > "$tmp/construct.txt" 2>&1; then ok "$(grep -c '^ok ' "$tmp/construct.txt") rejects: one call, two paths, monitor pass with checks [5]"
else grep -v '^ok ' "$tmp/construct.txt"; fail "construct4"; fi

if [ "$deep" = 1 ]; then
  echo "== deep 5. kotlinc's pre-super handler (step4/tools/kt/KPre.kt) through MonitorRun"
  if java -cp "$lib/*" org.jetbrains.kotlin.cli.jvm.K2JVMCompiler -no-stdlib -no-reflect -cp "$stdlib" -d "$tmp/kt" "$tools/kt/KPre.kt" > "$tmp/kotlinc.txt" 2>&1 \
     && java "${jvm[@]}" -cp "$tmp/classes:$lib/*" KtShapes4 "$tmp/kt" "$stdlib" > "$tmp/kt.txt" 2>&1; then ok "$(tail -1 "$tmp/kt.txt")"
  else cat "$tmp/kotlinc.txt" "$tmp/kt.txt" 2>/dev/null | tail -5; fail "KtShapes4"; fi

  plantdir() {   # plantdir <name> <old> <new>: frontend/evidence's Weave.java with one replacement, compiled to $tmp/plant-<name>/classes
    local name="$1" old="$2" new="$3" d="$tmp/plant-$1"
    mkdir -p "$d/src/achates/evidence"
    cp "$root/frontend/evidence/src/main/java/achates/evidence/Weave.java" "$d/src/achates/evidence/"
    python3 - "$d/src/achates/evidence/Weave.java" "$old" "$new" <<'EOF' || return 1
import sys
p, old, new = sys.argv[1:4]
s = open(p).read()
if s.count(old) != 1: sys.exit(1)
open(p, "w").write(s.replace(old, new))
EOF
    javac -nowarn -d "$d/classes" -cp "$lib/*" "$d/src/achates/evidence/Weave.java" > "$d/javac.txt" 2>&1
  }
  echo "== deep 6. Sweep4 over the built fixtures: the tokens added are the oracle's sites; nothing that verified stops verifying"
  if [ -d "$root/build/fixtures" ]; then
    if plantdir closed '|| !imageOwners.computeIfAbsent(owner, key -> imageOwner(key, content))) {' '|| true) {'; then
      if java "${jvm[@]}" -cp "$tmp/classes:$lib/*" Sweep4 "$root/build/fixtures" "$tmp/plant-closed/classes" "$stdlib" > "$tmp/sweep.txt" 2>&1; then
        ok "$(grep -E '^output directories' "$tmp/sweep.txt")"
      else grep -E 'DIFFER|FAIL|Exception' "$tmp/sweep.txt" | head -40; fail "Sweep4"; fi
    else fail "plant closed for Sweep4 does not apply or compile"; fi
  else ok "Sweep4 skipped: no $root/build/fixtures"; fi

  echo "== deep 7. ten plants of Weave.java, each compiled ahead of the install: step 1, 2 or 3 must fail"
  plant() {   # plant <name> <old> <new>
    local name="$1" d="$tmp/plant-$1" caught=""
    plantdir "$@" || { fail "plant $name: the text is not in Weave.java once, or the copy does not compile"; return; }
    owners "$d/classes" "$d/owners.txt" || caught="$caught owners"
    shapes "$d/classes" "$d/shapes.txt" "$d/shapes" || caught="$caught shapes"
    read -r n bad < <(rows "$d/classes" "$d/rows.txt"); [ "$bad" = 0 ] || caught="$caught rows($bad)"
    if [ -n "$caught" ]; then ok "plant $name: caught by$caught"; else fail "plant $name: nothing fails"; fi
  }
  plant jdk-closed '|| !imageOwners.computeIfAbsent(owner, key -> imageOwner(key, content))) {' '|| true) {'
  plant open-packages 'if (descriptor.opens().stream().noneMatch(o -> !o.isQualified() && o.source().equals(pkg))) {' 'if (true) {'
  plant any-loader 'if (loader != null && loader != ClassLoader.getPlatformClassLoader()) continue;' ''
  plant no-content 'return content.contains(module, leaf + ".class");' 'return content.contains(module, leaf + ".class") || true;'
  plant array-any 'if (element.getSort() != Type.OBJECT) return true;' 'if (true) return true;'
  plant unnamed 'if (slash < 0) return false;' 'if (slash < 0) return true;'
  plant no-receiver 'if (receiver) { dup(); push(0); loadLocal(self); arrayStore(Type.getType(Object.class)); }' 'if (receiver) { dup(); push(0); mv.visitInsn(ACONST_NULL); arrayStore(Type.getType(Object.class)); }'
  plant no-close 'loadLocal(call); mv.visitInsn(ACONST_NULL);
            mv.visitMethodInsn(INVOKESTATIC, PROBE, "close", "(Ljava/lang/Object;Ljava/lang/Object;)V", false);' 'loadLocal(call); mv.visitInsn(ACONST_NULL);
            mv.visitInsn(POP2);'
  plant special 'if ((opcode != INVOKESTATIC && opcode != INVOKEVIRTUAL && opcode != INVOKEINTERFACE)' 'if ((opcode != INVOKESTATIC && opcode != INVOKEVIRTUAL && opcode != INVOKEINTERFACE && opcode != INVOKESPECIAL)'
  plant static-only 'if ((opcode != INVOKESTATIC && opcode != INVOKEVIRTUAL && opcode != INVOKEINTERFACE)' 'if ((opcode != INVOKESTATIC)'
fi

echo "C1-S4-f1 review: $fails failed ($([ "$deep" = 1 ] && echo '--deep: kotlinc, the sweep, ten plants' || echo 'the gate part'))"
[ "$fails" = 0 ]
