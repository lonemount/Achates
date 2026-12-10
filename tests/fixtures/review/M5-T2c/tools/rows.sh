# Section 12 of run.sh (round 4 of M5-T2c, docs/reviews/M5-T2c.md): sourced by run.sh, whose achates, tool, ok and fail it uses, with
# $here, $tmp (holding $tmp/cls, the compiled tools), $cp and $opts. Not product code.
#
# The closed form by class, not by instance. Each row of step 1 of ir-spec section 7, and each step that refuses a method after steps 1
# and 2, gets one caller with a System.arraycopy of two int[] (tools/rows/*.java compiled by javac; R3Raw.asm, assembled):
#   - R1, REx, RL, RK#copyU: refused at step 1 (INVOKEDYNAMIC, NULL_ELEMENTS, UNSUPPORTED_TYPE of a parameter and of this, the ldc and
#     instanceof rows, IDENTITY and INVOKEDYNAMIC of calls, MUTABLE_STATIC of a putstatic and of a getstatic, CLINIT_SIDE_EFFECT,
#     MONITOR with an identity test, and the rows that L12's scratch loader decides, `new` and `getfield` of a class whose superclass
#     is final): not given the analysis (L12), so the call does not link and 7.1 adds UNKNOWN_EXTERNAL at it (E2 3);
#   - R1#staticWrite: L38's STATIC_ARRAY_WRITE, a row of step 3 beside the type rows since M5-T2-f1's J6 (its table is an extracted
#     constant, so steps 1 and 2 let it through): it has step 3's analysis and the call links, like R3's (brought to J6 at M5-T2-f1's
#     reviewer step before round 1; until then the row was step 1's and the record held UNKNOWN_EXTERNAL too);
#   - R3, R3Raw: refused by a type row (IDENTITY), by 7.1 (an unlisted call), by L34 (UNRESOLVED_DISPATCH) or by the structurer
#     (IRREDUCIBLE_CFG): they have step 3's analysis, E2 3 reads it, and the call links: the record is the method's own reason alone.
# And where the merges of main meet this branch: extracted constants (L38, 2.7) given to E2's admitted array rows, judged by
# ownership.md 5.2 and section 6 (RK): reads and fresh copies accepted; every summary write rooted at a table STATIC_ARRAY_WRITE at the
# call, also through a lifted wrapper, for zero length and for equal positions; two rows of a table ALIAS_ARGS too.
# expected/rows.txt was written from the text before the first run (the reviewer's derivation; --update rewrites it: read its diff).
# tools/sites2c.py --linked judges each arraycopy's UNKNOWN_EXTERNAL against javap's offsets, in both groups.
echo "== 12. round 4 by class: every row of step 1 against every later step, at an arraycopy of two int[]; extracted constants with E2's rows"
R="$tmp/rows"
mkdir -p "$R"
javac -J-XX:ActiveProcessorCount=1 -J-XX:TieredStopAtLevel=1 -J-XX:+UseSerialGC -nowarn -proc:none -g -d "$R/cls" "$here"/tools/rows/*.java > "$R/javac.txt" 2>&1 \
  || { cat "$R/javac.txt"; fail "12: javac on tools/rows"; }
java $opts -cp "$tmp/cls:$cp" Resources2c --asm "$here/tools/rows/R3Raw.asm" "$R/raw" "$here/tools/rows/RBase.asm" "$R/cls" > "$R/asm.txt" 2>&1 \
  || { cat "$R/asm.txt"; fail "12: the assembler on tools/rows/R3Raw.asm and RBase.asm"; }
ents=()
while read -r id _; do [[ "$id" == *R3Raw#* ]] || ents+=("--entry=$id"); done < "$here/expected/rows.txt"
if achates extract --compiler=javac --classpath="$R/cls" "${ents[@]}" --out="$R/rows.ir.json" > "$R/x.txt" 2>&1 \
   && achates check --out="$R/rows.man.json" "$R/rows.ir.json" > "$R/c.txt" 2>&1 \
   && achates extract --compiler=assembler --classpath="$R/raw" --entry='review.rows.R3Raw#irreducible([I[II)I' --out="$R/raw.ir.json" > "$R/xr.txt" 2>&1 \
   && achates check --out="$R/raw.man.json" "$R/raw.ir.json" > "$R/cr.txt" 2>&1; then
  python3 "$here/tools/rows2c.py" "$R/rows.ir.json=$R/rows.man.json" "$R/raw.ir.json=$R/raw.man.json" > "$R/rows.txt"
else tail -3 "$R/x.txt" "$R/c.txt" "$R/xr.txt" "$R/cr.txt" 2> /dev/null | cut -c1-240; fail "12: achates extract or check on tools/rows (no document)"; : > "$R/rows.txt"; fi
[ "${update:-0}" = 1 ] && { cp "$R/rows.txt" "$here/expected/rows.txt"; echo "wrote expected/rows.txt ($(wc -l < "$R/rows.txt") lines): read its diff against the text"; }
n12=0
while IFS= read -r line; do
  id="${line%% *}"
  case "$id" in
    *.R1#staticWrite\(*) what="refused at step 3 by L38's row alone (M5-T2-f1, J6): its table is an extracted constant, so steps 1 and 2 let it through, step 3's analysis runs, and the arraycopy links (E2 3)" ;;
    *.R1#*|*.REx#*|*.RL#*|*.RK#copyU\(*|*.RK#fillU\(*) what="refused at step 1 by its own row, not given the analysis: an arraycopy in it does not link (L12, E2 3)" ;;
    *.R3#*|*.R3Raw#*) what="refused after steps 1 and 2 (a type row, 7.1, L34 or the structurer): step 3's analysis, the arraycopy links" ;;
    *) what="an extracted table with E2's rows (ownership.md 5.2, section 6)" ;;
  esac
  if grep -qxF -- "$line" "$R/rows.txt"; then n12=$((n12 + 1)); ok "12: ${id#review.rows.}: $what"
  else now="$(grep -F -- "$id " "$R/rows.txt" | cut -d' ' -f2-)"; fail "12: ${id#review.rows.}: $what; now: ${now:-no record}"; fi
done < "$here/expected/rows.txt"
extra="$(grep -cvxF -f "$here/expected/rows.txt" "$R/rows.txt")"
[ "$extra" = 0 ] || fail "12: $extra record(s) that expected/rows.txt does not hold"
k12=()
for c in R1 R3 REx RK RL; do k12+=("$R/cls/review/rows/$c.class"); done
javap -J-XX:ActiveProcessorCount=1 -J-XX:TieredStopAtLevel=1 -sysinfo -c -p -s "${k12[@]}" "$R/raw/review/rows/R3Raw.class" > "$R/javap.txt" 2>&1 || fail "12: javap on tools/rows"
python3 "$here/tools/sites2c.py" "$R/javap.txt" --linked 'review\.rows\.(R3|R3Raw)#|review\.rows\.R1#staticWrite\(|review\.rows\.RK#(?!copyU\()' \
  "rows=$R/rows.ir.json=$(IFS=,; echo "${k12[*]}")" "raw=$R/raw.ir.json=$R/raw/review/rows/R3Raw.class" > "$R/sites.txt" 2>&1
grep '^FAIL' "$R/sites.txt" | head -8 | cut -c1-240
n="$(grep -c '^ok   ' "$R/sites.txt")"; f="$(grep -c '^FAIL ' "$R/sites.txt")"
if [ "$n" = 40 ] && [ "$f" = 0 ]; then ok "12: in all 40 records each arraycopy's UNKNOWN_EXTERNAL is at the call (javap), once, exactly in the callers that step 1 refuses"
else fail "12: $f of the 40 records have UNKNOWN_EXTERNAL of an arraycopy where round 4 has none, or none where it has one ($n ok)"; fi
echo "   $n12 of $(wc -l < "$here/expected/rows.txt") records as derived"
