#!/usr/bin/env bash
# Review M6-T6, round 3: plants of the repairs stated for F7 and F8 (docs/reviews/M6-T6.md, "round 3"), read by step 10 and step 9a of
# run.sh. By hand only; run.sh and the gate do not run it. Usage:
#   tests/fixtures/review/M6-T6/tools/plant7.sh <repo root> <scratch dir that does not exist yet>
# As tools/plant6.sh does, each plant edits what `achates gen --features m6` writes, through a stand-in root whose bin/achates runs the
# real one and then edits its --out (frontend/ and docs/ are links to the real root's). run.sh runs on the stand-in root once per plant.
# Its FAIL lines must be exactly the row's: each line named must be there, and every FAIL line must be one of them.
#   control      no plant: the branch. Fails at F7 under javac and ECJ (step 10) and at F8 under kotlinc (step 9a).
#   f7-cast      each arm of the Java twin's node conditional in kotlinc's form, `(G<nnnn>Shape) (Object) new G<nnnn>Point(k)`: javac
#                and ECJ write `checkcast G<nnnn>Shape` after the constructor, as kotlinc does, so the join merges the node with itself
#                and L38.4 links G<nnnn> alone. Step 10 passes; F8 stays. Step 7's `achates reduce` of the edited G0000.java fails, as
#                for any source that is not the generator's (the plant edits the file, not the generator).
#   f8-jvmfield  the companion's `val BIAS` is `@JvmField val BIAS`: kotlinc reads `getstatic G<nnnn>Constants.BIAS:I`, which L38.3's
#                companion production lets extraction read. Step 9a passes; F7 stays; step 7's two requests on the edited G0000.kt fail.
#   both         both repairs: only step 7's three requests on the edited files fail.
set -u
root="$(cd "$1" && pwd)"
mkdir "$2" || { echo "plant7: $2 must not exist" >&2; exit 2; }
out="$(cd "$2" && pwd)"
set_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
mkdir -p "$out/root/bin"
ln -s "$root/frontend" "$out/root/frontend"
ln -s "$root/docs" "$out/root/docs"
cat > "$out/root/bin/achates" <<EOF
#!/usr/bin/env bash
"$root/bin/achates" "\$@" || exit \$?
[ "\${1:-}" = gen ] && [ -n "\${PLANT7:-}" ] || exit 0
o=""; feat=""; prev=""
for a in "\$@"; do
  case "\$prev" in --out) o="\$a" ;; --features) feat="\$a" ;; esac
  prev="\$a"
done
[ "\$feat" = m6 ] || exit 0
case "\$PLANT7" in f7-cast|both)
  for f in "\$o"/src/gen/G*.java; do
    [ -f "\$f" ] || continue
    python3 - "\$f" <<'PY'
import re, sys
p = sys.argv[1]
s = open(p, encoding="utf-8").read()
open(p, "w", encoding="utf-8").write(re.sub(r"new (G\d{4})(Point|Pair|Empty)\(([^()]*)\)", r"(\1Shape) (Object) new \1\2(\3)", s))
PY
  done ;;
esac
case "\$PLANT7" in f8-jvmfield|both)
  for f in "\$o"/src/gen/G*.kt; do [ -f "\$f" ] && sed -i 's|; val BIAS: Int = |; @JvmField val BIAS: Int = |' "\$f"; done ;;
esac
exit 0
EOF
chmod +x "$out/root/bin/achates"
F7J='FAIL F7 G0000 javac: 2 of'
F7E='FAIL F7 G0000 ecj: 2 of'
F8K='FAIL F6/F8 G0000 kotlinc: 1 reason'
RJ='FAIL F4 achates reduce refuses the generated G0000.java for gen.G0000#m0'
RK='FAIL F4 achates reduce refuses the generated G0000.kt for gen.G0000#m0'
RD='FAIL F4 achates reduce refuses the generated G0000.kt for gen.G0000Data#component1'
fails=0
check() { # <plant> <prefix of each FAIL line that must be there, and the only ones>...
  local plant="$1" log="$out/$1.log" miss=() extra=() line p hit; shift
  PLANT7="$plant" bash "$set_dir/run.sh" "$out/root" < /dev/null > "$log" 2>&1
  for p in "$@"; do grep -qF -- "$p" "$log" || miss+=("$p"); done
  while IFS= read -r line; do
    hit=0; for p in "$@"; do [ "${line#"$p"}" != "$line" ] && hit=1; done
    [ "$hit" = 1 ] || extra+=("$line")
  done < <(grep '^FAIL' "$log")
  if [ ${#miss[@]} = 0 ] && [ ${#extra[@]} = 0 ]; then echo "ok   $plant: run.sh fails at exactly: $* ($(tail -1 "$log"))"
  else echo "FAIL $plant: not found: ${miss[*]:-none}; other FAIL lines: ${extra[*]:-none}"; fails=$((fails + 1)); fi
}
check control "$F7J" "$F7E" "$F8K"
check f7-cast "$F8K" "$RJ"
check f8-jvmfield "$F7J" "$F7E" "$RK" "$RD"
check both "$RJ" "$RK" "$RD"
echo "plant7: $fails failed"
[ "$fails" = 0 ]
