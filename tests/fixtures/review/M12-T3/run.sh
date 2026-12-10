#!/usr/bin/env bash
# Reviewer fixtures for M12-T3 (lean/AchatesExec/Sem/**: the IR semantics, the words, the abstraction and Sem.tv; design note
# docs/notes/m12-t1.md sections 1 to 8 as its step 0 approved it). Usage, from anywhere:
#   tests/fixtures/review/M12-T3/run.sh [<repo root>]     (default: the current directory)
# Exit 0 when all pass. The gate runs this script (scripts/gate.sh, review_fixtures). Needs lake, javac, java, python3 and the CLI
# (bin/achates). Not a timed set: no check has a wall-clock limit.
#
# The property: the semantics gives a term the meaning the cited texts give it, and Sem.tv holds for a model only when the model
# agrees with that meaning on every entry the manifest's words admit (no reading is False where the JVM has an entry, none wider
# or narrower than the note's), with the first conjunct and the nodes' values computable by `decide` (note sections 7 and 9).
#
# lean/ReviewM12T3/F1Constants.lean  must print nothing: narrow constants (Z B S C and [B) get slots; Sem.entry runs their methods
# lean/ReviewM12T3/F1Vacuous.lean    must FAIL, with every error inside its noEntry proof: on the branch extracted_constants
#                                    reads False on every entry of spec.StaticTableScalar#b()B, so a model returning 7 has Sem.tv
# lean/ReviewM12T3/F2NodeScope.lean  must print nothing: a node of an unsupported tree is no supported node (valueClass)
# lean/ReviewM12T3/F3Decide.lean     must print nothing: sigOk, a const, a call's entry, a switch key, methodClass and
#                                    valueClass on concrete data are closed by `decide`
#                                    (since M12-T7a: sigOk with the method's complete words, assumptions.md section 4; the same
#                                    call with empty, incomplete or overfull words is refused, by #guard and by decide)
# tools/Drive.java                   the JVM's values of spec.StaticTableScalar (F1's expected values)
# tools/n/M.java + expected/F2-classes.json   F2's classes: the checker's verdicts and the records F2NodeScope.lean transcribes
# Round 2 (on the repairs of 378b7faa6):
# lean/ReviewM12T3/R2Trees.lean      must print nothing: four tree shapes (a sibling cycle through a node, an owned sibling, a field
#                                    on the root, a root two levels up) read as ownership 3.1 and the checker read them
# lean/ReviewM12T3/R2Word.lean       must print nothing: F1Vacuous's term has its first conjunct by `decide` and the word True on the
#                                    JVM's entry; the carriers' range ends; canonical decimal and class-name boundary strings
# tools/c/M.java + expected/R2-classes.json   R2Trees' classes: the checker's verdicts and the records R2Trees.lean transcribes
set -uo pipefail
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
root="$(cd "${1:-.}" && pwd)"
bash "$root/scripts/lake.sh" --root "$root" --check || exit 1
for t in java javac python3; do command -v "$t" > /dev/null || { echo "M12-T3 review: FAIL $t is not on PATH" >&2; exit 1; }; done
tmp="$(mktemp -d)"; trap 'rm -rf "$tmp"' EXIT
fails=0
fail() { echo "FAIL $1"; fails=$((fails + 1)); }
ok() { echo "ok   $1"; }
src="$here/lean/ReviewM12T3"

