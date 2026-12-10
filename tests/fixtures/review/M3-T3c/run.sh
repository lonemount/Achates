#!/usr/bin/env bash
# Reviewer fixtures for M3-T3c (the checker in the pipeline: `achates check`, `--manifest` required on `achates lean`, the manifest
# goldens under tests/fixtures/expected/manifest). Usage, from anywhere:
#   tests/fixtures/review/M3-T3c/run.sh [--deep] [<repo root>]     (default: the current directory)
# Exit 0 when all pass. `achates evidence` does not exist yet (M3-T6); the gate runs this script (scripts/gate.sh, review_runs).
# Needs java, javac (the pinned JDK 21), python3, sha256sum and bin/achates (check, lean, fixtures list). No product class is on the
# tools' class path: the judge is the prototype checker of docs/notes/ownership-v1 over the kit's JSON reader (docs/notes/ir-spec-check-m3).
# Since C2-T1x's reviewer step check 2 also starts the writer: bin/achates's own classes with two classes compiled here in front of
# them (the checker without the mutual-block refusal, the emitter without its comparison of a block; review/C2-T1w's tools/plant.py),
# which writes the text of the blocks the checker refuses; the judge counts that text, and no class of the product is on its class path.
#
# The property (docs/ownership.md sections 7 and 8; docs/promise/soundness.md section 1): every manifest golden is the manifest that
# the text gives for the bytes of its IR golden, `achates lean` runs only with the manifest of the very document it is given (its
# `ir_sha256` is the SHA-256 of the file as it is on disk, its entries are the document's methods in order, its `lean` names are the
# ones the emitter writes), and no fixture header contradicts an entry (docs/fixture-format.md 3.2).
#   1. Every IR golden has a manifest golden and the other way round, and each manifest's ir_sha256 is sha256sum of its document.
#   2. tools/Manifests3c.java writes every manifest again from the IR golden alone (the prototype's verdicts and closure, reads,
#      writes, returns, assumes, externals, callees by the bytes of the ids, hazards from every statement, the reasons of a refused
#      method copied, the `lean` name the Lean golden's own `def` lines give and docs/naming.md's plain-name rule, the form of section 8)
#      and compares the bytes; 532 documents and 4,150 entries at this review, 0 differences wanted.
#      C2-T1x reviewer step, the mutual-block bound (docs/ownership.md section 7, FIXPOINT_BLOCK): the judge counts every `mutual`
#      command of the Lean golden and of the writer's text of each manifest with the code (n, R, N, Q, P, A as the paragraph gives
#      them), refuses every method with a function in a block above the bound with the block's counts, and reads the document again
#      without those methods, so their callers leave by UNKNOWN_EXTERNAL; an entry taken as it stands (m4Ids, m6Ids) must carry the
#      code exactly for those blocks. 45 documents, 45 blocks above the bound and 276 entries at this step (510 commands counted).
#   3. tools/headers.py parses every fixture header itself, resolves its parts to the manifest's ids (selectors, wildcards, the implicit
#      entry of section 4) and compares verdict, codes and details with the entry (3.2); where the fixture is built, its resolution must
#      equal the harness's (`achates fixtures list --json`). 4,078 entries judged at this review (3,846 ACCEPT, 232 REJECT), 0 contradictions.
#   4. Power: twelve planted faults in copies of manifests (an assumes word dropped, a hazard dropped, a callee dropped, updated unlike
#      writes, a refused reason's line changed, the compact form broken, a lean name changed, a status flipped, the digest changed, a
#      read invented; M4-T2a step 5: a hazard invented in the one M3 entry of a document of M4 entries, an M4 entry dropped) are each
#      reported by check 2's judge; a bare array-overload name in a manifest and its Funs.lean (once M4-T2a's activation writes
#      NamesOverloadVoid's golden) is reported by the naming rule against an unplanted control; a flipped header verdict is reported
#      by check 3's script, and so is a verdict against the entry on a scratch listing's `Box#<init>(I)V` (the listing's package).
#      C2-T1x reviewer step (the mutual-block bound): a count changed in a refused block's detail, in an entry the reading writes and
#      in one taken as it stands; a caller's UNKNOWN_EXTERNAL naming another callee; the code on a caller with no function in the
#      block; and, against a control, a manifest with the code and no writer's text, a writer's text with its block cut (the reading
#      accepts the methods) and an accepted block made larger than the bound in the Lean text (the reading refuses them).
#      M6-G4 (docs/fixture-format.md section 15): a document fixture's records are an IR and a manifest golden under `document/`, with
#      no Lean golden; check 1 asks its `.ir` and no Lean golden of each (at least 8), check 2 gives the `lean` member of each accepted
#      entry by docs/naming.md's plain-name rule (Manifests3c), check 3 reads the `.ir`'s header (headers.py). Power: two lean names
#      changed in document manifests (an entry the prototype writes, one taken as it stands) and a Lean golden planted at a
#      document's path are reported by check 2's judge (the unplanted document passes), a flipped part in DocStaticRead.ir by check 3's.
#   5. The CLI on the goldens: `achates check <IR golden>` writes the manifest golden byte for byte, and `achates lean --manifest
#      <manifest golden>` on the same document writes the Lean golden byte for byte (so the emitter's name and the checker's `lean` agree
#      on every accepted entry: round 2) (six documents across the four compilers and one document golden, DocStaticRefused, in the gate part, every golden with --deep; the --out
#      directory is made), exit 1 and no file for an invalid document,
#      exit 2 for a missing one; `achates lean` without --manifest is a usage error and writes nothing; with the manifest of the same
#      fixture under another compiler (the same ids, other bytes), with a document that gained one byte or was reformatted (the same
#      JSON, other bytes), with a manifest whose methods are reversed, one dropped or one repeated, with another schema, with the IR
#      file as the manifest, with a text that is not JSON, or with the digest in upper case, it exits 2 and writes no module; the
#      round trip check then lean gives the Lean golden byte for byte.
#   6. docs/ownership.md section 8, `lean`: "It is the name the emitter writes, and `achates lean` fails when they differ (M3-T3c)".
#      A manifest with the right digest and ids whose `lean` member of an accepted entry is another name, or is missing, or is not a
#      string, must be refused: exit 2 and no module written. So must one whose lifter-refused method (REJECTED with the lifter's
#      reasons) is flipped to ACCEPTED with a `lean` name: the emitter writes no model of it (round 2).
# About 24 CPU s in the gate part; --deep adds the 1,064 CLI runs of check 5 (about 600 CPU s). Since C2-T1x's reviewer step the gate
# part is about 40 CPU s (the writer's two classes compiled, and its two runs for each of the 5 picked manifests with FIXPOINT_BLOCK).
# The gate's rule (M5-t0cost-f2): checks 1 and 2 read every manifest golden, and the goldens grow with every fixture (1,869 at M5's end).
# In the gate they read a list that does not grow with the corpus: the GATE_DOCS manifests whose SHA-256 of "M3-T3c:digest:" (check 1's
# digests: tools/pick.py) or "M3-T3c:manifests:" (check 2: Manifests3c, -Dpick) and the path under tests/fixtures/expected/manifest is the
# smallest. The names stay whole: every manifest has its IR document and Lean golden, every IR golden its manifest, at least 532. Check 3
# (headers.py, every header against its manifests, about 0.5 CPU s and the CLI's list) reads the whole tree in both. --deep reads every one.
set -u
deep=0
if [ "${1:-}" = "--deep" ]; then deep=1; shift; fi
GATE_DOCS=500   # the manifests checks 1 and 2 read in the gate (above)
pick=(); [ "$deep" = 1 ] || pick=("-Dpick=$GATE_DOCS")   # on every judge of check 2's tool; a run with --partial (the plants) takes no pick
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
root="$(cd "${1:-.}" && pwd)"
jvm=(); jc=()
if [ "$deep" = 0 ]; then
  jvm=(-XX:TieredStopAtLevel=1 -XX:+UseSerialGC -XX:-UsePerfData)
  for o in "${jvm[@]}"; do jc+=("-J$o"); done
  JAVA_OPTS="${jvm[*]}${JAVA_OPTS:+ $JAVA_OPTS}"; export JAVA_OPTS
