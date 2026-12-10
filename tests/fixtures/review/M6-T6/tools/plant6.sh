#!/usr/bin/env bash
# Review M6-T6, the reviewer's step before round 3 proper: the plants of the manifest's per-method `lang` reading (tools/langs6.py and
# steps 2, 4b, 5 and 9 of run.sh). By hand only; run.sh and the gate do not run it. Usage:
#   tests/fixtures/review/M6-T6/tools/plant6.sh <repo root> <scratch dir that does not exist yet>
# Each plant edits what `achates gen` writes, through a stand-in root whose bin/achates runs the real one and then edits its --out
# (frontend/ and docs/ are links to the real root's). run.sh runs on the stand-in root once per plant, and the plant must fail the
# checks named in its row; the control (no plant) must pass. One line per plant, `ok` or `FAIL`; exit 1 on any FAIL.
#   java-keeps    G<nnnn>.java keeps a nullableReturn (the copy form), and the manifest still marks it kotlin: section 5 says a method
#                 of both languages has no lang. Caught by 4b (absent), 5 (DIFFERS) and 9b (though the manifest marks).
#   lang-dropped  the manifest's entry has no lang, and Java has no such method. Caught by step 2 (the java run is not both minus
#                 kotlin), 4b (missing), 5 (Twins6 throws) and 9a (extract: no such method).
#   alias-back    kotlinc's recipe returns its parameter again (`if (keep) a else null`, round 2's F6). Caught by 9a (ALIAS_RETURN)
#                 and 9b (returns its argument).
#   java-lists    the --lang java run's manifest lists the Kotlin-only entry. Caught by step 2.
#   lang-other    the entry's lang is "jvm", neither language. Caught by step 2.
set -u
root="$(cd "$1" && pwd)"
mkdir "$2" || { echo "plant6: $2 must not exist" >&2; exit 2; }
out="$(cd "$2" && pwd)"
set_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
mkdir -p "$out/root/bin"
ln -s "$root/frontend" "$out/root/frontend"
ln -s "$root/docs" "$out/root/docs"
cat > "$out/root/bin/achates" <<EOF
#!/usr/bin/env bash
"$root/bin/achates" "\$@" || exit \$?
[ "\${1:-}" = gen ] && [ -n "\${PLANT6:-}" ] || exit 0
o=""; l=""; prev=""
for a in "\$@"; do
  case "\$prev" in --out) o="\$a" ;; --lang) l="\$a" ;; esac
  prev="\$a"
done
m="\$o/gen-manifest.json"
case "\$PLANT6" in
  java-keeps)
    for f in "\$o"/src/gen/G*.java; do
      sed -i 's|^  public static int nullableBang(int\[\] a) { return a.length; }\$|&\n  public static int[] nullableReturn(int[] a, boolean keep) { return keep \&\& a != null ? java.util.Arrays.copyOf(a, a.length) : null; }|' "\$f"
    done ;;
  lang-dropped) sed -i 's|, "lang": "kotlin"}|}|' "\$m" ;;
  alias-back)
    for f in "\$o"/src/gen/G*.kt; do sed -i 's|if (keep && a != null) java.util.Arrays.copyOf(a, a.size) else null|if (keep) a else null|' "\$f"; done ;;
  java-lists)
    [ "\$l" = java ] && python3 - "\$m" <<'PY'
import json, sys
m = json.load(open(sys.argv[1]))
i = next(k for k, e in enumerate(m["methods"]) if e["id"] == "gen.G0000#nullableBang([I)I")
m["methods"].insert(i + 1, {"id": "gen.G0000#nullableReturn([IZ)[I", "focus": "kotlin:nullable-return", "lang": "kotlin"})
json.dump(m, open(sys.argv[1], "w"), indent=2)
PY
    ;;
  lang-other) sed -i 's|"lang": "kotlin"}|"lang": "jvm"}|' "\$m" ;;
esac
EOF
chmod +x "$out/root/bin/achates"
fails=0
check() { # <plant> <pattern that must be in the log>...
  local plant="$1" log="$out/$1.log" miss=(); shift
  PLANT6="$plant" bash "$set_dir/run.sh" "$out/root" < /dev/null > "$log" 2>&1
  local rc=$?
  for p in "$@"; do grep -q -- "$p" "$log" || miss+=("$p"); done
  if [ "$plant" = control ]; then
    if [ "$rc" = 0 ]; then echo "ok   control: run.sh passes ($(tail -1 "$log"))"; else echo "FAIL control: run.sh exit $rc"; fails=$((fails + 1)); fi
  elif [ "$rc" != 0 ] && [ ${#miss[@]} = 0 ]; then echo "ok   $plant: run.sh fails, at: $*"
  else echo "FAIL $plant: run.sh exit $rc; not found: ${miss[*]}"; fails=$((fails + 1)); fi
}
check control
check java-keeps 'FAIL G0000: a method the manifest marks for one language is in the other' 'DIFFERS java has it' \
  'FAIL F6 G0000: a method the manifest marks for one language'
check lang-dropped 'FAIL manifest: the --lang java run' 'FAIL G0000: a manifest method is missing under a compiler' \
  'FAIL Twins6 runs G0000' 'FAIL F6 G0000: achates extract under javac'
# Step 9a's lines read `F6/F8 <program> <compiler>` since round 3 (9649f59cb); the row named the round-2 prefix until M6-T4c's step.
check alias-back 'FAIL F6/F8 G0000 kotlinc' 'ALIAS_RETURN' 'FAIL F6 G0000: an m6 method returns its argument'
check java-lists 'FAIL manifest: the --lang java run'
check lang-other 'FAIL manifest: a manifest entry.s lang is neither kotlin nor java'
echo "plant6: $fails failed"
[ "$fails" = 0 ]