if grep -nwE 'sorry|sorryAx|axiom' "$src"/*.lean; then fail "a forbidden word in a fixture"; fi

if ! bash "$root/scripts/lake.sh" --root "$root" build AchatesExec > "$tmp/build.txt" 2>&1; then
  echo "M12-T3 review: FAIL lake build AchatesExec" >&2; sed -n '1,40p' "$tmp/build.txt" >&2; exit 1
fi
lean_run() { ( cd "$root/lean" && bash "$root/scripts/lake.sh" --root "$root" env lean "$src/$1.lean" ) > "$tmp/$1.out" 2>&1; }

# Modules that must elaborate and print nothing.
for m in F1Constants F2NodeScope F3Decide R2Trees R2Word; do
  if lean_run "$m" && [ ! -s "$tmp/$m.out" ]; then ok "$m"
  else fail "$m:"; grep -E 'error|warning' "$tmp/$m.out" | sed 's/^/       /' | head -20; fi
done

# The module that must not elaborate, and only because its noEntry proof fails.
if lean_run F1Vacuous; then
  fail "F1Vacuous: elaborates: a model returning 7 for spec.StaticTableScalar#b()B (JVM: -100) has Sem.tv"
else
  lo="$(grep -n '^-- BEGIN noEntry$' "$src/F1Vacuous.lean" | cut -d: -f1)"
  hi="$(grep -n '^-- END noEntry$' "$src/F1Vacuous.lean" | cut -d: -f1)"
  bad="$(grep -oE 'F1Vacuous\.lean:[0-9]+:[0-9]+: error' "$tmp/F1Vacuous.out" | cut -d: -f2 | awk -v lo="$lo" -v hi="$hi" '$1 <= lo || $1 >= hi')"
  n="$(grep -cE 'F1Vacuous\.lean:[0-9]+:[0-9]+: error' "$tmp/F1Vacuous.out")"
  if [ -n "$lo" ] && [ -n "$hi" ] && [ "$n" -gt 0 ] && [ -z "$bad" ]; then ok "F1Vacuous (fails in noEntry only)"
  else fail "F1Vacuous: errors outside noEntry (lines $lo..$hi):"; sed -n '1,20p' "$tmp/F1Vacuous.out" | sed 's/^/       /'; fi
fi

# F1's JVM: the values the Lean checks expect.
mkdir -p "$tmp/f1"
if javac --release 21 -d "$tmp/f1" "$root/tests/fixtures/java/spec/StaticTableScalar.java" "$here/tools/Drive.java" 2> "$tmp/f1.err"; then
  got="$(java -Xshare:auto -XX:TieredStopAtLevel=1 -cp "$tmp/f1" spec.Drive 2>&1)"
  if [ "$got" = "true -100 -30000 65000 123456789 -130000" ]; then ok "F1 JVM: $got"; else fail "F1 JVM: $got"; fi
else fail "F1 javac:"; sed -n '1,10p' "$tmp/f1.err"; fi

# A checker case: <name> <package dir under tools> <expected classes file> <id=VERDICT>... The checker's verdicts on the
# entries (a REJECTED one only for UNSUPPORTED_TYPE), and the extracted records equal to the expected file the Lean module
# transcribes.
checker_case() {
  local name="$1" pkg="$2" exp="$3"; shift 3
  local d="$tmp/$name"; mkdir -p "$d"
  if ! javac --release 21 -d "$d" "$here/tools/$pkg/M.java" 2> "$d.err"; then fail "$name javac:"; sed -n '1,10p' "$d.err"; return; fi
  local entries=() w
  for w in "$@"; do entries+=("--entry=${w%=*}"); done
  if "$root/bin/achates" extract --compiler=javac --classpath="$d" --out="$d/ir.json" "${entries[@]}" > "$d.x" 2>&1 \
     && "$root/bin/achates" check --out="$d/man.json" "$d/ir.json" > "$d.c" 2>&1; then
    if python3 -I - "$d/ir.json" "$d/man.json" "$here/expected/$exp" "$@" <<'EOF'
import json, sys
ir, man, exp = (json.load(open(p)) for p in sys.argv[1:4])
want = dict(w.rsplit("=", 1) for w in sys.argv[4:])
got = {m["id"]: m["status"] for m in man["methods"]}
bad = [i for i in want if got.get(i) != want[i]]
for m in man["methods"]:
    if m["status"] == "REJECTED" and not all(r["code"] == "UNSUPPORTED_TYPE" for r in m.get("reasons", [])):
        bad.append(m["id"] + " reasons " + json.dumps(m.get("reasons")))
if ir["classes"] != exp:
    bad.append("classes differ from expected/" + sys.argv[3].rsplit("/", 1)[-1])
print("; ".join(bad) if bad else "verdicts and classes as expected")
sys.exit(1 if bad else 0)
EOF
    then ok "$name checker"; else fail "$name checker"; fi
  else fail "$name extract/check:"; cat "$d.x" "$d.c" | sed -n '1,10p'; fi
}

# F2's classes: the checker's verdicts on them, and the records F2NodeScope.lean transcribes.
checker_case F2 n F2-classes.json \
  'n.M#tagN(Ln/N;)I=REJECTED' 'n.M#getH(Ln/H;)I=REJECTED' 'n.M#idH(Ln/H;)Ln/H;=REJECTED' \
  'n.M#tagN2(Ln/N2;)I=ACCEPTED' 'n.M#getH2(Ln/H2;)I=ACCEPTED' 'n.M#idH2(Ln/H2;)Ln/H2;=ACCEPTED'

# Round 2: the tree shapes of R2Trees.lean (ownership 3.1, "Nodes"), as the checker reads them.
checker_case R2 c R2-classes.json \
  'c.M#tagNA(Lc/NA;)I=REJECTED' 'c.M#getHA(Lc/HA;)I=REJECTED' 'c.M#xVA(Lc/VA;)I=ACCEPTED' \
  'c.M#tagNB(Lc/NB;)I=ACCEPTED' 'c.M#getHB(Lc/HB;)I=ACCEPTED' 'c.M#idHB(Lc/HB;)Lc/HB;=ACCEPTED' 'c.M#getOB(Lc/OB;)I=ACCEPTED' \
  'c.M#tagNC(Lc/NC;)I=REJECTED' 'c.M#getHC(Lc/HC;)I=REJECTED' 'c.M#tagND(Lc/ND2;)I=REJECTED' 'c.M#getHD(Lc/HD;)I=REJECTED'

if [ "$fails" -ne 0 ]; then echo "M12-T3 review: $fails failure(s)"; exit 1; fi
echo "M12-T3 review: all pass"