fi
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT
# M5-T10b (R3): the JVMs this set starts write the gate's class-loading log as well, the trace that cuts its install (`cli loaded`):
# a `java` first on PATH that adds JAVA_OPTS' -Xlog:class+load option and no other.
mkdir -p "$tmp/jvm" && printf '#!/bin/sh\nlog=""; for o in ${JAVA_OPTS:-}; do case "$o" in -Xlog:class+load*) log="$log $o" ;; esac; done\nexec "%s" $log "$@"\n' \
  "$(command -v java)" > "$tmp/jvm/java" && chmod +x "$tmp/jvm/java" && PATH="$tmp/jvm:$PATH"
fails=0
fail() { echo "FAIL $1"; fails=$((fails + 1)); }
ok() { echo "ok   $1"; }

for t in java javac python3 sha256sum; do
  command -v "$t" > /dev/null || { echo "M3-T3c review: FAIL $t is not on PATH" >&2; exit 1; }
done
achates="$root/bin/achates"
[ -x "$achates" ] || { echo "M3-T3c review: FAIL $achates is missing" >&2; exit 1; }
"$achates" --version > /dev/null || { echo "M3-T3c review: FAIL bin/achates does not run" >&2; exit 1; }
export ACHATES_NO_REBUILD=1   # --version above built it when stale; nothing below may start Gradle beside the gate
expected="$root/tests/fixtures/expected"
irs="$expected/ir"; mans="$expected/manifest"; leans="$expected/lean"
[ -d "$irs" ] && [ -d "$mans" ] && [ -d "$leans" ] || { echo "M3-T3c review: FAIL goldens missing under $expected" >&2; exit 1; }
reserved="$root/frontend/emit/src/main/resources/achates/emit/lean-reserved.txt"
[ -f "$reserved" ] || { echo "M3-T3c review: FAIL the emitter's token list is missing ($reserved)" >&2; exit 1; }
json="$root/docs/notes/ir-spec-check-m3/src/achates/lift/Json.java"
proto="$root/docs/notes/ownership-v1/src/achates/lift/OwnCheck.java"
[ -f "$json" ] && [ -f "$proto" ] || { echo "M3-T3c review: FAIL the kit's Json.java or the prototype's OwnCheck.java is missing" >&2; exit 1; }
javac "${jc[@]}" -nowarn -d "$tmp/tools" "$json" "$proto" "$here"/tools/*.java > "$tmp/javac.txt" 2>&1 \
  || { echo "M3-T3c review: FAIL the tools do not compile:" >&2; cat "$tmp/javac.txt" >&2; exit 1; }
# wdir: the writer's texts the judge reads (check 2, "The block bound"); a plant of check 4 names its own directory
judge() { java "${jvm[@]}" "${pick[@]}" -Dreserved="$reserved" -Dwriter="${wdir:-$tmp/writer}" -cp "$tmp/tools" achates.lift.Manifests3c "$@"; }

echo "== 1. every IR golden has its manifest and the other way round; each digest is sha256sum of the document"
# The pairs by name over the whole tree (no document read); the digests of every manifest with --deep, in the gate of the GATE_DOCS that
# tools/pick.py's rule picks (the header, "The gate's rule"), in one python3 process (hashlib: the SHA-256 of the file's bytes, as sha256sum).
pairs=0; bad=0; docpairs=0
while IFS= read -r m; do
  pairs=$((pairs + 1))
  rel="${m#"$mans/"}"; stem="${rel%.manifest.json}"
  ir="$irs/$stem.ir.json"
  [ -f "$ir" ] || { fail "manifest $rel has no IR document"; bad=$((bad + 1)); continue; }
  case "$stem" in
    document/*)   # M6-G4 (fixture-format.md section 15): a document fixture's records are an IR and a manifest golden, and no Lean golden
      docpairs=$((docpairs + 1))
      [ -f "$root/tests/fixtures/${stem#document/}.ir" ] || { fail "manifest $rel: no document fixture tests/fixtures/${stem#document/}.ir"; bad=$((bad + 1)); }
      [ ! -e "$leans/$stem" ] || { fail "manifest $rel: a Lean golden $leans/$stem for a document fixture (section 15: a file at its path is stale)"; bad=$((bad + 1)); } ;;
    *) [ -f "$leans/$stem/Funs.lean" ] || { fail "manifest $rel has no Lean golden"; bad=$((bad + 1)); } ;;
  esac
done < <(find "$mans" -name '*.manifest.json' | sort)
while IFS= read -r ir; do
  rel="${ir#"$irs/"}"; stem="${rel%.ir.json}"
  [ -f "$mans/$stem.manifest.json" ] || { fail "IR golden $rel has no manifest"; bad=$((bad + 1)); }
done < <(find "$irs" -name '*.ir.json' | sort)
if [ "$deep" = 1 ]; then ndig="$pairs"; else ndig="$(( pairs < GATE_DOCS ? pairs : GATE_DOCS ))"; fi
find "$mans" -name '*.manifest.json' | sed -e "s#^$mans/##" -e 's#\.manifest\.json$##' | sort \
  | python3 "$here/tools/pick.py" "M3-T3c:digest:" "$ndig" --digests "$irs" "$mans" > "$tmp/digests.txt" 2>&1
grep '^FAIL ' "$tmp/digests.txt"; bad=$((bad + $(grep -c '^FAIL ' "$tmp/digests.txt")))
grep -qx "digests $ndig checked, 0 failed" "$tmp/digests.txt" || { tail -1 "$tmp/digests.txt"; fail "the digests: wanted 'digests $ndig checked, 0 failed'"; bad=$((bad + 1)); }
[ "$pairs" -ge 532 ] || fail "only $pairs manifest goldens (wanted at least 532)"
[ "$docpairs" -ge 8 ] || fail "only $docpairs manifest goldens of document fixtures (wanted at least 8: M6-G4's)"
[ "$bad" = 0 ] && ok "$pairs manifests, each with its IR document and Lean golden ($docpairs of document fixtures with their .ir and no Lean golden, section 15), each digest the SHA-256 of the document's bytes ($([ "$ndig" = "$pairs" ] && echo "every digest" || echo "the digests of the $ndig the gate's rule picks"))"

echo "== 2. every manifest written again from its IR golden and the text (tools/Manifests3c.java)"
# The block bound (C2-T1x reviewer step; docs/ownership.md section 7, FIXPOINT_BLOCK). The bound's measures are of a block's functions
# as the emitter writes them, and a refused block is written nowhere: the writer writes it. The writer is the install with two classes
# in front of it, compiled here from the checkout's sources with one line changed in each (review/C2-T1w's tools/plant.py and its two
# edits): the checker without the refusal, the emitter without its comparison of a block with the checker's allowance. For every
# manifest the judge reads that carries the code (the gate's pick, or every one with --deep) and for the documents of check 4's plants,
# the writer's `check` and `lean` write the document's model, and the judge counts its blocks itself (Manifests3c.blocksOf). No count
# of the checker is read, and the judge fails a manifest with the code and no writer's text.
lib="$root/frontend/cli/build/install/achates/lib"
BOUND_PLANTS="ecj/java/ownership/MutualBoundWidePast kotlinc/kotlin/ownership/MutualBoundWidePast javac/java/ownership/MutualBoundCheckedArrPast javac/java/ownership/MutualBoundExprsOnePast"
find "$mans" -name '*.manifest.json' | sed -e "s#^$mans/##" | sort | python3 "$here/tools/pick.py" "M3-T3c:manifests:" "$ndig" \
  | (cd "$mans" && xargs -r -d '\n' grep -lF '{"code":"FIXPOINT_BLOCK"') | sed -e 's#\.manifest\.json$##' | sort > "$tmp/writer-judged.txt"
wjudged="$(wc -l < "$tmp/writer-judged.txt")"
{ cat "$tmp/writer-judged.txt"; for s in $BOUND_PLANTS; do [ -f "$mans/$s.manifest.json" ] && echo "$s"; done; } | sort -u > "$tmp/writer-stems.txt"
mkdir -p "$tmp/writer"
if [ -s "$tmp/writer-stems.txt" ]; then
  own=frontend/own/src/main/java/achates/own; emit=frontend/emit/src/main/java/achates/emit
  if JAVA_TOOL_OPTIONS="${jvm[*]}" python3 "$root/tests/fixtures/review/C2-T1w/tools/plant.py" "$root" "$lib" "$tmp/writer-classes" \
      "$own/OwnChecker.java::if (block.within()) continue;::if (true) continue;" \
      "$emit/BlockCounts.java::FixpointCheck.Block expected = allowances.get(first);::if (true) return; FixpointCheck.Block expected = allowances.get(first);" 2> "$tmp/writer-plant.err"; then
    while IFS= read -r stem; do
      d="$tmp/writer-run/$stem"; mkdir -p "$d" "$tmp/writer/$stem"
      java "${jvm[@]}" -cp "$tmp/writer-classes/cls:$lib/*" achates.cli.Main check --out "$d/mf.json" "$irs/$stem.ir.json" > "$d/check.out" 2>&1 \
        && java "${jvm[@]}" -cp "$tmp/writer-classes/cls:$lib/*" achates.cli.Main lean --lean-dir "$root/lean" --manifest "$d/mf.json" --out "$d/pkg" "$irs/$stem.ir.json" > "$d/lean.out" 2>&1 \
        && cp "$d/pkg/Funs.lean" "$tmp/writer/$stem/Funs.lean" \
        || fail "the writer's text of $stem was not written: $(tail -1 "$d/lean.out" 2> /dev/null | cut -c1-160) $(tail -1 "$d/check.out" 2> /dev/null | cut -c1-160)"
    done < "$tmp/writer-stems.txt"
  else
    grep -v '^Picked up ' "$tmp/writer-plant.err" | head -3
    fail "the writer was not made: an edit of review/C2-T1w's two no longer applies to the checker's or the emitter's source, or does not compile"
  fi
fi
judge "$irs" "$mans" "$leans" > "$tmp/judge.txt" 2>&1; rc=$?
# the bound's own line: the writer's texts read are those of the manifests with the code among the ones judged, each with a block
# above the bound by the judge's count; with --deep at least the 45 documents, 45 blocks and 276 entries of this step
bline="$(grep '^blocks: ' "$tmp/judge.txt" | tail -1)"
bn="$(sed -n 's/^blocks: \([0-9]*\) mutual commands .*/\1/p' <<<"$bline")"
ba="$(sed -n 's/^blocks: .*), \([0-9]*\) above the bound in .*/\1/p' <<<"$bline")"
bw="$(sed -n 's/^blocks: .* above the bound in \([0-9]*\) writer.s texts, .*/\1/p' <<<"$bline")"
br="$(sed -n 's/^blocks: .* writer.s texts, \([0-9]*\) entries REJECTED with FIXPOINT_BLOCK by the count$/\1/p' <<<"$bline")"
if [ -n "$bn" ] && [ -n "$ba" ] && [ -n "$br" ] && [ "$bw" = "$wjudged" ] && [ "$ba" -ge "$wjudged" ] && [ "$br" -ge "$ba" ] && [ "$bn" -gt "$ba" ] \
   && { [ "$deep" = 0 ] || { [ "$bw" -ge 45 ] && [ "$ba" -ge 45 ] && [ "$br" -ge 276 ]; }; }; then
  ok "the block bound: $bn mutual commands counted from the emitter's text, $ba above the bound in the writer's texts of the $bw manifests with FIXPOINT_BLOCK among those judged, $br entries REJECTED with the code by the count"
