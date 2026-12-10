#!/usr/bin/env bash
# Review M6-T4c, the step on review/M6-T6 after the text repair (docs/reviews/M6-T4c.md, "review/M6-T6 after the text repair"): plants
# of the m6 hierarchy recipe in the generator itself, as tools/plant78.sh plants them, read by step 9a (tools/reasons6.py, with M6-T4c
# landed) and step 4b (Must6 on L36's cast, the KS5 count). By hand only; run.sh and the gate do not run it. Usage:
#   tests/fixtures/review/M6-T6/tools/plant4c.sh <repo root> <scratch dir that does not exist yet> [<plant>...]   (default: all)
# Each plant makes its edits to a copy of the root's generator/src/main/java (M6Programs.java) and compiles it into the generator jar
# of a stand-in root with copies of bin/achates and of the install's start script; every other jar is a link to the real install's,
# and docs/ is a link. run.sh runs once per plant on the stand-in root, with ACHATES_NO_REBUILD=1. Its FAIL lines must be exactly the
# row's: each text named must be in the log, and every FAIL line must start with one of them.
#   none              no edit: the branch's sources. run.sh all ok.
#   shared-node       `b9f6a1fc6` taken back in both languages: each arm calls through the narrowed copy of the three-path node local
#                     (`p.value()`, `q.left() + q.right()`; Kotlin's smart casts `x.value`, `x.left + x.right`). On M6-T4c's lifter
#                     that is AMBIGUOUS_PATH (ownership 4, "Join" and "Uses"; 3.1), which no activation removes: step 9a fails under
#                     kotlinc, javac and ECJ, nothing else.
#   shared-node-kt    the Kotlin half alone: step 9a fails under kotlinc alone, and step 5's twins differ (the old arms return
#                     `q.left() + q.right()`, 0, for a Pair, and the head's `-k`, at k = -1).
#   shared-node-java  the Java half alone: step 9a fails under javac and ECJ alone, and step 5's twins differ.
#   fold-kt           Kotlin's sealedIf with one allocation in each node local (`val a: <P>Shape = <P>Point(k)`, `a is <P>Point`, then
#                     `val p: <P>Point = a`), the shape docs/generator.md section 14 says loses the test: kotlinc folds both tests,
#                     so its sealedIf has no instanceof, and the cast it leaves is L36's "P is C", no narrowing. Step 4b's KS5 count
#                     fails, and nothing else: F1 holds (Must6 reads the cast by L36), the twins agree, step 9a takes it.
set -u
root="$(cd "$1" && pwd)"
only=("${@:3}")
mkdir "$2" || { echo "plant4c: $2 must not exist" >&2; exit 2; }
out="$(cd "$2" && pwd)"
set_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
inst="$root/frontend/cli/build/install/achates"
genjar="$(ls "$inst"/lib/generator-[0-9]*.jar | head -1)"
cp="$(ls "$inst"/lib/*.jar | grep -v '/generator-[^/]*\.jar$' | tr '\n' :)"
F9K='FAIL F6/F8 G0000 kotlinc: '
F9J='FAIL F6/F8 G0000 javac: '
F9E='FAIL F6/F8 G0000 ecj: '
AMB_IF='gen.G0000#sealedIf(I)I: AMBIGUOUS_PATH'
AMB_WHEN='gen.G0000#sealedWhen(I)I: AMBIGUOUS_PATH'
KS5='FAIL KS5 G0000: '
TW="FAIL G0000: a Java twin differs from kotlinc's on an input"
fails=0
plant() { # <name> <edit sets, comma-separated, or -> <text that must be in the log; the FAIL lines must start with one>...
  local name="$1" sets="$2" d="$out/$1" miss=() extra=() line p hit; shift 2
  [ ${#only[@]} = 0 ] || [[ " ${only[*]} " == *" $name "* ]] || return 0
  mkdir -p "$d/src" "$d/cls" "$d/root/bin" "$d/root/frontend/cli/build/install/achates/bin" "$d/root/frontend/cli/build/install/achates/lib"
  cp -R "$root/generator/src/main/java/." "$d/src/"
  python3 - "$d/src/achates/gen/M6Programs.java" "$sets" <<'PY' || { echo "FAIL $name: the edit does not apply"; fails=$((fails + 1)); return; }
import sys
p, sets = sys.argv[1:]
I = "          "        # the Kotlin template's continuation indent
J = "              "    # the Java template's
EDITS = {
    # b9f6a1fc6's Java half, new text back to old.
    "java": [
        (J + '+ " p) return k; "\n', J + '+ " p) return p.value(); "\n'),
        (J + '+ " q) return -k; return 0; }\\n"\n', J + '+ " q) return q.left() + q.right(); return 0; }\\n"\n'),
        (J + '+ " p && k >= 0) return k; if (x instanceof "\n', J + '+ " p && p.value() >= 0) return p.value(); if (x instanceof "\n'),
        (J + '+ " p) return -k; if (x instanceof "\n', J + '+ " p) return -p.value(); if (x instanceof "\n'),
        (J + '+ " q) return k + k; if (x instanceof "\n', J + '+ " q) return q.left() + q.right(); if (x instanceof "\n'),
    ],
    # b9f6a1fc6's Kotlin half.
    "kotlin": [
        (I + '+ ") { val p: "\n' + I + '+ point()\n' + I + '+ " = x; return k }; if (x is "\n' + I + '+ pair()\n'
         + I + '+ ") { val q: "\n' + I + '+ pair()\n' + I + '+ " = x; return -k }; return 0 }\\n"\n',
         I + '+ ") return x.value; if (x is "\n' + I + '+ pair()\n' + I + '+ ") return x.left + x.right; return 0 }\\n"\n'),
        (I + '+ " && k >= 0 -> { val p: "\n' + I + '+ point()\n' + I + '+ " = x; k }; x is "\n' + I + '+ point()\n'
         + I + '+ " -> { val p: "\n' + I + '+ point()\n' + I + '+ " = x; -k }; x is "\n' + I + '+ pair()\n'
         + I + '+ " -> { val q: "\n' + I + '+ pair()\n' + I + '+ " = x; k + k }; x is "\n',
         I + '+ " && x.value >= 0 -> x.value; x is "\n' + I + '+ point()\n' + I + '+ " -> -x.value; x is "\n' + I + '+ pair()\n'
         + I + '+ " -> x.left + x.right; x is "\n'),
    ],
    # Kotlin's sealedIf with one allocation per node local (the note's oneLocalNarrow form, on both arms).
    "fold": [
        (I + '+ "fun sealedIf(k: Int): Int { val x: "\n' + I + '+ shape()\n' + I + '+ " = if (k > 0) "\n' + I + '+ point()\n'
         + I + '+ "(k) else if (k < 0) "\n' + I + '+ pair()\n' + I + '+ "(k, -k) else "\n' + I + '+ empty()\n'
         + I + '+ "(); if (x is "\n' + I + '+ point()\n' + I + '+ ") { val p: "\n' + I + '+ point()\n'
         + I + '+ " = x; return k }; if (x is "\n' + I + '+ pair()\n' + I + '+ ") { val q: "\n' + I + '+ pair()\n'
         + I + '+ " = x; return -k }; return 0 }\\n"\n',
         I + '+ "fun sealedIf(k: Int): Int { if (k > 0) { val a: "\n' + I + '+ shape()\n' + I + '+ " = "\n' + I + '+ point()\n'
         + I + '+ "(k); if (a is "\n' + I + '+ point()\n' + I + '+ ") { val p: "\n' + I + '+ point()\n'
         + I + '+ " = a; return k } }; if (k < 0) { val b: "\n' + I + '+ shape()\n' + I + '+ " = "\n' + I + '+ pair()\n'
         + I + '+ "(k, -k); if (b is "\n' + I + '+ pair()\n' + I + '+ ") { val q: "\n' + I + '+ pair()\n'
         + I + '+ " = b; return -k } }; return 0 }\\n"\n'),
    ],
}
s = open(p, encoding="utf-8").read()
for name in [x for x in sets.split(",") if x and x != "-"]:
    for old, new in EDITS[name]:
        if s.count(old) != 1:
            sys.exit(f"{p}: {s.count(old)} occurrences of {old!r}")
        s = s.replace(old, new)
open(p, "w", encoding="utf-8").write(s)
PY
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
plant none -
plant shared-node java,kotlin "$F9K" "$F9J" "$F9E" "$AMB_IF" "$AMB_WHEN"
plant shared-node-kt kotlin "$F9K" "$AMB_IF" "$AMB_WHEN" "$TW"
plant shared-node-java java "$F9J" "$F9E" "$AMB_IF" "$AMB_WHEN" "$TW"
plant fold-kt fold "$KS5"
echo "plant4c: $fails failed"
[ "$fails" = 0 ]
