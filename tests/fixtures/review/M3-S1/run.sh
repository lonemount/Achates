#!/usr/bin/env bash
# Reviewer fixtures for M3-S1 (the milestone switch, with the 12 goldens of review/M2-T6a/EmitShapes under javac and ecj:
# tests/fixtures/expected/{ir,lean}/{javac,ecj}/review/M2-T6a/EmitShapes*).
# Usage, from anywhere:
#   tests/fixtures/review/M3-S1/run.sh [--deep] [<repo root>]     (default: the current directory)
# Exit 0 when all pass. `achates evidence` does not exist yet (M3-T6); the gate runs this script (scripts/gate.sh,
# review_fixtures). Needs java, javac and lake (the pinned JDK 21 and Lean), bin/achates (fixtures build, only when the class
# files of the gate's build are missing), the CLI's install (frontend/cli/build/install/achates/lib) and a built lean/
# (`lake build AchatesExec AchatesProof`, run here when stale). The gate part and --deep are the same checks; --deep keeps the
# JVM's default flags (the gate part runs C1-only JVMs with the serial collector, the flags the gate gives the CLI).
#
# The judge is the M2-T6a review's (../M2-T6a/tools: M2Goldens over Relift2, Linked.second, Spec2 and Reemit2), never the
# product's lifter, structurer or emitter. The checks:
#   1. The switch left no golden missing: every fixture under tests/fixtures/review of milestone M1 or M2 has, for each compiler
#      its header lists, an IR document and the five Lean modules; and every golden under tests/fixtures/expected/*/review/
#      belongs to a review fixture that exists and lists that compiler (no stray golden). A stop fixture (M6-G3: the `stop` field of
#      `achates fixtures list --json tests/fixtures/review`, docs/fixture-format.md 14) has no golden and is asked none, and a golden at
#      its path fails (stale, SF6); a plant on a scratch tree (the walk's seam: goldens_walk's arguments) shows both, and that the walk
#      without the field fails the stop fixture.
#   2. The 12 goldens of EmitShapes.java: each IR document is the second reading of its class file byte for byte, canonical and
#      valid under Spec2, with the records of 7.1's run set and the header's verdicts, and section 4 on the golden agrees with the
#      JVM on the class files (300 inputs a method, the header's bounds); each Lean module is the second emitter's text byte for
#      byte (M2Goldens both, -Djvm=all).
#   3. The relation between the two compilers' goldens is ECJ's own bytecode, not a copy of javac's text: Types, Consts, Bridge
#      and Main are identical; the IR differs only in recUnit, where ECJ drops the two dead stores of `s` (the local and both
#      arms of the `if`, docs/notes/compilers.md: a dead store is dropped); Funs.lean differs by the compiler in each function's
#      comment line and by the two `let s :=` lines of recUnit and nowhere else. The exact lines are pinned in expected/.
#   4. The judge has power on these goldens: nine planted errors, one per copy of a golden, aimed at the shapes this fixture
#      exists for (the parameter `review_`, the `long` dummy `0#64`, the `Unit` parameter of a join function, a dropped call's
#      `let _ ←`, the `toBool` constants of a `boolean` method's exits, the `compiler` field, a returned constant that the JVM
#      also catches, ECJ's document and modules replaced by a copy of javac's, and ECJ's Funs.lean alone replaced by javac's)
#      are each reported.
#   5. The committed Lean goldens build: each compiler's five modules, as committed, are a Lake package against lean/ that builds
#      with no warning; the fixpoint check of M2-T3a counts exactly the package's `partial_fixpoint` functions; the executable's
#      registry lists the eleven judged methods.
set -u
deep=0
if [ "${1:-}" = "--deep" ]; then deep=1; shift; fi
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
root="$(cd "${1:-.}" && pwd)"
bash "$root/scripts/lake.sh" --root "$root" --check || exit 1
jvm=(); jc=()
if [ "$deep" = 0 ]; then
  jvm=(-XX:TieredStopAtLevel=1 -XX:+UseSerialGC -XX:-UsePerfData)
  for o in "${jvm[@]}"; do jc+=("-J$o"); done
  JAVA_OPTS="${jvm[*]}${JAVA_OPTS:+ $JAVA_OPTS}"; export JAVA_OPTS