else
  fail "the block bound: '$bline' (wanted the writer's texts of the $wjudged manifests with FIXPOINT_BLOCK among those judged, at least one block above the bound in each$([ "$deep" = 1 ] && echo ", at least 45 texts, 45 blocks and 276 entries"))"
fi
summary="$(tail -1 "$tmp/judge.txt")"
docs="$(sed -n 's/^\([0-9]*\) documents, .*/\1/p' <<<"$summary")"
entries="$(sed -n 's/^[0-9]* documents, \([0-9]*\) entries .*/\1/p' <<<"$summary")"
if [ "$deep" = 1 ]; then
  if [ "$rc" = 0 ] && [ -n "$docs" ] && [ "$docs" -ge 532 ] && [ -n "$entries" ] && [ "$entries" -ge 4150 ] && [[ "$summary" == *", 0 failures, 0 documents without a manifest" ]]; then
    ok "the text gives every manifest golden byte for byte ($summary)"
  else
    grep -v '^ok ' "$tmp/judge.txt" | head -12
    fail "the manifests against the text: exit $rc, '$summary' (wanted at least 532 documents, 4150 entries, 0 failures)"
  fi
else   # the gate's rule: the listing holds at least the 532 of this review, and the judge judged the count the rule picks
  if [ "$rc" = 0 ] && grep -qxF "manifests listed $pairs, picked $ndig by the gate's rule" "$tmp/judge.txt" && [ "$pairs" -ge 532 ] && [ "$docs" = "$ndig" ] \
     && [[ "$summary" == *", 0 failures, 0 documents without a manifest" ]]; then
    ok "the text gives the $ndig manifest goldens the gate's rule picks byte for byte, of $pairs ($summary)"
  else
    grep -v '^ok ' "$tmp/judge.txt" | head -12
    fail "the manifests against the text: exit $rc, '$(grep '^manifests listed ' "$tmp/judge.txt")', '$summary' (wanted 'manifests listed $pairs, picked $ndig', at least 532 listed, $ndig documents, 0 failures)"
  fi
fi

echo "== 3. every fixture header against its manifests (tools/headers.py; the harness's reading where the fixture is built)"
listing=()
if "$achates" fixtures list --json > "$tmp/list.json" 2> "$tmp/list.err"; then listing=(--list "$tmp/list.json")
else echo "   (achates fixtures list --json failed: $(tail -1 "$tmp/list.err"); the harness cross-check is skipped)"; fi
python3 "$here/tools/headers.py" "$root" "$mans" "${listing[@]}" --min-entries 4078 > "$tmp/headers.txt" 2>&1; rc=$?
summary="$(grep '^headers: ' "$tmp/headers.txt" | tail -1)"
if [ "$rc" = 0 ] && [[ "$summary" == *" 0 failures" ]]; then ok "no header contradicts an entry ($summary)"
else grep -v '^ok ' "$tmp/headers.txt" | head -12; fail "headers against the manifests: exit $rc, '$summary'"; fi

