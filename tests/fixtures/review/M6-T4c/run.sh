#!/usr/bin/env bash
# Reviewer set for M6-T4c (the closed-tree lifter; docs/reviews/M6-T4c.md, rounds 1 and 2). Usage, from anywhere:
#   tests/fixtures/review/M6-T4c/run.sh [--update] [--plant <classes>] [<repo root>]     (default: the current directory)
# Exit 0 when every check passes; --update rewrites expected/controls.txt (read its diff: the controls' verdicts are the texts').
# --plant runs every achates command with <classes> first on the install's class path (README.md: a reviewer's prototype of a
# repair; round 2's tools/f2-prototype.patch, applied to the branch's Translator.java at 633f2297d, turned this set green; both
# repairs are in the product since 8a705c137, so the set is green without it).
#
# The property (docs/ir-spec.md 4.1, 6.1 and 7.3; docs/ownership.md 3.1): a lifted closed-tree method means what its bytecode does.
# L30's join makes a node of two variants, and every flow into the node-typed place is an ordinary flow with the injection; a test
# reads the tag of the value the place holds; a narrowing is marked only where 6.1's must-analysis proves it on the values the JVM
# holds; and the run stops only where 7.3 says (CF and Nest), never for a program of this form.
# F1 (round 1): a local slot that holds variants on different paths is the node at the join (L30), but each astore writes the IR
# local of the stored value's own class, and a load at the join reads the node's IR local, which no store on that path wrote:
#   - with no store of the node's type the run stops ("a load of slot 1 as N, which no parameter or store gave that type"), or the
#     lifter's own validator stops it (V-USE-2) when only another path stores the node (SlotJoin.java, SlotJoinK.kt);
#   - with an earlier store of the node's type the load reads that earlier value: an ACCEPTED model returns 1 where the JVM returns 0,
#     a narrowing is marked proved where the JVM throws ClassCastException, and in a method refused by another row the unproved
#     cast's UNSUPPORTED_INSN:checkcast is missing (SlotStale.java, SlotStaleK.kt).
#   Repaired at 633f2297d (the injection at each astore); green since.
# F2 (round 2): the same join with the argument on the entry path: a parameter's slot (this included) that a store of another
# variant joins to the node. No astore writes the node's local on the entry path, so the lifter's own validator stops the run
# (V-USE-2), where L1 ("the parameter slots start with the arguments") and L30's injection give a lifted, accepted method
# (ParamJoin.asm, assembler: no compiler of the three stores another class into a parameter's slot).
#   Repaired at 8a705c137 (the injection at the entry, after L7's copies); green since (round 3, approved).
# Checked here (the fixtures wait with M6-T4c, so --with-waiting):
#   1. lint and `fixtures build` of the five fixtures (javac, ecj, kotlinc, assembler).
#   2. `achates evidence` on each of the five fixtures: the extraction of each unit (no run stops: 7.3's stops are CF and Nest only),
#      the headers' verdicts and reasons, and the differential (model against the JVM) of every ACCEPT part. When a unit's extraction
#      stops, each judged method of it is extracted alone (`achates extract --closure`), to name every shape that stops.
#   3. the controls (tools/probes/Controls4c.java, no fixture): the same methods with every store of the node's type, extract and
#      check, pinned in expected/controls.txt: the checker gives the fixtures' verdicts on documents that inject.
# One JVM at a time, -XX:ActiveProcessorCount=1. About 22 CPU s on the branch since F2's repair, every unit extracting (seven
# Lean packages for the differential). No wall-clock limit.
set -u
update=0; plant=""
while [ $# -gt 0 ]; do
  case "$1" in
    --update) update=1; shift ;;
    --plant) plant="$(cd "$2" && pwd)"; shift 2 ;;
    *) break ;;
  esac
done
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
root="$(cd "${1:-.}" && pwd)"
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT
fails=0; oks=0
fail() { echo "FAIL $1"; fails=$((fails + 1)); }
ok() { echo "ok   $1"; oks=$((oks + 1)); }