fi
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT
fails=0
fail() { echo "FAIL $1"; fails=$((fails + 1)); }

for t in java javac lake python3; do
  command -v "$t" > /dev/null || { echo "M3-S1 review: FAIL $t is not on PATH" >&2; exit 1; }
done
for s in M2-T6a M2-T1a M2-T1d M2-T1e M1-S1; do
  [ -d "$here/../$s/tools" ] || { echo "M3-S1 review: FAIL no $here/../$s/tools" >&2; exit 1; }
done
reserved="$root/frontend/emit/src/main/resources/achates/emit/lean-reserved.txt"
[ -f "$reserved" ] || { echo "M3-S1 review: FAIL the emitter's token list is missing ($reserved)" >&2; exit 1; }
lib="$root/frontend/cli/build/install/achates/lib"
[ -d "$lib" ] || { echo "M3-S1 review: FAIL the CLI's install has no lib directory ($lib)" >&2; exit 1; }
cp=""
for j in "$lib"/*.jar; do cp="$cp${cp:+:}$j"; done
stdlib="$(ls "$lib"/kotlin-stdlib-*.jar | head -1)"
[ -n "$stdlib" ] || { echo "M3-S1 review: FAIL no kotlin-stdlib jar in $lib" >&2; exit 1; }
export ACHATES_NO_REBUILD=1

fixture="$root/tests/fixtures/review/M2-T6a/EmitShapes.java"
stem="review/M2-T6a/EmitShapes"
expected="$root/tests/fixtures/expected"
[ -f "$fixture" ] || { echo "M3-S1 review: FAIL $fixture is missing" >&2; exit 1; }

echo "== 1. the switch left no golden missing, and no golden is stray"
# goldens_walk <fixtures dir> <expected dir> <stop list>: the first walk of check 1 over <fixtures dir>/review, its failures one per line in
# $tmp/walk.txt; sets checked, missing, stops and stale. <stop list>: the paths under <fixtures dir> of the stop fixtures (M6-G3).
goldens_walk() {
  local fx="$1" ex="$2" stopl="$3" f ms rel s c m g
  missing=0; checked=0; stops=0; stale=0; : > "$tmp/walk.txt"
  for f in $(grep -rlE '^// achates-fixture' "$fx/review" --include='*.java' --include='*.kt' --include='*.asm' | sort); do
    ms="$(sed -n 's/^\/\/ milestone: *//p' "$f" | head -1)"
    case "$ms" in M1|M2) ;; *) continue ;; esac
    rel="${f#"$fx/"}"; s="${rel%.*}"
    if grep -qxF -- "$rel" "$stopl"; then   # a stop fixture has no golden (SF6): none asked, one there is stale
      stops=$((stops + 1))
      for c in $(sed -n 's/^\/\/ compilers: *//p' "$f" | head -1 | tr ',' ' '); do
        for g in "$ex/ir/$c/$s.ir.json" "$ex/lean/$c/$s"; do
          [ -e "$g" ] && { echo "a golden for the stop fixture $rel under $c: ${g#"$ex/"} (stale: a stop fixture has none)" >> "$tmp/walk.txt"; stale=$((stale + 1)); }
        done
      done
      continue
    fi
    for c in $(sed -n 's/^\/\/ compilers: *//p' "$f" | head -1 | tr ',' ' '); do
      checked=$((checked + 1))
      [ -f "$ex/ir/$c/$s.ir.json" ] || { echo "no IR golden for $rel under $c (milestone $ms)" >> "$tmp/walk.txt"; missing=$((missing + 1)); }
      for m in Types Consts Funs Ir Tv Main Bridge; do
        [ -f "$ex/lean/$c/$s/$m.lean" ] || { echo "no $m.lean golden for $rel under $c (milestone $ms)" >> "$tmp/walk.txt"; missing=$((missing + 1)); }
      done
    done
  done
}
stoplist() {   # stoplist <list json> <out>: the keys of the listed fixtures with a `stop` part
  python3 -c 'import json, sys; [print(f["key"]) for f in json.load(open(sys.argv[1], encoding="utf-8"))["fixtures"] if any("stop" in p for p in f["parts"])]' "$1" > "$2"
}
# The stop fixtures, by the `stop` field of the harness's own list of the walked root alone (no build read: --built names no directory)
if "$root/bin/achates" fixtures list --root "$root" --json --built "$tmp/no-build" "$root/tests/fixtures/review" > "$tmp/review-list.json" 2> "$tmp/review-list.err" \
   && stoplist "$tmp/review-list.json" "$tmp/stops.txt"; then
  goldens_walk "$root/tests/fixtures" "$expected" "$tmp/stops.txt"
  while IFS= read -r l; do fail "$l"; done < "$tmp/walk.txt"
  [ "$checked" -ge 73 ] || fail "only $checked (fixture, compiler) pairs of milestone M1 or M2 under tests/fixtures/review (wanted at least 73)"
  [ "$missing" = 0 ] && [ "$stale" = 0 ] && echo "ok   every review fixture of milestone M1 or M2 has its IR document and five Lean modules under each compiler it lists ($checked pairs; $stops stop fixture(s), with no golden, as docs/fixture-format.md 14 has it)"