echo "== 4. power: planted faults in copies of manifests and in a header's verdict are reported"
P="$tmp/plants/manifest"
plant() {   # plant <name> <golden rel> <sed script>: a copy of the golden with one change, under the same relative path
  local name="$1" rel="$2" script="$3"
  mkdir -p "$P/$(dirname "$rel")"
  cp "$mans/$rel" "$P/$rel"
  local before; before="$(cksum < "$P/$rel")"
  sed -i "$script" "$P/$rel"
  [ "$before" != "$(cksum < "$P/$rel")" ] || fail "could not plant '$name' in $rel: the pattern is gone"
  plants="$plants $name=${rel%.manifest.json}"
}
plants=""
plant assumes-word-dropped  javac/java/spec/Arith.manifest.json         '0,/"assumes": \["clinit_ok","no_stack_overflow","no_oom"\]/s//"assumes": ["clinit_ok","no_stack_overflow"]/'
plant hazard-dropped        javac/java/spec/CallChain.manifest.json     '0,/"hazards": \["division"\]/s//"hazards": []/'
plant callee-dropped        javac/review/M1-S1/Mixed.manifest.json      '0,/"callees": \["review.Helper#twice(I)I"\]/s//"callees": []/'
plant updated-unlike-writes javac/java/spec/ArithNested.manifest.json   '0,/"updated":\[\]}/s//"updated":["a"]}/'
plant reason-line-changed   javac/review/M2-T1e/Nestmate.manifest.json  '0,/"line":[0-9]*}/s//"line":9999}/'
plant compact-form-broken   javac/java/spec/BoolBranch.manifest.json    '0,/{"kind":"value","updated":\[\]}/s//{"kind": "value","updated":[]}/'
plant lean-name-changed     ecj/java/spec/Arith.manifest.json           '0,/"lean": "spec.Arith.add"/s//"lean": "spec.Arith.add_"/'
plant status-flipped        ecj/java/spec/ArithNested.manifest.json     '0,/"status": "ACCEPTED"/s//"status": "REJECTED"/'
plant digest-changed        ecj/java/spec/BoolBranch.manifest.json      '0,/"ir_sha256": "[0-9a-f]/s//"ir_sha256": "x/'
plant read-invented         ecj/java/spec/CallChain.manifest.json       '0,/"reads": \[\]/s//"reads": ["a"]/'
# M4-T2a step 5 (A9): documents that mix the two readings. RefArgument's one entry of M3 (plain(I)I) is still the prototype's, and
# RefJoin's entry of M4 useThing, taken from the golden as it stands, cannot be dropped from it.
plant m3-entry-in-m4-document javac/review/M2-T1e/RefArgument.manifest.json '0,/"hazards": \[\]/s//"hazards": ["shift"]/'
plant m4-entry-dropped      javac/review/M2-T1e/RefJoin.manifest.json   '/"id": "review.RefJoin#useThing(Lreview\/RefJoin\$Thing;)V"/,/^    }/d'
# M5-T2c reviewer step (docs/ownership.md 5.2): an external of a transitive lifted callee dropped (viaVia calls Math.max through viaJdk),
# and a JDK model listed among the lifted callees (usesMaxOf calls Math.max)
plant external-dropped      javac/review/M2-T1a/Calls2.manifest.json    '/"id": "review.Calls2#viaVia(I)I"/,/^    }/s/"externals": \["java.lang.Math#max(II)I"\]/"externals": []/'
plant jdk-as-callee         kotlinc/review/M2-T2b/Nops.manifest.json    '/"id": "review.NopsKt#usesMaxOf(II)I"/,/^    }/s/"callees": \[\]/"callees": ["java.lang.Math#max(II)I"]/'
# M6-G4 (section 15): a document has no Lean golden, so the lean member of its accepted entries is the plain-name rule's, for an entry the
# prototype writes (DocStaticRefused#plain) and for one taken as it stands (DocStaticRead#readDirect, a reader of a static: m4Ids)
plant document-lean-changed document/java/document/DocStaticRefused.manifest.json '0,/"lean": "document.DocStaticRefused.plain"/s//"lean": "document.DocStaticRefused.plain_"/'
plant document-m4-lean-changed document/java/document/DocStaticRead.manifest.json '0,/"lean": "document.DocStaticRead.readDirect"/s//"lean": "document.DocStaticRead.readDirect_"/'
# M6-F1b reviewer step (docs/ownership.md 5.3 and 5.2): an M6 row's id dropped from a direct caller's externals (andL calls
# ULong.constructor-impl), the admitted row of a row's fixed E3 body closure dropped (Integer.divideUnsigned reaches toUnsignedLong),
# and a closure edge that is no row listed (Long.compareUnsigned reaches Long.compare(JJ)I)
plant m6-external-dropped   kotlinc/kotlin/tricky/KtUnsignedShift.manifest.json '0,/"externals": \["kotlin.ULong#constructor-impl(J)J"\]/s//"externals": []/'
plant m6-closure-dropped    javac/java/spec/JdkUnsignedInt.manifest.json '0,/"externals": \["java.lang.Integer#divideUnsigned(II)I","java.lang.Integer#toUnsignedLong(I)J"\]/s//"externals": ["java.lang.Integer#divideUnsigned(II)I"]/'
plant m6-closure-invented   ecj/java/spec/JdkUnsignedLong.manifest.json '0,/"externals": \["java.lang.Long#compareUnsigned(JJ)I"\]/s//"externals": ["java.lang.Long#compare(JJ)I","java.lang.Long#compareUnsigned(JJ)I"]/'
# C2-T1x reviewer step (docs/ownership.md section 7, the block bound): a count of a refused block changed in an entry the reading writes
# (WidePast's f0, ecj) and in one taken as it stands (CheckedArrPast's a: its arrays make it M4's); the callee a caller's
# UNKNOWN_EXTERNAL names changed (WidePast's entry, kotlinc); a caller's own reason turned into the code (ExprsOnePast's entry, which
# has no function in the block)
plant block-count-changed   ecj/java/ownership/MutualBoundWidePast.manifest.json '0,/, N=4800, /s//, N=4801, /'
plant block-caller-changed  kotlinc/kotlin/ownership/MutualBoundWidePast.manifest.json '0,/{"code":"UNKNOWN_EXTERNAL","detail":"ownership.MutualBoundWidePastKt#f0(/s//{"code":"UNKNOWN_EXTERNAL","detail":"ownership.MutualBoundWidePastKt#f1(/'
plant m4-block-count-changed javac/java/ownership/MutualBoundCheckedArrPast.manifest.json '0,/{"code":"FIXPOINT_BLOCK","detail":"ownership.MutualBoundCheckedArrPast.a: n=2, R=2, /s//{"code":"FIXPOINT_BLOCK","detail":"ownership.MutualBoundCheckedArrPast.a: n=2, R=3, /'
plant m4-block-invented     javac/java/ownership/MutualBoundExprsOnePast.manifest.json '0,/{"code":"UNKNOWN_EXTERNAL","detail":\("[^"]*"\),"line":[0-9]*}/s//{"code":"FIXPOINT_BLOCK","detail":\1}/'
judge "$irs" "$P" "$leans" --partial > "$tmp/plants.txt" 2>&1; rc=$?
[ "$rc" != 0 ] || fail "the judge exits 0 on the twenty-three planted manifests"
for p in $plants; do
  name="${p%%=*}"; stem="${p#*=}"
  if grep -q "^FAIL $stem: " "$tmp/plants.txt"; then line="$(grep "^FAIL $stem: " "$tmp/plants.txt" | head -1)"; line="${line#"FAIL $stem: "}"; ok "planted '$name' in $stem: reported (${line:0:110}...)"
  else fail "planted '$name' in $stem: not reported"; fi
