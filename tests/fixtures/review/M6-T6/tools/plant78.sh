#!/usr/bin/env bash
# Review M6-T6, round 4: plants that take back round 3's F7 and F8 repairs (`c885c1484`, docs/reviews/M6-T6.md, "round 4") in the
# generator itself, read by step 10 (F7) and step 9a (F8) of run.sh. They show that the set, unedited since round 3 but for the R11
# re-pin, still holds both repairs on the repaired head. By hand only; run.sh and the gate do not run it. Usage:
#   tests/fixtures/review/M6-T6/tools/plant78.sh <repo root> <scratch dir that does not exist yet> [<plant>...]   (default: all)
# tools/plant7.sh planted the repairs into the written files of the round-3 head (`84e17b2d9`); on the repaired head its control row
# no longer fails, by design. Here each plant makes one edit to a copy of the root's generator/src/main/java (M6Programs.java) and
# compiles it into the generator jar of a stand-in root. The stand-in root has copies of bin/achates and of the install's start script,
# so `bin/achates gen`, `reduce` and the in-process tools (Pin6) all run the planted generator; every other jar is a link to the real
# install's, and docs/ is a link. run.sh runs once per plant on the stand-in root, with ACHATES_NO_REBUILD=1. Its FAIL lines must be
# exactly the row's: each prefix named must be there, and every FAIL line must start with one of them.
#   none          no edit: the branch's sources. run.sh all ok.
#   f7-revert     M6Programs.Extras.nodes() back to the form before `c885c1484`, `k > 0 ? new <P>Point(k) : k < 0 ? new <P>Pair(k, -k)
#                 : new <P>Empty()`: javac and ECJ merge the variants under a `<P>Shape` frame, so L38.4's link of G0000 alone needs
#                 a unit class and tableSum/gridSum become CLINIT_SIDE_EFFECT. Step 10 fails under javac and ECJ, nothing else.
#   f7-one-arm    only the `<P>Empty` arm without its cast: one variant still meets the node at the join. The same two FAIL lines.
#   f8-revert     the companion's `@JvmField val BIAS` back to `val BIAS`: kotlinc reads it through `Companion.getBIAS()`, which L38.3
#                 (KD2) keeps UNSUPPORTED_TYPE:L<C>; at every activation. Step 9a fails under kotlinc, nothing else.
#   f8-jvmstatic  `@JvmStatic val BIAS`: a Kotlin caller still reads it through the companion ("including a companion getter call
#                 through it or an @JvmStatic wrapper", L38.3). Step 9a fails under kotlinc, nothing else.
#   both-revert   f7-revert and f8-revert: the three FAIL lines.
#   t1c-generic   not a repair of round 3: the check of step 9a's round-4 reading (tools/reasons6.py, LANDED). Kotlin's nullableReturn
#                 in a7fe2ce44's generic near-miss form, `fun <T : IntArray?> nullableReturn(...): T = (...) as T` (same descriptor
#                 `([IZ)[I`): its null reaches a return that M6-T1c's flags leave unflagged, so kotlinc's entry is NULL_ELEMENTS, which
#                 M6-T1c, merged in the base, does not remove. Step 9a fails under kotlinc, nothing else.
set -u
root="$(cd "$1" && pwd)"
only=("${@:3}")
mkdir "$2" || { echo "plant78: $2 must not exist" >&2; exit 2; }
out="$(cd "$2" && pwd)"
set_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
inst="$root/frontend/cli/build/install/achates"
genjar="$(ls "$inst"/lib/generator-[0-9]*.jar | head -1)"
cp="$(ls "$inst"/lib/*.jar | grep -v '/generator-[^/]*\.jar$' | tr '\n' :)"
F7J='FAIL F7 G0000 javac: 2 of'
F7E='FAIL F7 G0000 ecj: 2 of'
F8K='FAIL F6/F8 G0000 kotlinc: '
NODES_NOW='return "k > 0 ? (" + shape() + ") (Object) new " + point() + "(k) : k < 0 ? (" + shape() + ") (Object) new " + pair()
          + "(k, -k) : (" + shape() + ") (Object) new " + empty() + "()";'