else tail -2 "$tmp/review-list.err"; fail "achates fixtures list --json tests/fixtures/review (the stop fixtures of check 1)"; fi
# Check 1's plant (M6-G3): a scratch tree with one stop fixture headed M2 (a raw class with a field twice) and its list; the walk with
# the stop list passes it, the walk without it (the reading before M6-G3) fails it, and a golden IR at its path is stale.
P="$tmp/stopplant"
mkdir -p "$P/tests/fixtures/review/probe" "$P/expected/ir/assembler/review/probe"
printf '# STATUS\n\n**Milestone:** M2\n\n## Waiting fixtures\n\n## Needs a human\n' > "$P/STATUS.md"
{
  printf '// achates-fixture\n// source: promoted:review-M3-S1\n// feature: StopTwice\n// compilers: assembler\n// milestone: M2\n'
  printf '// stop: probe.Bad CF2\n// entry: probe.StopTwice#f()I\n\n; Written by run.sh (check 1): probe.Bad, which nothing names, declares x:I twice.\n'
  printf '.class probe/StopTwice 52\n.method public static f ()I\n  iconst_1\n  ireturn\n.end\n\n'
  printf '.rawclass probe/Bad\n  version 0 52\n  pool\n    n utf8 "probe/Bad"\n    self class n\n    o utf8 "java/lang/Object"\n    sup class o\n'
  printf '    x utf8 "x"\n    i utf8 "I"\n  access 0x0021\n  this self\n  super sup\n  field 0x0009 x i\n  field 0x0009 x i\n  attributes {\n  }\n.endclass\n'
} > "$P/tests/fixtures/review/probe/StopTwice.asm"
: > "$tmp/no-stops.txt"
if "$root/bin/achates" fixtures list --root "$P" --json --built "$tmp/no-build" > "$P/list.json" 2> "$tmp/plant-list.err" \
   && stoplist "$P/list.json" "$P/stops.txt" && [ "$(cat "$P/stops.txt")" = review/probe/StopTwice.asm ]; then
  goldens_walk "$P/tests/fixtures" "$P/expected" "$P/stops.txt"; r1="$stops $stale $missing $(wc -l < "$tmp/walk.txt")"
  goldens_walk "$P/tests/fixtures" "$P/expected" "$tmp/no-stops.txt"; r2="$stops $missing $(wc -l < "$tmp/walk.txt")"
  cp "$expected/ir/javac/$stem.ir.json" "$P/expected/ir/assembler/review/probe/StopTwice.ir.json"
  goldens_walk "$P/tests/fixtures" "$P/expected" "$P/stops.txt"; r3="$stops $stale $(grep -c 'stale' "$tmp/walk.txt")"
  if [ "$r1" = "1 0 0 0" ] && [ "$r2" = "0 8 8" ] && [ "$r3" = "1 1 1" ]; then echo "ok   check 1's plant: a stop fixture of M2 with no golden passes by the list's stop field (without it, 8 missing goldens: the IR and seven modules, M12-T4), a golden at its path is stale"
  else fail "check 1's plant: wanted '1 0 0 0', '0 8 8', '1 1 1' (stop list; without it; a golden at its path), got '$r1', '$r2', '$r3'"; fi