done
n="$(grep -c '^FAIL ' "$tmp/plants.txt")"; [ "$n" = 23 ] || fail "the judge reports $n planted documents (wanted 23)"
# C2-T1x reviewer step: the verdict is the count's, of the text. Three documents in one tree, judged twice. Control: the goldens' own
# texts and the writer's. Plant: (a) ExprsOnePast with no writer's text (a manifest with the code and no text of its block fails);
# (b) WidePast with a writer's text whose `mutual` and `end` lines are gone, so no block is left to count and the reading accepts
# the ring's methods; (c) WideAt, whose golden accepts a block within the bound, with a Lean text in which every function of the
# block has its call step twice: the block is above the bound by the count, so the reading refuses its methods.
ba_=javac/java/ownership/MutualBoundExprsOnePast; bb_=ecj/java/ownership/MutualBoundWidePast; bc_=ecj/java/ownership/MutualBoundWideAt
B="$tmp/bound"
for s in "$ba_" "$bb_" "$bc_"; do
  mkdir -p "$B/manifest/$(dirname "$s")" "$B/lean/$s"; cp "$mans/$s.manifest.json" "$B/manifest/$s.manifest.json"; cp "$leans/$s/Funs.lean" "$B/lean/$s/Funs.lean"
done
mkdir -p "$B/writer/$bb_"
sed -e '/^mutual$/d' -e '/^end$/d' "$tmp/writer/$bb_/Funs.lean" > "$B/writer/$bb_/Funs.lean" 2> /dev/null
cmp -s "$B/writer/$bb_/Funs.lean" "$tmp/writer/$bb_/Funs.lean" && fail "could not cut the block of the writer's text of $bb_: the pattern is gone"
sed -i '/^    let t1 ← ownership\.MutualBoundWideAt\.f[0-9]* /p' "$B/lean/$bc_/Funs.lean"
cmp -s "$B/lean/$bc_/Funs.lean" "$leans/$bc_/Funs.lean" && fail "could not repeat the call steps of $bc_'s block: the pattern is gone"
judge "$irs" "$B/manifest" "$leans" --partial > "$tmp/bound-control.txt" 2>&1; crc=$?
wdir="$B/writer" judge "$irs" "$B/manifest" "$B/lean" --partial > "$tmp/bound-plant.txt" 2>&1; rc=$?
if [ "$crc" = 0 ] && [ "$(grep -c '^ok ' "$tmp/bound-control.txt")" = 3 ] && [ "$rc" != 0 ] && [ "$(grep -c '^FAIL ' "$tmp/bound-plant.txt")" = 3 ] \
   && grep -qF "FAIL $ba_: the golden has FIXPOINT_BLOCK and no writer's text was given" "$tmp/bound-plant.txt" \
   && grep -q "^FAIL $bb_: line [0-9]*: the text gives .\"lean\": .*the golden has .\"status\": \"REJECTED\"" "$tmp/bound-plant.txt" \
   && grep -q "^FAIL $bc_: line [0-9]*: the text gives .\"status\": \"REJECTED\".*the golden has .\"lean\": " "$tmp/bound-plant.txt"; then
  ok "the block bound's verdict is the count's: a manifest with FIXPOINT_BLOCK and no writer's text, a writer's text with its block cut (the reading accepts the methods) and an accepted block made larger than the bound (the reading refuses them) are each reported; the three documents pass with their own texts"
else grep -h '^FAIL ' "$tmp/bound-control.txt" "$tmp/bound-plant.txt" | cut -c1-220 | head -6; fail "the block bound's plants: control exit $crc, plant exit $rc (wanted 0 with 3 documents, then 3 reports: no writer's text, the reading accepts, the reading refuses)"; fi
# M6-G4 (section 15): a Lean golden at a document fixture's path is stale; the same manifest with no Lean golden passes
dl=document/java/document/DocStaticRead
for v in control plant; do mkdir -p "$tmp/doclean-$v/manifest/$(dirname "$dl")" "$tmp/doclean-$v/lean"; cp "$mans/$dl.manifest.json" "$tmp/doclean-$v/manifest/$dl.manifest.json"; done
mkdir -p "$tmp/doclean-plant/lean/$dl" && cp "$leans/javac/java/spec/Arith/Funs.lean" "$tmp/doclean-plant/lean/$dl/Funs.lean"
judge "$irs" "$tmp/doclean-control/manifest" "$tmp/doclean-control/lean" --partial > "$tmp/doclean-control.txt" 2>&1; crc=$?
judge "$irs" "$tmp/doclean-plant/manifest" "$tmp/doclean-plant/lean" --partial > "$tmp/doclean-plant.txt" 2>&1; rc=$?
if [ "$crc" = 0 ] && [ "$rc" != 0 ] && grep -qF "for a document fixture (fixture-format.md section 15: none; a file at its path is stale)" "$tmp/doclean-plant.txt"; then
  ok "a Lean golden planted at a document fixture's path ($dl) is reported; the document with none passes"
else head -3 "$tmp/doclean-control.txt" "$tmp/doclean-plant.txt"; fail "a Lean golden at $dl: control exit $crc, plant exit $rc (wanted 0, then a report of a Lean golden for a document fixture)"; fi
# docs/naming.md "Overloads": `r.O#f([IJ)V` is `r.O.«f_[IJ_V»`; a manifest and a Funs.lean that both write the component bare must be
# reported by the naming rule alone (the two agree, so the bytes do), against an unplanted control (M4-T2a step 5). NamesOverloadVoid's
# golden is written by M4-T2a's activation; before it the plant waits.
nov=javac/java/spec/NamesOverloadVoid
if [ -f "$mans/$nov.manifest.json" ]; then
  for v in control plant; do
    mkdir -p "$tmp/name-$v/manifest/$(dirname "$nov")" "$tmp/name-$v/lean/$nov"
    cp "$mans/$nov.manifest.json" "$tmp/name-$v/manifest/$nov.manifest.json"; cp "$leans/$nov/Funs.lean" "$tmp/name-$v/lean/$nov/Funs.lean"
  done
  sed -i 's/^      "lean": "spec\.NamesOverloadVoid\.«clear_\[I_V»",$/      "lean": "spec.NamesOverloadVoid.clear_[I_V",/' "$tmp/name-plant/manifest/$nov.manifest.json"
  sed -i 's/^def spec\.NamesOverloadVoid\.«clear_\[I_V» /def spec.NamesOverloadVoid.clear_[I_V /' "$tmp/name-plant/lean/$nov/Funs.lean"
  cmp -s "$tmp/name-plant/manifest/$nov.manifest.json" "$mans/$nov.manifest.json" || cmp -s "$tmp/name-plant/lean/$nov/Funs.lean" "$leans/$nov/Funs.lean" \
    && fail "could not plant the bare name spec.NamesOverloadVoid.clear_[I_V: the pattern is gone"
  judge "$irs" "$tmp/name-control/manifest" "$tmp/name-control/lean" --partial > "$tmp/name-control.txt" 2>&1; crc=$?
  judge "$irs" "$tmp/name-plant/manifest" "$tmp/name-plant/lean" --partial > "$tmp/name-plant.txt" 2>&1; rc=$?
  if [ "$crc" = 0 ] && [ "$rc" != 0 ] && grep -qF "docs/naming.md gives spec.NamesOverloadVoid.«clear_[I_V» for a plain name" "$tmp/name-plant.txt"; then
    ok "a bare array-overload name (spec.NamesOverloadVoid.clear_[I_V in the manifest and in Funs.lean) is reported by the naming rule; the control passes"
  else head -3 "$tmp/name-control.txt" "$tmp/name-plant.txt"; fail "the bare array-overload name: control exit $crc, plant exit $rc (wanted 0, then a report naming «clear_[I_V»)"; fi