for t in java javac python3 diff; do command -v "$t" > /dev/null || { echo "M6-T4c review: FAIL $t is not on PATH" >&2; exit 1; }; done
"$root/bin/achates" --version > /dev/null 2>&1 || { echo "M6-T4c review: FAIL bin/achates does not run" >&2; exit 1; }
export ACHATES_NO_REBUILD=1   # --version above built it when stale; nothing below may start Gradle beside the gate
export JAVA_OPTS="-XX:ActiveProcessorCount=1 -XX:TieredStopAtLevel=1 -XX:+UseSerialGC -XX:-UsePerfData${JAVA_OPTS:+ $JAVA_OPTS}"
lib="$root/frontend/cli/build/install/achates/lib"
if [ -n "$plant" ]; then
  echo "note planted: every achates command runs with $plant first on its class path"
  read -r -a jopts <<< "$JAVA_OPTS"
  achates() { java "${jopts[@]}" -cp "$plant:$lib/*" achates.cli.Main "$@"; }
else
  achates() { "$root/bin/achates" "$@"; }
fi
stdlib="$(ls "$lib"/kotlin-stdlib-[0-9]*.jar | head -1)"

echo "== 1. lint and build (--with-waiting)"
achates fixtures lint --with-waiting "$here" > "$tmp/lint.txt" 2>&1
if grep -q '^5 fixture file(s), 5 valid, 0 error(s)' "$tmp/lint.txt"; then ok "lint: the five fixtures' headers"; else tail -5 "$tmp/lint.txt"; fail "lint"; fi
if achates fixtures build --with-waiting --out "$tmp/fx" --cache "$tmp/cache" "$here" > "$tmp/build.txt" 2>&1 \
   && grep -q '^7 built, .* 0 error(s)' "$tmp/build.txt"; then ok "build: 7 units (two Java files under javac and ecj, two Kotlin files, one listing)"
else tail -5 "$tmp/build.txt"; fail "fixtures build"; fi

echo "== 2. achates evidence on each fixture (extraction, verdicts, reasons, the differential of the ACCEPT parts)"
alone() { # <compiler> <unit> <class> <methods...>: each method extracted alone, when the unit's extraction stopped; a method
          # written <Class>#<name>(<descriptor>) is of that class
  local c="$1" u="$2" cls="$3"; shift 3
  local cp="$tmp/fx/$c/review/M6-T4c/$u"
  [ "$c" = kotlinc ] && cp="$cp:$stdlib"
  for m in "$@"; do
    local id="review.$cls#$m"
    [[ "$m" == *"#"* ]] && id="review.$m"
    if achates extract --closure --compiler "$c" --classpath "$cp" "--entry=$id" --out "$tmp/one.ir.json" > "$tmp/one.txt" 2>&1; then
      echo "     $c $id: extracted alone"
    else fail "$c $id: the run stops: $(tail -1 "$tmp/one.txt" | cut -c1-300)"; fi
  done
}
judged() { # <file>: prints "<compiler> <unit> <class> <methods...>" for each compiler of the file
  case "$1" in
    SlotJoin.java) for c in javac ecj; do echo "$c SlotJoin SlotJoin ifElse(I)I varThenIf(I)I loopBack(I)I loopFirst(I)I"; done ;;
    SlotStale.java) for c in javac ecj; do echo "$c SlotStale SlotStale stale(I)I staleCast(I)I staleCastMixed(I)I"; done ;;
    SlotJoinK.kt) echo "kotlinc SlotJoinK SlotJoinKKt varThenIf(I)I loopBack(I)I loopFirst(I)I" ;;
    SlotStaleK.kt) echo "kotlinc SlotStaleK SlotStaleKKt stale(I)I staleCast(I)I" ;;
    ParamJoin.asm) echo "assembler ParamJoin ParamJoin ifStore(Lreview/PJV1;I)I loopStore(Lreview/PJV1;I)I PJV1#thisStore(I)I ifStoreCopied(Lreview/PJV1;I)I" ;;
  esac
}
for f in SlotJoin.java SlotJoinK.kt SlotStale.java SlotStaleK.kt ParamJoin.asm; do
  achates evidence --with-waiting --built "$tmp/fx" --cache "$tmp/cache" "$here/$f" > "$tmp/ev.txt" 2>&1
  s="$(grep '^evidence: ' "$tmp/ev.txt" | tail -1)"
  if [[ "$s" == *" 0 fail,"* ]]; then ok "evidence $f: $s"
  else
    grep "^review/M6-T4c/\|^tests/fixtures/review/M6-T4c/\|^achates evidence:" "$tmp/ev.txt" | cut -c1-400 | head -12
    fail "evidence $f: ${s:-no evidence line}"
    if grep -q 'ir-extract-failed' "$tmp/ev.txt"; then
      while read -r c u cls ms; do read -r -a mm <<< "$ms"; alone "$c" "$u" "$cls" "${mm[@]}"; done < <(judged "$f")
    fi
  fi