else tail -2 "$tmp/plant-list.err"; fail "check 1's plant: achates fixtures list of the scratch tree, or its stop field"; fi
stray=0; goldens=0
for g in $(find "$expected/ir" -path '*/review/*' -name '*.ir.json' | sort); do
  goldens=$((goldens + 1))
  c="${g#"$expected/ir/"}"; c="${c%%/*}"; s="${g#"$expected/ir/$c/"}"; s="${s%.ir.json}"
  src=""
  for ext in java kt asm; do [ -f "$root/tests/fixtures/$s.$ext" ] && src="$root/tests/fixtures/$s.$ext"; done
  if [ -z "$src" ] || ! grep -Eq "^// compilers:.*(^|[ ,])$c($|[ ,])" "$src"; then fail "golden $c/$s has no review fixture that lists $c"; stray=$((stray + 1)); fi
  for m in Types Consts Funs Ir Tv Main Bridge; do
    [ -f "$expected/lean/$c/$s/$m.lean" ] || { fail "golden $c/$s has no $m.lean"; stray=$((stray + 1)); }
  done
done
for g in $(find "$expected/lean" -mindepth 2 -path '*/review/*' -name '*.lean' | sort); do
  d="$(dirname "$g")"; c="${d#"$expected/lean/"}"; c="${c%%/*}"; s="${d#"$expected/lean/$c/"}"
  [ -f "$expected/ir/$c/$s.ir.json" ] || { fail "Lean golden $c/$s/$(basename "$g") has no IR document"; stray=$((stray + 1)); }
done
[ "$goldens" -ge 75 ] || fail "only $goldens IR goldens under tests/fixtures/expected/ir/*/review (wanted at least 75)"
[ "$stray" = 0 ] && echo "ok   every golden under tests/fixtures/expected/*/review belongs to a review fixture that lists its compiler, with its seven modules and its document ($goldens documents)"
for c in javac ecj; do
  [ -f "$expected/ir/$c/$stem.ir.json" ] || fail "the golden $c/$stem.ir.json of the switch is missing"
  for m in Types Consts Funs Ir Tv Main Bridge; do [ -f "$expected/lean/$c/$stem/$m.lean" ] || fail "the golden $c/$stem/$m.lean of the switch is missing"; done
done

# The class files the judge reads (build/fixtures/<compiler>/<stem>): the gate's build has them, a run alone may not.
if ! { [ -d "$root/build/fixtures/javac/$stem" ] && [ -d "$root/build/fixtures/ecj/$stem" ]; }; then
  [ -x "$root/bin/achates" ] || { echo "M3-S1 review: FAIL no class files under build/fixtures and no bin/achates to build them" >&2; exit 1; }
  "$root/bin/achates" fixtures build --out "$root/build/fixtures" "$fixture" > "$tmp/build.txt" 2>&1 || { cat "$tmp/build.txt"; fail "achates fixtures build of $stem"; }
fi