else echo "   (the bare array-overload name plant waits for the golden $nov: M4-T2a's activation)"; fi
python3 "$here/tools/headers.py" "$root" "$mans" --flip java/spec/Arith > "$tmp/flip.txt" 2>&1; rc=$?
if [ "$rc" != 0 ] && grep -q '^FAIL tests/fixtures/java/spec/Arith.java (javac): .*verdict REJECT, status ACCEPTED' "$tmp/flip.txt"; then ok "a flipped header verdict (Arith.java) is reported as a contradiction"
else grep -v '^ok ' "$tmp/flip.txt" | head -5; fail "a flipped header verdict is not reported (exit $rc)"; fi
python3 "$here/tools/headers.py" "$root" "$mans" --flip java/document/DocStaticRead > "$tmp/flip-doc.txt" 2>&1; rc=$?
if [ "$rc" != 0 ] && grep -q '^FAIL tests/fixtures/java/document/DocStaticRead.ir (document): .*verdict REJECT, status ACCEPTED' "$tmp/flip-doc.txt"; then ok "a flipped verdict in a document fixture's header (DocStaticRead.ir, M6-G4) is reported as a contradiction"
else grep -v '^ok ' "$tmp/flip-doc.txt" | head -5; fail "a flipped verdict in DocStaticRead.ir's header is not reported (exit $rc)"; fi
# docs/fixture-format.md section 8: `Class` in a selector is a simple name in the file's package; a listing's package is its first
# .class's (section 12). A scratch listing whose second part selects Box#<init>(I)V of review.Box: with the verdict the entry has,
# both parts are judged and no selector is unmatched; with the other verdict, a contradiction (M4-T2a step 5, A10).
for v in ACCEPT REJECT; do
  a="$tmp/asm-$v"; mkdir -p "$a/tests/fixtures/review/P" "$a/m/assembler/review/P"
  printf '%s\n' '// achates-fixture' '// source: review' '// feature: Pk' '// compilers: assembler' '// milestone: M4' '// verdict: ACCEPT' \
    '// evidence: diff+monitor' '// method: run(I)I' '// method: Box#<init>(I)V' "// verdict: $v" '' '.class final review/Pk 61' \
    '.method public static run (I)I' '  iload_0' '  ireturn' '.end' '.class final review/Box 61' > "$a/tests/fixtures/review/P/Pk.asm"
  [ "$v" = REJECT ] && sed -i 's|^// verdict: REJECT$|// verdict: REJECT\n// reason: ALIAS_STORE|' "$a/tests/fixtures/review/P/Pk.asm"
  e='"lean":"x","status":"ACCEPTED","reads":[],"writes":[],"returns":{"kind":"value","updated":[]},"assumes":[],"externals":[],"callees":[],"hazards":[]'
  printf '{"methods":[{"id":"review.Pk#run(I)I",%s},{"id":"review.Box#<init>(I)V",%s}]}\n' "$e" "$e" > "$a/m/assembler/review/P/Pk.manifest.json"
  python3 "$here/tools/headers.py" "$a" "$a/m" > "$tmp/asm-$v.txt" 2>&1; eval "rc_$v=\$?"
done
if [ "$rc_ACCEPT" = 0 ] && grep -q '^headers: 1 documents, 2 entries judged .*, 0 selectors matching no entry, ' "$tmp/asm-ACCEPT.txt" && [ "$rc_REJECT" != 0 ] \
  && grep -qF 'FAIL tests/fixtures/review/P/Pk.asm (assembler): review.Box#<init>(I)V (part at line 9): verdict REJECT, status ACCEPTED' "$tmp/asm-REJECT.txt"; then
  ok "a listing's Box#<init>(I)V names review.Box (the package of its first .class): judged, and a verdict against the entry is reported"
else tail -2 "$tmp/asm-ACCEPT.txt" "$tmp/asm-REJECT.txt"; fail "a listing's Box#<init>(I)V: exit $rc_ACCEPT with the entry's verdict, $rc_REJECT with the other (wanted 0 with 2 entries judged, then a contradiction)"; fi

# M5-T1d dry run: the entries of methods that load a static place, and of their callers, are taken as they stand (Manifests3c.m4Ids; the
# M5 readers' are review/M4-T2a's goldens4.py over tools/own5.py there): one dropped from its manifest is still reported, against an unplanted
# control. OwnStaticArrayRead's golden is written by M5-T1d's activation; before it the plant waits.
osr=javac/java/ownership/OwnStaticArrayRead
if [ -f "$mans/$osr.manifest.json" ]; then
  for v in control plant; do mkdir -p "$tmp/m5-$v/$(dirname "$osr")"; cp "$mans/$osr.manifest.json" "$tmp/m5-$v/$osr.manifest.json"; done
  sed -i '/"id": "ownership.OwnStaticArrayRead#sumTo(I)I"/,/^    }/d' "$tmp/m5-plant/$osr.manifest.json"
  cmp -s "$tmp/m5-plant/$osr.manifest.json" "$mans/$osr.manifest.json" && fail "could not drop OwnStaticArrayRead#sumTo from its manifest: the pattern is gone"
  judge "$irs" "$tmp/m5-control" "$leans" --partial > "$tmp/m5-control.txt" 2>&1; crc=$?
  judge "$irs" "$tmp/m5-plant" "$leans" --partial > "$tmp/m5-plant.txt" 2>&1; rc=$?
  if [ "$crc" = 0 ] && [ "$rc" != 0 ] && grep -qF "ownership.OwnStaticArrayRead#sumTo(I)I: a method of M4 (m4Ids) with no entry in the golden" "$tmp/m5-plant.txt"; then
    ok "an entry of a method that loads a static place, dropped from its manifest, is reported; the control passes"
  else head -3 "$tmp/m5-control.txt" "$tmp/m5-plant.txt"; fail "the dropped entry of a static reader: control exit $crc, plant exit $rc (wanted 0, then a report naming OwnStaticArrayRead#sumTo)"; fi
else echo "   (the dropped-entry plant of a static reader waits for the golden $osr: M5-T1d's activation)"; fi