done

echo "== 3. the controls: every store of the node's type (tools/probes/Controls4c.java)"
P='review.probe4c.Controls4c#'
if javac -J-XX:ActiveProcessorCount=1 -J-XX:TieredStopAtLevel=1 --release 21 -g -proc:none -nowarn -d "$tmp/ctl" "$here/tools/probes/Controls4c.java" > "$tmp/ctl-javac.txt" 2>&1; then
  ents=()
  for m in 'ifElseFixed(I)I' 'varThenIfFixed(I)I' 'loopBackFixed(I)I' 'staleFixed(I)I' 'staleCastFixed(I)I' 'staleCastMixedFixed(I)I'; do ents+=("--entry=$P$m"); done
  if achates extract --closure --compiler javac --classpath "$tmp/ctl" "${ents[@]}" --out "$tmp/ctl.ir.json" > "$tmp/ctl-x.txt" 2>&1 \
     && achates check "$tmp/ctl.ir.json" --out "$tmp/ctl.man.json" > "$tmp/ctl-c.txt" 2>&1; then
    python3 - "$tmp/ctl.ir.json" "$tmp/ctl.man.json" "$P" > "$tmp/controls.txt" <<'EOF'
import json, sys
doc = json.load(open(sys.argv[1])); man = {e["id"]: e for e in json.load(open(sys.argv[2]))["methods"]}
def rs(x): return ", ".join(r["code"] + (":" + r["detail"] if r.get("detail") else "") for r in x)
for m in doc["methods"]:
    if not m["id"].startswith(sys.argv[3]): continue
    e = man[m["id"]]
    body = json.dumps(m.get("body", []))
    shape = "lifted, %d narrow, %d test" % (body.count('"narrow"'), body.count('"k": "test"')) if "body" in m else "refused " + rs(m["refused"])
    print(m["id"], "/", shape, "/", e["status"], rs(e.get("reasons", [])))
EOF
    if [ "$update" = 1 ]; then cp "$tmp/controls.txt" "$here/expected/controls.txt"; echo "wrote expected/controls.txt"; fi
    if diff "$here/expected/controls.txt" "$tmp/controls.txt" > "$tmp/ctl.diff"; then ok "the controls equal expected/controls.txt ($(wc -l < "$tmp/controls.txt") methods)"
    else cat "$tmp/ctl.diff"; fail "the controls differ from expected/controls.txt (above: < pin, > now)"; fi
  else tail -2 "$tmp/ctl-x.txt" "$tmp/ctl-c.txt"; fail "extract or check on the controls"; fi
else cat "$tmp/ctl-javac.txt"; fail "javac on the controls"; fi

echo "M6-T4c review: $oks ok, $fails failed"
[ "$fails" = 0 ]