javac "${jc[@]}" -proc:none -cp "$cp" -d "$tmp/tools" "$here"/../M2-T1a/tools/*.java "$here"/../M2-T1d/tools/*.java "$here"/../M2-T1e/tools/Linked.java \
  "$here"/../M1-S1/tools/Reemit.java "$here"/../M2-T6a/tools/*.java > "$tmp/javac.txt" 2>&1 \
  || { echo "M3-S1 review: FAIL the M2-T6a tools do not compile:" >&2; cat "$tmp/javac.txt" >&2; exit 1; }
judge() {   # judge <tmp dir> [-D...] [--compilers c] : M2Goldens in both modes on EmitShapes.java
  local dir="$1"; shift
  local props=()
  while [ $# -gt 0 ] && [[ "$1" == -D* ]]; do props+=("$1"); shift; done
  java "${jvm[@]}" -Xss256m -Dkotlin.stdlib="$stdlib" "${props[@]}" -cp "$cp:$tmp/tools" M2Goldens both "$root" "$dir" "$reserved" "$@" "$fixture"
}

echo "== 2. the 12 goldens against the second reading, the second emitter and the JVM"
judge "$tmp/real" -Djvm=all -Dinputs=300 > "$tmp/real.txt" 2>&1 &
pid2=$!

echo "== 4. planted errors in copies of the goldens"
# plant <name> <compiler> <ir|lean/Module> <sed script> [jvm] : a copy of both compilers' goldens with one change in one file, judged
# under that compiler alone; the judge must fail with the message the plant should draw (checked after `wait`).
plant() {
  local name="$1" c="$2" kind="$3" script="$4" src dst jvmp=()
  local copy="$tmp/plant-$name"
  [ "${5:-}" = jvm ] && jvmp=(-Djvm=all -Dinputs=300)
  mkdir -p "$copy/ir/$c/$(dirname "$stem")" "$copy/lean/$c/$stem"
  cp "$expected/ir/$c/$stem.ir.json" "$copy/ir/$c/$stem.ir.json"
  cp "$expected/lean/$c/$stem"/*.lean "$copy/lean/$c/$stem/"
  if [ "$kind" = ir ]; then src="$expected/ir/$c/$stem.ir.json"; dst="$copy/ir/$c/$stem.ir.json"
  else src="$expected/lean/$c/$stem/${kind#lean/}.lean"; dst="$copy/lean/$c/$stem/${kind#lean/}.lean"; fi
  [ "${5:-}" = javacfuns ] && src="$expected/lean/javac/$stem/Funs.lean"
  sed "$script" "$src" > "$dst"
  cmp -s "$expected/${dst#"$copy/"}" "$dst" && fail "could not plant $name in $c/$(basename "$dst"): the result equals the golden"
  judge "$copy/work" "${jvmp[@]}" -Dexpected.ir="$copy/ir" -Dexpected.lean="$copy/lean" --compilers "$c" > "$tmp/plant-$name.txt" 2>&1 &
  plantPids="$plantPids $!"
}
plantPids=""
plant review-param javac lean/Funs '0,/(review_ : _root_\.JInt)/s/(review_ : _root_\.JInt)/(review : _root_.JInt)/'
plant long-dummy   javac lean/Funs '0,/\.ok (0#64, 1)/s/\.ok (0#64, 1)/.ok (7#64, 1)/'
plant unit-param   javac lean/Funs '0,/join1 (_ : _root_\.Unit)/s/join1 (_ : _root_\.Unit)/join1 (u : _root_.Unit)/'
plant dropped-call javac lean/Funs '0,/let _ ← _root_\.review\.EmitShapes\.seven ()/s/let _ ← _root_\.review\.EmitShapes\.seven ()/let t0 ← _root_.review.EmitShapes.seven ()/'
plant bool-exit    ecj   lean/Funs '0,/\.ok (_root_\.Java\.toBool 0#32)/s/\.ok (_root_\.Java\.toBool 0#32)/.ok (_root_.Java.toBool 1#32)/'
plant compiler     javac ir        '0,/"compiler": "javac"/s/"compiler": "javac"/"compiler": "ecj"/'
plant ret-const    javac ir        '0,/{"k":"const","type":"J","value":"7"}/s/{"k":"const","type":"J","value":"7"}/{"k":"const","type":"J","value":"8"}/' jvm
# ECJ's goldens replaced by a copy of javac's with the compiler renamed (docs/reviews/M2-S1.md: a golden is its compiler's own text)
copy="$tmp/plant-javac-copy"; mkdir -p "$copy/ir/ecj/$(dirname "$stem")" "$copy/lean/ecj/$stem"
sed 's/"compiler": "javac"/"compiler": "ecj"/' "$expected/ir/javac/$stem.ir.json" > "$copy/ir/ecj/$stem.ir.json"
for m in Types Consts Main Bridge; do cp "$expected/lean/javac/$stem/$m.lean" "$copy/lean/ecj/$stem/"; done
sed 's/ (javac)$/ (ecj)/' "$expected/lean/javac/$stem/Funs.lean" > "$copy/lean/ecj/$stem/Funs.lean"
cmp -s "$copy/ir/ecj/$stem.ir.json" "$expected/ir/ecj/$stem.ir.json" && fail "javac's IR with the compiler renamed equals ECJ's golden: the plant is void"
cmp -s "$copy/lean/ecj/$stem/Funs.lean" "$expected/lean/ecj/$stem/Funs.lean" && fail "javac's Funs.lean with the compiler renamed equals ECJ's golden: the plant is void"
judge "$copy/work" -Dexpected.ir="$copy/ir" -Dexpected.lean="$copy/lean" --compilers ecj > "$tmp/plant-javac-copy.txt" 2>&1 &
plantPids="$plantPids $!"
# ECJ's own document with javac's Funs.lean renamed in its place (the Lean is judged from the document, so the copy above is
# caught by its document alone; this one is caught by the text)
plant funs-copy ecj lean/Funs 's/ (javac)$/ (ecj)/' javacfuns

echo "== 5. the committed Lean goldens as Lake packages against lean/"
( cd "$root/lean" && lake build AchatesExec AchatesProof ) > "$tmp/lake-lean.txt" 2>&1 || { cat "$tmp/lake-lean.txt"; fail "lake build of lean/ (AchatesExec AchatesProof)"; }
lakepkg() {   # lakepkg <compiler>: the committed modules as a package (M12-T4: naming.md's roots; the target main builds six, no executable imports Tv); build, fixpoint check, registry
  local c="$1"
  local d="$tmp/lake-$c" log rc n chk ids   # its own line: `local c="$1" d="$tmp/lake-$c"` expands $c before local assigns it (M3-S1fix)
  mkdir -p "$d"
  cp "$expected/lean/$c/$stem"/*.lean "$d/"
  cp "$root/lean/lean-toolchain" "$d/"
  printf 'name = "gen"\ndefaultTargets = ["main"]\nleanOptions = { autoImplicit = false }\n\n[[require]]\nname = "Achates"\npath = "%s"\n\n[[lean_lib]]\nname = "Gen"\nroots = ["Types", "Consts", "Funs", "Ir", "Tv", "Bridge"]\n\n[[lean_exe]]\nname = "main"\nroot = "Main"\n' "$root/lean" > "$d/lakefile.toml"
  log="$(cd "$d" && lake build 2>&1)"; rc=$?
  if [ "$rc" != 0 ] || grep -qvE '^(info: .*|✔ \[[0-9]+/[0-9]+\] (Built|Replayed|Compiled|Linked) .*|Build completed successfully.*)$' <<<"$log"; then
    echo "$log" | tail -30; echo "FAIL the $c goldens of $stem do not build as a package (lake exit $rc, or a line that is not Lake's progress)"; return
  fi
  n="$(cat "$d"/*.lean | grep -c '^partial_fixpoint$')"
  printf 'import Main\nimport AchatesProof.FixpointCheck\n#assert_all_jresult_fixpoints_in Types Consts Funs Ir Bridge Main\n' > "$d/Check.lean"
  chk="$(cd "$d" && lake env lean Check.lean 2>&1)"; rc=$?
  if [ "$rc" != 0 ] || ! grep -q "partial_fixpoint functions: $n\$" <<<"$chk"; then echo "$chk" | tail -10; echo "FAIL the fixpoint check on the $c goldens does not pass with $n partial_fixpoint functions"; return; fi
  ids="$(cd "$d" && ./.lake/build/bin/main --list 2>&1)" || { echo "FAIL the executable of the $c goldens does not answer --list: $ids"; return; }
  [ "$(echo "$ids" | sort | tr '\n' ' ')" = "$(sed -n 's/^\/\/ method: *//p' "$fixture" | sed 's/^/review.EmitShapes#/' | sort | tr '\n' ' ')" ] \
    || { echo "FAIL the registry of the $c goldens lists [$(echo "$ids" | tr '\n' ' ')], the header's judged methods differ"; return; }
  echo "ok   the $c goldens of $stem build as a Lake package with no warning, the fixpoint check counts their $n partial_fixpoint functions, the registry lists the header's $(echo "$ids" | wc -l) methods"
}
# One after the other (M3-S1fix): the first build also compiles the objects of the Achates modules the executable links
# into lean/.lake/build/ir when `lake build AchatesExec AchatesProof` left none; two Lake processes writing them at once race.
# (Until M3-S1fix the two builds shared one directory, $tmp/lake-ecj, by the `local` expansion above: a missing Bridge.olean,
# a bus error in clang, and javac's package never built on its own.)
( lakepkg javac > "$tmp/lake-javac.txt" 2>&1; lakepkg ecj > "$tmp/lake-ecj.txt" 2>&1 ) &
pid5=$!