NODES_OLD='return "k > 0 ? new " + point() + "(k) : k < 0 ? new " + pair() + "(k, -k) : new " + empty() + "()";'
EMPTY_NOW=': (" + shape() + ") (Object) new " + empty() + "()";'
EMPTY_OLD=': new " + empty() + "()";'
fails=0
plant() { # <name> <k> <old text 1> <new text 1> ... <old text k> <new text k> <prefix of each FAIL line that must be there>...
  # Each old text occurs exactly once in M6Programs.java and is replaced by its new text, in order.
  local name="$1" k="$2" d="$out/$1" miss=() extra=() line p hit i; shift 2
  local edits=("${@:1:$((2 * k))}"); shift $((2 * k))
  [ ${#only[@]} = 0 ] || [[ " ${only[*]} " == *" $name "* ]] || return 0
  mkdir -p "$d/src" "$d/cls" "$d/root/bin" "$d/root/frontend/cli/build/install/achates/bin" "$d/root/frontend/cli/build/install/achates/lib"
  cp -R "$root/generator/src/main/java/." "$d/src/"
  for ((i = 0; i < 2 * k; i += 2)); do
    python3 - "$d/src/achates/gen/M6Programs.java" "${edits[i]}" "${edits[i + 1]}" <<'PY' || { echo "FAIL $name: the edit does not apply"; fails=$((fails + 1)); return; }
import sys
p, old, new = sys.argv[1:]
s = open(p, encoding="utf-8").read()
if s.count(old) != 1: sys.exit(f"{p}: {s.count(old)} occurrences of {old!r}")
open(p, "w", encoding="utf-8").write(s.replace(old, new))
PY
  done
  javac --release 21 -nowarn -cp "$cp" -d "$d/cls" $(find "$d/src" -name '*.java') > "$d/javac.log" 2>&1 \
    || { cat "$d/javac.log"; echo "FAIL $name: the planted generator does not compile"; fails=$((fails + 1)); return; }
  (cd "$d/cls" && jar --create --file "$d/root/frontend/cli/build/install/achates/lib/$(basename "$genjar")" .)
  for j in "$inst"/lib/*.jar; do [ "$j" = "$genjar" ] || ln -s "$j" "$d/root/frontend/cli/build/install/achates/lib/"; done
  cp "$inst/bin/achates" "$d/root/frontend/cli/build/install/achates/bin/achates"
  cp "$root/bin/achates" "$d/root/bin/achates"
  touch "$d/root/frontend/cli/build/install/achates/.built"
  ln -s "$root/docs" "$d/root/docs"
  ACHATES_NO_REBUILD=1 bash "$set_dir/run.sh" "$d/root" < /dev/null > "$d/run.log" 2>&1
  for p in "$@"; do grep -qF -- "$p" "$d/run.log" || miss+=("$p"); done
  while IFS= read -r line; do
    hit=0; for p in "$@"; do [ "${line#"$p"}" != "$line" ] && hit=1; done
    [ "$hit" = 1 ] || extra+=("$line")
  done < <(grep '^FAIL' "$d/run.log")
  if [ ${#miss[@]} = 0 ] && [ ${#extra[@]} = 0 ]; then echo "ok   $name: run.sh fails at exactly: ${*:-nothing} ($(tail -1 "$d/run.log"))"
  else echo "FAIL $name: not found: ${miss[*]:-none}; other FAIL lines: ${extra[*]:-none}"; fails=$((fails + 1)); fi
}
JVMFIELD='"; @JvmField val BIAS: Int = "'
plant none 0
plant f7-revert 1 "$NODES_NOW" "$NODES_OLD" "$F7J" "$F7E"
plant f7-one-arm 1 "$EMPTY_NOW" "$EMPTY_OLD" "$F7J" "$F7E"
plant f8-revert 1 "$JVMFIELD" '"; val BIAS: Int = "' "$F8K"
plant f8-jvmstatic 1 "$JVMFIELD" '"; @JvmStatic val BIAS: Int = "' "$F8K"
plant both-revert 2 "$NODES_NOW" "$NODES_OLD" "$JVMFIELD" '"; val BIAS: Int = "' "$F7J" "$F7E" "$F8K"
plant t1c-generic 1 '"fun nullableReturn(a: IntArray?, keep: Boolean): IntArray? = if (keep && a != null) java.util.Arrays.copyOf(a, a.size) else null\n"' \
  '"@Suppress(\"UNCHECKED_CAST\") fun <T : IntArray?> nullableReturn(a: IntArray?, keep: Boolean): T = (if (keep && a != null) java.util.Arrays.copyOf(a, a.size) else null) as T\n"' \
  "$F8K"
echo "plant78: $fails failed"
[ "$fails" = 0 ]