echo "== 5. the CLI on the goldens: achates check writes the golden; achates lean takes only the manifest of its document"
cli() {   # cli <log name> <args...>: runs bin/achates, keeps the log, sets rc
  local name="$1"; shift
  "$achates" "$@" > "$tmp/$name.txt" 2>&1; rc=$?
}
refused() {   # refused <what> <log name> <message fragment> <package dir>: exit 2, the message, and no module written
  if [ "$rc" = 2 ] && grep -qF "$3" "$tmp/$2.txt" && [ ! -f "$4/Funs.lean" ]; then ok "$1: exit 2, '$3', no module written"
  else head -3 "$tmp/$2.txt"; fail "$1: exit $rc (wanted 2 with '$3' and no $4/Funs.lean)"; fi
}
# (a) check on IR goldens equals the manifest goldens
if [ "$deep" = 1 ]; then samples="$(find "$irs" -name '*.ir.json' | sort)"
else samples="$irs/javac/java/spec/Arith.ir.json $irs/javac/review/M1-S1/Mixed.ir.json $irs/ecj/java/spec/CallStatic.ir.json $irs/ecj/java/spec/UnsupTryCatch.ir.json $irs/kotlinc/kotlin/spec/CallStatic.ir.json $irs/assembler/java/spec/NamesPackageWords.ir.json $irs/document/java/document/DocStaticRefused.ir.json"; fi
same=0; differ=0; lsame=0; ldiffer=0; ldoc=0
for ir in $samples; do
  rel="${ir#"$irs/"}"; stem="${rel%.ir.json}"
  [ -f "$ir" ] || { fail "sample $rel is missing"; continue; }
  differ0="$differ"
  cli "check-$same-$differ" check "$ir" --out "$tmp/check/$stem.manifest.json"
  if [ "$rc" = 0 ] && cmp -s "$tmp/check/$stem.manifest.json" "$mans/$stem.manifest.json"; then same=$((same + 1))
  else differ=$((differ + 1)); head -2 "$tmp/check-$same-$differ.txt"; fail "achates check on $stem: exit $rc or not the golden"; fi
  # round 2: the manifest golden is taken by `achates lean`, and the module is the Lean golden (the `lean` names are the emitter's)
  cli "lean-$lsame-$ldiffer" lean --manifest "$mans/$stem.manifest.json" "$ir" --out "$tmp/leanpkg/$stem"
  # M12-S3a: kept for "check then lean on Arith" below, when this sample's check gave the manifest golden byte for byte
  if [ "$stem" = javac/java/spec/Arith ] && [ "$differ" = "$differ0" ]; then rt_rc="$rc"; rt_log="$tmp/lean-$lsame-$ldiffer.txt"; fi
  case "$stem" in
    document/*)
      # M12-S4: a document golden (M6-G4, docs/fixture-format.md section 15) has an IR and a manifest golden and no Lean golden: check 1
      # fails on a file at its path, and `fixtures golden` writes and compares none. So the byte comparison below has no second side
      # for these stems (it failed on all eight at --deep, on main too). What `achates lean` wrote is judged from the manifest golden
      # instead (tools/doclean.py): exit 0, the manifest named, the summary's two counts, every ACCEPTED entry's `lean` name a def of
      # the Funs.lean written, and no def that is not an ACCEPTED entry's or a helper under one.
      if [ "$rc" = 0 ] && python3 "$here/tools/doclean.py" "$mans/$stem.manifest.json" "$tmp/leanpkg/$stem/Funs.lean" "$tmp/lean-$lsame-$ldiffer.txt" > "$tmp/doclean.txt" 2>&1; then
        ldoc=$((ldoc + 1)); lsame=$((lsame + 1)); docrun="$stem"; docrun_log="$tmp/lean-$((lsame - 1))-$ldiffer.txt"
      else ldiffer=$((ldiffer + 1)); head -2 "$tmp/lean-$lsame-$ldiffer.txt"; head -3 "$tmp/doclean.txt"
        fail "achates lean --manifest <golden> on $stem (a document golden): exit $rc or the module written is not the manifest's (tools/doclean.py)"; fi ;;
    *)
      if [ "$rc" = 0 ] && cmp -s "$tmp/leanpkg/$stem/Funs.lean" "$leans/$stem/Funs.lean"; then lsame=$((lsame + 1))
      else ldiffer=$((ldiffer + 1)); head -2 "$tmp/lean-$lsame-$ldiffer.txt"; fail "achates lean --manifest <golden> on $stem: exit $rc or Funs.lean is not the Lean golden"; fi ;;
  esac
done
[ "$differ" = 0 ] && ok "achates check on $same IR golden(s) gives the manifest golden byte for byte (the --out directory is made)"
[ "$ldiffer" = 0 ] && ok "achates lean with the manifest golden on $lsame IR golden(s): $((lsame - ldoc)) give the Lean golden byte for byte (every accepted entry's lean name is the emitter's); $ldoc document golden(s), which have no Lean golden, give a module whose defs are the manifest's ACCEPTED entries"
# M12-S4, power of tools/doclean.py: the module and log of the last document golden judged, against another document's manifest golden
if [ -n "${docrun:-}" ]; then
  otherdoc=document/java/document/DocStaticRead; [ "$docrun" != "$otherdoc" ] || otherdoc=document/java/document/DocStaticRefused
  if python3 "$here/tools/doclean.py" "$mans/$otherdoc.manifest.json" "$tmp/leanpkg/$docrun/Funs.lean" "$docrun_log" > "$tmp/doclean-other.txt" 2>&1; then
    fail "power: tools/doclean.py takes $docrun's module for $otherdoc's manifest"
  elif grep -q 'is not a def of Funs.lean' "$tmp/doclean-other.txt" && grep -q 'is no ACCEPTED entry.s name' "$tmp/doclean-other.txt" && grep -q "the log's summary is not" "$tmp/doclean-other.txt"; then
    ok "power: $docrun's module against $otherdoc's manifest is reported (a name that is no def, a def that is no entry's, the counts)"
  else head -3 "$tmp/doclean-other.txt"; fail "power: tools/doclean.py on another document's manifest does not report the three faults"; fi
else fail "no document golden went through achates lean (wanted at least document/java/document/DocStaticRefused)"; fi
printf '{"schema":"achates-ir/0.1"' > "$tmp/bad.json"
cli check-invalid check "$tmp/bad.json" --out "$tmp/bad.manifest.json"
if [ "$rc" = 1 ] && grep -q 'no manifest is written' "$tmp/check-invalid.txt" && [ ! -f "$tmp/bad.manifest.json" ]; then ok "achates check on an invalid document: exit 1, nothing written"
else head -3 "$tmp/check-invalid.txt"; fail "achates check on an invalid document: exit $rc (wanted 1 and no file)"; fi
cli check-missing check "$tmp/none.json" --out "$tmp/none.manifest.json"
[ "$rc" = 2 ] && ok "achates check on a missing document: exit 2" || fail "achates check on a missing document: exit $rc (wanted 2)"
# (b) lean and the manifest
ir="$irs/javac/java/spec/Arith.ir.json"; man="$mans/javac/java/spec/Arith.manifest.json"; other="$mans/ecj/java/spec/Arith.manifest.json"
cli lean-none lean "$ir" --out "$tmp/pkg-none"
if [ "$rc" = 2 ] && grep -q 'Missing required option' "$tmp/lean-none.txt" && grep -q -- '--manifest' "$tmp/lean-none.txt" && [ ! -d "$tmp/pkg-none" ]; then ok "achates lean without --manifest: a usage error, nothing written"
else head -3 "$tmp/lean-none.txt"; fail "achates lean without --manifest: exit $rc (wanted 2, 'Missing required option', no package)"; fi
cli lean-other lean --manifest "$other" "$ir" --out "$tmp/pkg-other"
refused "the manifest of the same fixture under ECJ (the same ids, other bytes)" lean-other "written for another document" "$tmp/pkg-other"
cp "$ir" "$tmp/ir-byte.json"; printf '\n' >> "$tmp/ir-byte.json"
cli lean-byte lean --manifest "$man" "$tmp/ir-byte.json" --out "$tmp/pkg-byte"
refused "a document that gained one byte after extraction" lean-byte "written for another document" "$tmp/pkg-byte"
python3 -c 'import json,sys; json.dump(json.load(open(sys.argv[1])), open(sys.argv[2], "w"), indent=1)' "$ir" "$tmp/ir-fmt.json"
cmp -s "$ir" "$tmp/ir-fmt.json" && fail "the reformatted document has the bytes of the golden"
cli lean-fmt lean --manifest "$man" "$tmp/ir-fmt.json" --out "$tmp/pkg-fmt"
refused "a reformatted document (the same JSON, other bytes)" lean-fmt "written for another document" "$tmp/pkg-fmt"
edit() {   # edit <out> <python expression on m>: the golden manifest of Arith with one change, as JSON
  python3 -c 'import json,sys; m=json.load(open(sys.argv[1])); exec(sys.argv[3]); json.dump(m, open(sys.argv[2], "w"), indent=2)' "$man" "$tmp/$1" "$2"
}
edit m-rev.json 'm["methods"].reverse()';            cli lean-rev lean --manifest "$tmp/m-rev.json" "$ir" --out "$tmp/pkg-rev"
refused "a manifest with the methods reversed" lean-rev "does not list the methods of the document, in its order" "$tmp/pkg-rev"
edit m-drop.json 'del m["methods"][0]';              cli lean-drop lean --manifest "$tmp/m-drop.json" "$ir" --out "$tmp/pkg-drop"
refused "a manifest with a method dropped" lean-drop "does not list the methods of the document" "$tmp/pkg-drop"
edit m-dup.json 'm["methods"].append(m["methods"][0])'; cli lean-dup lean --manifest "$tmp/m-dup.json" "$ir" --out "$tmp/pkg-dup"
refused "a manifest with a method repeated" lean-dup "does not list the methods of the document" "$tmp/pkg-dup"
edit m-schema.json 'm["schema"]="achates-manifest/0.2"'; cli lean-schema lean --manifest "$tmp/m-schema.json" "$ir" --out "$tmp/pkg-schema"
refused "a manifest with another schema" lean-schema "not a manifest" "$tmp/pkg-schema"
edit m-upper.json 'm["ir_sha256"]=m["ir_sha256"].upper()'; cli lean-upper lean --manifest "$tmp/m-upper.json" "$ir" --out "$tmp/pkg-upper"
refused "a manifest with the digest in upper case (section 8: lower-case digits)" lean-upper "written for another document" "$tmp/pkg-upper"
cli lean-irm lean --manifest "$ir" "$ir" --out "$tmp/pkg-irm"
refused "the IR file given as the manifest" lean-irm "not a manifest" "$tmp/pkg-irm"
printf 'hello\n' > "$tmp/m-text.json"; cli lean-text lean --manifest "$tmp/m-text.json" "$ir" --out "$tmp/pkg-text"
refused "a text that is not JSON" lean-text "not a manifest" "$tmp/pkg-text"
# M12-S3a (P8 of the test review): 5(a) ran this pair on Arith already. Its `check` wrote a manifest that it compared equal, byte for
# byte, to the manifest golden, and its `lean` took that golden: `lean` on the manifest `check` wrote is that run (the same bytes in;
# only the paths differ). When 5(a)'s check on Arith gave the golden, the three assertions read that run: its exit code, its Funs.lean,
# and the one that is new here, `names this document`, from its log. Otherwise the pair runs here as it did.
if [ -n "${rt_log:-}" ]; then rc="$rt_rc"; rt_funs="$tmp/leanpkg/javac/java/spec/Arith/Funs.lean"
else
  cli check-rt check "$ir" --out "$tmp/rt.manifest.json"
  cli lean-rt lean --manifest "$tmp/rt.manifest.json" "$ir" --out "$tmp/pkg-rt"
  rt_log="$tmp/lean-rt.txt"; rt_funs="$tmp/pkg-rt/Funs.lean"
fi
if [ "$rc" = 0 ] && cmp -s "$rt_funs" "$leans/javac/java/spec/Arith/Funs.lean" && grep -q 'names this document' "$rt_log"; then ok "check then lean on Arith: exit 0, Funs.lean is the Lean golden"
else head -3 "$rt_log"; fail "check then lean on Arith: exit $rc or Funs.lean differs from the golden"; fi

echo "== 6. section 8: 'It is the name the emitter writes, and achates lean fails when they differ (M3-T3c)'"
edit m-lean.json 'm["methods"][0]["lean"]="spec.Arith.add_"'
grep -q '"spec.Arith.add_"' "$tmp/m-lean.json" || fail "could not plant the lean name"
cli lean-name lean --manifest "$tmp/m-lean.json" "$ir" --out "$tmp/pkg-name"
if [ "$rc" != 0 ] && [ ! -f "$tmp/pkg-name/Funs.lean" ]; then ok "a manifest whose lean member is another name than the emitter's (spec.Arith.add_ for spec.Arith#add(II)I): refused, no module written"
else head -3 "$tmp/lean-name.txt"; fail "a manifest whose lean member is 'spec.Arith.add_' for spec.Arith#add(II)I: exit $rc, Funs.lean $([ -f "$tmp/pkg-name/Funs.lean" ] && echo written || echo 'not written') (section 8 wants a failure)"; fi
edit m-nolean.json 'del m["methods"][0]["lean"]'
cli lean-noname lean --manifest "$tmp/m-nolean.json" "$ir" --out "$tmp/pkg-noname"
if [ "$rc" != 0 ] && [ ! -f "$tmp/pkg-noname/Funs.lean" ]; then ok "a manifest whose accepted entry has no lean member: refused, no module written"
else head -3 "$tmp/lean-noname.txt"; fail "a manifest whose accepted entry has no lean member: exit $rc, Funs.lean $([ -f "$tmp/pkg-noname/Funs.lean" ] && echo written || echo 'not written') (section 8 wants a failure)"; fi
# round 2 probes of the fix
edit m-nulllean.json 'm["methods"][0]["lean"]=None'
cli lean-nullname lean --manifest "$tmp/m-nulllean.json" "$ir" --out "$tmp/pkg-nullname"
if [ "$rc" != 0 ] && [ ! -f "$tmp/pkg-nullname/Funs.lean" ]; then ok "a manifest whose accepted entry's lean member is null (not a string): refused, no module written"
else head -3 "$tmp/lean-nullname.txt"; fail "a manifest whose accepted entry's lean member is null: exit $rc, Funs.lean $([ -f "$tmp/pkg-nullname/Funs.lean" ] && echo written || echo 'not written') (section 8 wants a failure)"; fi
uir="$irs/javac/java/spec/UnsupClassLiteral.ir.json"; uman="$mans/javac/java/spec/UnsupClassLiteral.manifest.json"
grep -q '"refused"' "$uir" && grep -q '"status": "REJECTED"' "$uman" || fail "UnsupClassLiteral is no longer a document with a lifter-refused method"
python3 -c 'import json,sys; m=json.load(open(sys.argv[1])); e=m["methods"][0]; e["status"]="ACCEPTED"; e["lean"]="spec.UnsupClassLiteral.classHash"; del e["reasons"]; json.dump(m, open(sys.argv[2], "w"), indent=2)' "$uman" "$tmp/m-flipped.json"
cli lean-flipped lean --manifest "$tmp/m-flipped.json" "$uir" --out "$tmp/pkg-flipped"
if [ "$rc" != 0 ] && [ ! -f "$tmp/pkg-flipped/Funs.lean" ]; then ok "a manifest whose lifter-refused method is flipped to ACCEPTED with a lean name (spec.UnsupClassLiteral#classHash(I)I): refused, no module written (the emitter writes no model of it)"
else head -3 "$tmp/lean-flipped.txt"; fail "a manifest whose lifter-refused method is flipped to ACCEPTED with a lean name: exit $rc, Funs.lean $([ -f "$tmp/pkg-flipped/Funs.lean" ] && echo written || echo 'not written') (no model is written for it, so no name can agree)"; fi

echo "M3-T3c review: $fails failed ($([ "$deep" = 1 ] && echo '--deep: every golden through achates check and achates lean, the JVM defaults' || echo 'the gate part: seven goldens (one of a document fixture) through achates check and achates lean, C1 JVMs'))"
if [ "$fails" = 0 ]; then echo "M3-T3c review fixtures: all ok"; else echo "M3-T3c review fixtures: FAILED" >&2; exit 1; fi