echo "== 3. ECJ's goldens against javac's"
for m in Types Consts Bridge Main; do
  cmp -s "$expected/lean/ecj/$stem/$m.lean" "$expected/lean/javac/$stem/$m.lean" || fail "$m.lean differs between ecj and javac (only Funs.lean may)"
done
norm() { grep -E '^[<>]' | sed 's/^\([<>]\) */\1 /'; }
diff <(sed 's/"compiler": "ecj"/"compiler": "javac"/' "$expected/ir/ecj/$stem.ir.json") "$expected/ir/javac/$stem.ir.json" | norm > "$tmp/ir.diff"
diff <(sed 's/ (ecj)$/ (javac)/' "$expected/lean/ecj/$stem/Funs.lean") "$expected/lean/javac/$stem/Funs.lean" | norm > "$tmp/funs.diff"
if cmp -s "$tmp/ir.diff" "$here/expected/ecj-vs-javac.ir.diff"; then echo "ok   the IR goldens differ only in recUnit: ECJ drops the dead local s and the two stores of the if's arms (expected/ecj-vs-javac.ir.diff)"
else diff "$here/expected/ecj-vs-javac.ir.diff" "$tmp/ir.diff"; fail "the IR goldens of ecj and javac differ otherwise than expected/ecj-vs-javac.ir.diff says"; fi
if cmp -s "$tmp/funs.diff" "$here/expected/ecj-vs-javac.funs.diff"; then echo "ok   Funs.lean differs only by the compiler in the comment lines and the two let s := lines of recUnit (expected/ecj-vs-javac.funs.diff)"
else diff "$here/expected/ecj-vs-javac.funs.diff" "$tmp/funs.diff"; fail "Funs.lean of ecj and javac differ otherwise than expected/ecj-vs-javac.funs.diff says"; fi
grep -q '^-- review.EmitShapes#recUnit(I)I (ecj)$' "$expected/lean/ecj/$stem/Funs.lean" && grep -q '"compiler": "ecj"' "$expected/ir/ecj/$stem.ir.json" \
  && echo "ok   the ecj goldens name their compiler" || fail "the ecj goldens do not name ecj"

wait "$pid2"; rc2=$?
summary="$(grep ' goldens judged ' "$tmp/real.txt" | tail -1)"
if [ "$rc2" = 0 ] && ! grep -q '^FAIL' "$tmp/real.txt" && [[ "$summary" =~ ^2\ goldens\ judged\ \(ecj\ 1,\ javac\ 1\),\ 0\ missing,\ ([0-9]+)\ JVM\ runs,\ 0\ failures$ ]] && [ "${BASH_REMATCH[1]}" -ge 2000 ] \
   && [ "$(grep -c 'the golden IR is the second reading.s document byte for byte' "$tmp/real.txt")" = 2 ] \
   && [ "$(grep -c 'section 4 on the golden agrees with the JVM' "$tmp/real.txt")" = 2 ] \
   && [ "$(grep -c 'five Lean modules' "$tmp/real.txt")" = 2 ]; then
  echo "ok   the 12 goldens: IR = the second reading, canonical, valid, the header's verdicts, section 4 = the JVM; Lean = the second emitter ($summary)"
else grep -v '^ok   ' "$tmp/real.txt" | head -40; fail "the judge of the goldens: '$summary' (exit $rc2; wanted 2 judged, 0 missing, at least 2000 JVM runs, 0 failures)"; fi

for p in $plantPids; do wait "$p" || true; done
expect() {   # expect <name> <compiler> <grep pattern of the message the plant must draw> <what>
  local log="$tmp/plant-$1.txt"
  if grep -q '^FAIL' "$log" && grep "^FAIL $stem.java ($2)" "$log" | grep -Eq "$3" && ! grep -q ' 0 failures$' "$log"; then echo "ok   planted $4 ($2): the judge reports it"
  else grep -v '^ok   ' "$log" | head -10; fail "planted $4 ($2): the judge does not report it as '$3'"; fi
}
expect review-param javac "Funs.lean differs from docs/naming.md's text" "the parameter review_ written review"
expect long-dummy   javac "Funs.lean differs from docs/naming.md's text" "the long dummy 0#64 written 7#64"
expect unit-param   javac "Funs.lean differs from docs/naming.md's text" "the Unit parameter of join1 named"
expect dropped-call javac "Funs.lean differs from docs/naming.md's text" "a dropped call bound to a name"
expect bool-exit    ecj   "Funs.lean differs from docs/naming.md's text" "the toBool constant of anyOdd's normal exit"
expect compiler     javac "the golden IR differs from the second reading" "the compiler field written ecj"
expect ret-const    javac "the golden IR differs from the second reading" "the constant dummyLong returns from the loop written 8 (the second reading)"
expect ret-const    javac "section 4 on the golden against the JVM" "the constant dummyLong returns from the loop written 8 (the JVM)"
expect javac-copy   ecj   "the golden IR differs from the second reading" "javac's document and modules in place of ECJ's"
expect funs-copy    ecj   "Funs.lean differs from docs/naming.md's text" "javac's Funs.lean in place of ECJ's, with ECJ's document"
# the untouched golden beside a plant stays ok: the same judge, the real goldens (check 2), already required above

wait "$pid5"
for c in javac ecj; do
  cat "$tmp/lake-$c.txt"
  grep -q '^ok   ' "$tmp/lake-$c.txt" && ! grep -q '^FAIL' "$tmp/lake-$c.txt" || fails=$((fails + 1))
done

echo "M3-S1 review: $fails failed"
if [ "$fails" = 0 ]; then echo "M3-S1 review fixtures: all ok"; else echo "M3-S1 review fixtures: FAILED" >&2; exit 1; fi
