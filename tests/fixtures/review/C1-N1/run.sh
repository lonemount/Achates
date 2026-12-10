#!/usr/bin/env bash
# Reviewer fixtures for C1-N1, with C1-N7 and C1-N8 (plan/M6-tasks.md, "C1's follow-ups in M6"; plan/C1-tasks.md, the three
# stubs). The record is docs/reviews/C1-N1.md. Usage, from anywhere:
#   tests/fixtures/review/C1-N1/run.sh [<repo root>]     (default: the current directory)
# Exit 0 when every run gives the records docs/ir-spec.md gives, or the disagreement that expected/findings.txt pins.
#
# The property: the lifter's records follow L30 and L33 (the receiver of java/lang/Object.<init>()V is `this` when its stack
# entry is the `load this` that `aload 0` pushed, whatever instructions with no stack effect lie between), L19 (d) (decided only
# for a caller that steps 1 to 3 of section 7 do not refuse, the structurer's verdict included) and section 7's order (step 2
# only when step 1, its class and link rows included, found nothing); and nothing that a step-1 row refuses is decided by
# anything but section 7's rows (the analysis and every flow but L38's run after step 1: L12, "The analysis ... runs only at
# step 3").
#
# The runs: tools/Probes1.java writes the classes with the pinned ASM (no class carries a fixture marker), one directory per run
# of `bin/achates extract --compiler=assembler` (the real structurer: liftDocument), each judged by tools/records.py against
# expected/records.txt:
#   n1a, n1b   p/K's constructor with and without a nop between `aload_0` and the call: both lifted, and the two documents equal
#              byte for byte (L21: no case of its list applies to a lifted record without a reason);
#   n1         two nops, `dup; pop`, an int pushed and popped above the receiver: lifted; the receiver through another local
#              (`astore_1; aload_1`): UNKNOWN_EXTERNAL:java.lang.Object#<init>()V (L30, L33);
#   f1-ret, f1-first, f1-paren, f1-field   a constructor whose Object.<init>()V has the receiver `this`, beside an instruction
#              that a step-1 row refuses for its descriptor: `invokestatic q()X` after or before the call, `invokestatic q(I`
#              (no `)`), `getstatic f:X`: UNSUPPORTED_INSN:invokestatic (the row of 2.2) or UNSUPPORTED_INSN:getstatic (L38 does
#              not link it), as main writes them (finding F1, repaired at 6d227ea8: the branch stopped as internal);
#   f1-deep, f1-deepj, f1-dead, f1-max, c-deep   a block of more than 65,536 stack values (32,768 or 65,527 dup2; the
#              control c-deep 65,536) in a constructor that MONITOR (step 1) or dead code (step 2) refuses: MONITOR or
#              UNSUPPORTED_INSN:iconst_0 alone (F1 again: ASM's frame bound stopped the scan as internal);
#   f2-lt, f2-lts, f2-ltg, f2-ltf, f2-ltd, f2-par, f2-d255, c-lt   between `aload_0` and the call, an instruction whose
#              descriptor JVMS 4.3 reads but whose class name 2.2 cannot write (`<`, a space, `)`), or with 255 dimensions:
#              that instruction's row alone, the receiver kept (finding F2: a check by 2.2's names added an UNKNOWN_EXTERNAL
#              at the call); the control c-lt's descriptor 2.2 writes: step 4's UNKNOWN_EXTERNAL for q alone;
#   n7         Probes6's N7 and N7c (IRREDUCIBLE_CFG alone, at 9), and two reducible callers of the same g(Z)I: `iload_1`
#              (UNKNOWN_EXTERNAL by (d)) and `iconst_1` (lifted), with --closure;
#   n8         Probes6's N8b (Link(T) refused by the verifier) and N8c (by the load): UNSUPPORTED_INSN:new alone; a linkable
#              target: step 2's UNSUPPORTED_INSN:iconst_0; a class at major 50 with dead code: the class row's VERIFIER_CHOICE
#              alone; its control at 52: step 2's reason;
#   f3-swap, f3-dupx1, f3-dup2, f3-dupx2   (round 1) a block entered with ints on the stack, `this` loaded in it and moved across
#              them by `swap`, `dup_x1`, `dup2` or `dup_x2` before Object.<init>()V: the receiver is `load this`, lifted (finding F3,
#              repaired at e8d531bd; its pins removed in round 2); f3c their controls, lifted;
#   n7j        (round 1) N7 with an admitted JDK row, java/util/Arrays.fill([BB)V: IRREDUCIBLE_CFG alone on the irreducible
#              callers, (d)'s UNKNOWN_EXTERNAL on the reducible caller whose byte is `iload_1`, the in-range one lifted;
#   rec        (round 1) a record's constructor with and without a nop before java/lang/Record.<init>()V: both lifted;
#   f3w        (round 2, tools/Probes2.java) a long carried in or made in the block, `this` moved by the two-word forms of dup_x2,
#              dup2_x1, dup2_x2 and pop2 and kept under lshl, ladd, lcmp, putfield of a J and a call (JI)J: lifted (--closure);
#   f3k        (round 2) the uninitialized `this` carried in (`load s_i`, L15) beside a fresh `aload_0`, the call taking the carried
#              one after swap, dup_x1, dup2 or dup_x2: UNKNOWN_EXTERNAL at the call;
#   f3h        (round 2) a handler whose exception is the entry carried in: `this` moved across it, EXCEPTION_HANDLER alone; carried
#              on by a goto: EXCEPTION_HANDLER and UNKNOWN_EXTERNAL;
#   f3n        (round 2) two paths joined with an int or the uninitialized `this` on the stack, and `this` carried through two cuts;
#   f3z        (round 2, tools/Fuzz2.java, seed 20261020) 400 random verified constructors over carried ints, longs and `this`, every
#              JVMS form of the nine stack instructions, long arithmetic, calls, putfield, locals and cuts; the records by Fuzz2's
#              own reading of L2, L15, L30 and L33 on entries (not words), written beside the classes and judged with the rest;
#   f4, f4c    (round 2) `aload_0`, Object.<init>()V, then `aload_0; astore_0` (2.3: `this` may be assigned): lifted (finding F4,
#              repaired at 672e7014; its pin removed in round 3); its controls, lifted;
#   f4s        (round 3, tools/Probes3.java, --closure) slot 0 stored before the receiver's load (one path, both, a reload, through
#              slot 1, a carried word, loops, a nested `if`) or at another type between: lifted; `this` or `null` stored between the
#              load and the call (L3, L22): UNKNOWN_EXTERNAL at the call;
#   f4z        (round 3, tools/Fuzz3.java, seed 20261021) 300 random verified constructors with slot 0 written and read, Fuzz3's own
#              reading of L3 on entries;
#   f5, f5c    (round 3) F4's shape under an exception table whose second handler_pc is code_length: step 1's EXCEPTION_HANDLER
#              alone (finding F5, repaired at 4995db19; its pin removed in round 4); its controls;
#   f6, f6c    (round 3) f3h's HSwap with a store of `this` after the main path's call and a second entry over code no path reaches:
#              EXCEPTION_HANDLER alone (finding F6, repaired at 4995db19; its pin removed in round 4); its controls;
#   f7, f7b    (round 4, tools/Probes4.java) `aload_0` and Object.<init>()V that no path reaches, in a constructor whose one store of
#              slot 0 is `aload_0; astore_0` after the live call: in a handler whose one range no path reaches (EXCEPTION_HANDLER
#              alone) and in a block after the live return (step 2's UNSUPPORTED_INSN:aload alone) (finding F7, pinned: the branch
#              adds UNKNOWN_EXTERNAL at the dead call); f7c their controls, with `pop` for the store or a store between the dead load
#              and call;
#   h4, h4t    (round 4) nested handlers, a handler that protects itself, a handler a jump enters too (verified), and tables HotSpot
#              rejects (a second range reversed, empty, empty at code_length, from code_length; a handler the code falls into):
#              EXCEPTION_HANDLER at the first entry's handler_pc alone;
#   f8, f8l, f8t (round 5, tools/Probes5.java) F7's class after its repair, each shape with an `astore 0` (S) and with `pop` (P):
#              Object.<init>()V on an `aload_0` that no path reaches, in a chain or a cycle of dead blocks, a dead handler under another
#              dead handler's range, a handler that only protects itself, two that protect each other, a dead block falling into a
#              handler whose range no path reaches, a store of `this` before the load or in its dead predecessor (f8: step 2's or step
#              1's reason alone); reachable code beside dead code that stores an `int[]` in slot 0 or whose dead range names a jump
#              target with `this` carried in at height 1 or 2, which keeps its proof (f8l); a dead `aload_0` falling into a live
#              handler, one L14 block, with or without a store of `this` between (f8t, rejected by HotSpot: L3's UNKNOWN_EXTERNAL only
#              with the store).
# Then 2. n1a's and n1b's documents equal byte for byte, and 3. seven plants of the judge on copies of the outputs (a reason of (d)
# beside N7's, step 2 beside N8b's, a refused N1 receiver, an extra reason beside f1-ret's, F1's old stop on f1-ret and on f1-deep,
# F2's extra reason on f2-lt; of round 1, a stop on F3's pinned f3-swap, a refused control In0, main's (d) reason beside N7j's on the
# JDK row, main's refusal of the record RecN; of round 2, the pre-repair answer on WDupX2L and on HSwap, a carried `this` kept on
# KSwap and NTwoCuts, one f3z record flipped either way, a stop on f4, a refused f4c control; of round 3, an f4s and an f4z record
# flipped each way, another stop on f5, the pre-repair answer on f6, an extra reason on f5c's HStore and on f6c's HLiveR; of round 4,
# another reason on f7, an extra reason on f7c's DHandc, a lost one on f7c's DBlockBetween, an extra reason on h4's Nest and a stop on h4t; of round 5, the pre-repair answer on f8's EChainS and on f8l's LCatchJump2S,
# a dead predecessor's store counted on f8l's LDeadPredS, a lost reason on f8t's EPrefixBetween and a stop on f8t: each fails).
# C1N1_ACHATES=<command> drives another CLI (README, "Power"). Needs java, javac, python3, bin/achates and the CLI's install. One JVM at
# a time. About 37 CPU s alone on lane T before round 5's three runs.
set -u
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
root="$(cd "${1:-.}" && pwd)"
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT
fails=0
fail() { echo "FAIL $1"; fails=$((fails + 1)); }

for t in java javac python3; do command -v "$t" > /dev/null || { echo "C1-N1 review: FAIL $t is not on PATH" >&2; exit 1; }; done
ach="${C1N1_ACHATES:-$root/bin/achates}"
asm="$(ls "$root"/frontend/cli/build/install/achates/lib/asm-[0-9]*.jar 2>/dev/null | head -1)"
[ -n "$asm" ] || { echo "C1-N1 review: FAIL no asm jar in the CLI's install" >&2; exit 1; }
jvm=(java -XX:TieredStopAtLevel=1 -XX:+UseSerialGC -XX:-UsePerfData -XX:ActiveProcessorCount=1)

javac -nowarn -d "$tmp/cls" -cp "$asm" "$here/tools/Probes1.java" "$here/tools/Probes2.java" "$here/tools/Fuzz2.java" \
  "$here/tools/Probes3.java" "$here/tools/Fuzz3.java" "$here/tools/Probes4.java" "$here/tools/Probes5.java" \
  || { echo "C1-N1 review: FAIL tools/Probes1.java to Probes5.java, Fuzz2.java or Fuzz3.java does not compile" >&2; exit 1; }
"${jvm[@]}" -cp "$tmp/cls:$asm" review.Probes1 "$tmp/in" || { echo "C1-N1 review: FAIL Probes1 did not write the classes, or a class of round 1 does not verify" >&2; exit 1; }
"${jvm[@]}" -cp "$tmp/cls:$asm" review.Probes2 "$tmp/in" || { echo "C1-N1 review: FAIL Probes2 did not write the classes, or one does not verify" >&2; exit 1; }
"${jvm[@]}" -cp "$tmp/cls:$asm" review.Fuzz2 "$tmp/in" 20261020 400 || { echo "C1-N1 review: FAIL Fuzz2 did not write the classes, or one does not verify" >&2; exit 1; }
"${jvm[@]}" -cp "$tmp/cls:$asm" review.Probes3 "$tmp/in" || { echo "C1-N1 review: FAIL Probes3 did not write the classes, or one does not verify" >&2; exit 1; }
"${jvm[@]}" -cp "$tmp/cls:$asm" review.Fuzz3 "$tmp/in" 20261021 300 || { echo "C1-N1 review: FAIL Fuzz3 did not write the classes, or one does not verify" >&2; exit 1; }
"${jvm[@]}" -cp "$tmp/cls:$asm" review.Probes4 "$tmp/in" || { echo "C1-N1 review: FAIL Probes4 did not write the classes, or one does not verify" >&2; exit 1; }
"${jvm[@]}" -cp "$tmp/cls:$asm" review.Probes5 "$tmp/in" || { echo "C1-N1 review: FAIL Probes5 did not write the classes, or one does not verify" >&2; exit 1; }
cat "$here/expected/records.txt" "$tmp/in/f3z.records" "$tmp/in/f4z.records" > "$tmp/records.txt"   # the hand-derived records, Fuzz2's and Fuzz3's oracles

mkdir -p "$tmp/out"
ext() {   # ext <run> <closure: 0 or 1> <entry>...: one extract, its status, output and document under $tmp/out
  local d="$1" c="$2" e args=(); shift 2
  for e in "$@"; do args+=("--entry=$e"); done
  [ "$c" = 0 ] || args+=(--closure)
  "$ach" extract --compiler=assembler --classpath="$tmp/in/$d" --out="$tmp/out/$d.ir.json" "${args[@]}" > "$tmp/out/$d.log" 2>&1
  echo $? > "$tmp/out/$d.rc"
}
ext n1a 0 'p.K#<init>()V'
ext n1b 0 'p.K#<init>()V'
ext n1 0 'p.Nops#<init>()V' 'p.DupPop#<init>()V' 'p.IntAbove#<init>()V' 'p.Alias#<init>()V'
ext f1-ret 0 'p.BadRet#<init>()V'
ext f1-first 0 'p.BadFirst#<init>()V'
ext f1-paren 0 'p.NoParen#<init>()V'
ext f1-field 0 'p.BadField#<init>()V'
ext f1-deep 0 'p.Deep#<init>()V'
ext f1-deepj 0 'p.DeepJ#<init>()V'
ext f1-dead 0 'p.DeadD#<init>()V'
ext f1-max 0 'p.Max#<init>()V'
ext c-deep 0 'p.DeepC#<init>()V'
ext f2-lt 0 'p.Lt#<init>()V'
ext f2-lts 0 'p.Lts#<init>()V'
ext f2-ltg 0 'p.Ltg#<init>()V'
ext f2-ltf 0 'p.Ltf#<init>()V'
ext f2-ltd 0 'p.Ltd#<init>()V'
ext f2-par 0 'p.Par#<init>()V'
ext f2-d255 0 'p.D255#<init>()V'
ext c-lt 0 'p.Ltok#<init>()V'
ext n7 1 'p.N7#f(II)I' 'p.N7c#f(II)I' 'p.R7#f(II)I' 'p.R7c#f(II)I'
ext n8 0 'p.N8b#f(I)I' 'p.N8c#f(I)I' 'p.N8ok#f(I)I' 'p.N8v#f(I)I' 'p.N8w#f(I)I'
ext f3-swap 0 'p.InSwap#<init>()V'
ext f3-dupx1 0 'p.InDupX1#<init>()V'
ext f3-dup2 0 'p.InDup2#<init>()V'
ext f3-dupx2 0 'p.InDupX2#<init>()V'
ext f3c 0 'p.In0#<init>()V' 'p.InPopFirst#<init>()V' 'p.SwapIn#<init>()V' 'p.TwoThis#<init>()V' 'p.Ist0#<init>()V'
ext n7j 0 'p.N7j#f(II)I' 'p.N7jc#f(II)I' 'p.R7j#f(II)I' 'p.R7jc#f(II)I'
ext rec 0 'p.RecN#<init>()V' 'p.RecA#<init>()V'
ext f3w 1 'p.WDupX2L#<init>()V' 'p.WDup2X1#<init>()V' 'p.WDup2X2a#<init>()V' 'p.WDup2X2b#<init>()V' 'p.WDup2X2c#<init>()V' 'p.WPop2#<init>()V' \
  'p.WLshl#<init>()V' 'p.WPutJ#<init>()V' 'p.WLadd#<init>()V' 'p.WLcmp#<init>()V' 'p.WInvoke#<init>()V'
ext f3k 0 'p.KCarried#<init>()V' 'p.KSwap#<init>()V' 'p.KDupX1#<init>()V' 'p.KDup2#<init>()V' 'p.KDupX2#<init>()V'
ext f3h 0 'p.HSwap#<init>()V' 'p.HDupX1#<init>()V' 'p.HCut#<init>()V'
ext f3n 0 'p.NJoin#<init>(I)V' 'p.NJoinThis#<init>(I)V' 'p.NTwoCuts#<init>()V' 'p.NFresh#<init>()V'
mapfile -t zentries < "$tmp/in/f3z.entries"
ext f3z 1 "${zentries[@]}"
ext f4 0 'p.Store0#<init>()V'
ext f4c 1 'p.Store0c#<init>()V' 'p.Store0s#<init>()V'
ext f4s 1 'p.S1Else#<init>(I)V' 'p.S1Path#<init>(I)V' 'p.SArrBetween#<init>([I)V' 'p.SBetween#<init>()V' 'p.SCarried#<init>()V' \
  'p.SCarriedBelow#<init>()V' 'p.SCarriedJoin#<init>(I)V' 'p.SCast#<init>(Lp/SCastD;)V' 'p.SCastSame#<init>(Lp/SCastSame;)V' \
  'p.SDupBetween#<init>()V' 'p.SLongBetween#<init>()V' 'p.SLoop#<init>(I)V' 'p.SLoop0#<init>(I)V' 'p.SMake#<init>()V' 'p.SNested#<init>(II)V' \
  'p.SNestedCall#<init>(I)V' 'p.SNestedOk#<init>(I)V' 'p.SNullAfter#<init>()V' 'p.SNullBetween#<init>()V' 'p.SReload#<init>()V' 'p.SVia#<init>()V' \
  'p.SViaBetween#<init>()V'
mapfile -t yentries < "$tmp/in/f4z.entries"
ext f4z 1 "${yentries[@]}"
ext f5 0 'p.HEnd#<init>()V'
ext f5c 0 'p.HEndc#<init>()V' 'p.HStore#<init>()V'
ext f6 0 'p.HDeadR#<init>()V'
ext f6c 0 'p.HDeadRc#<init>()V' 'p.HLiveR#<init>()V'
ext f7 0 'p.DHand#<init>()V'
ext f7b 0 'p.DBlock#<init>()V'
ext f7c 0 'p.DHandc#<init>()V' 'p.DHandBetween#<init>()V' 'p.DBlockc#<init>()V' 'p.DBlockBetween#<init>()V'
ext h4 0 'p.Nest#<init>()V' 'p.NestSelf#<init>()V' 'p.DRangeJump#<init>(I)V'
ext h4t 0 'p.HRev#<init>()V' 'p.HEmpty#<init>()V' 'p.HEndEnd#<init>()V' 'p.HEndRev#<init>()V' 'p.HFall#<init>()V'
f8=(); f8l=()
for k in S P; do
  for c in EChain ECycle EHandChain ESelf EMutual EPrefixDead EStoreBefore EPredThis; do f8+=("p.$c$k#<init>()V"); done
  for c in LDeadPred LDeadRange LInRange LDeadHandFall LCatchJump LCatchJump2 LHandDeadTail; do f8l+=("p.$c$k#<init>()V"); done
done
ext f8 0 "${f8[@]}"
ext f8l 0 "${f8l[@]}"
ext f8t 0 'p.EPrefixS#<init>()V' 'p.EPrefixP#<init>()V' 'p.EPrefixBetween#<init>()V'

echo "== 1. the records against the text (expected/records.txt; findings in expected/findings.txt)"
python3 -B "$here/tools/records.py" "$tmp/out" "$tmp/records.txt" "$here/expected/findings.txt" || fail "tools/records.py"
echo "== 2. N1: the document with the nop equals the one without it"
if [ -f "$tmp/out/n1a.ir.json" ] && [ -f "$tmp/out/n1b.ir.json" ] && cmp -s "$tmp/out/n1a.ir.json" "$tmp/out/n1b.ir.json"; then
  echo "ok   n1a and n1b: equal bytes"
else
  fail "n1a and n1b: the documents differ or one is missing"
fi

echo "== 3. the judge's plants: copies of the runs' outputs, each changed once"
# M12-S3a (P8 of the test review, docs/notes/m12-s3-test-review.md): a plant changes one run of the control's 50, and the judge reads
# each run from its own three files. Each plant copied all 50 runs' outputs and judged all 50 again; now the copy holds the runs the
# plant's statements read or write (`take`, through doc, put and stop: the run's files from the control, once), and the judge is given
# those runs. The 49 others are the control's bytes, judged in check 1. A plant that takes no run is judged as the control whole,
# which is what its unchanged copy was.
plant() {   # plant <name> <python statements over the copy's directory d>: the judge must fail the copy
  local p="$tmp/plant-$1" runs=()
  mkdir "$p"
  python3 -B -c "import json, os, shutil, sys; d = sys.argv[1]; control = sys.argv[2]; taken = []
def take(r):
    if r not in taken:
        taken.append(r)
        for e in ('.ir.json', '.rc', '.log'):
            if os.path.exists(os.path.join(control, r + e)): shutil.copy(os.path.join(control, r + e), d)
def doc(r): take(r); return json.load(open(os.path.join(d, r + '.ir.json'), encoding='utf-8'))
def put(r, j): take(r); json.dump(j, open(os.path.join(d, r + '.ir.json'), 'w', encoding='utf-8'))
def method(j, i): return next(m for m in j['methods'] if m['id'] == i)
def refuse(r, i, *rs): j = doc(r); method(j, i)['refused'] = [{k: v for k, v in (('code', c), ('detail', dt), ('at', a)) if v is not None} for c, dt, a in rs]; put(r, j)
def lift(r, i): j = doc(r); method(j, i).pop('refused'); put(r, j)
def stop(r, line): take(r); os.path.exists(os.path.join(d, r + '.ir.json')) and os.remove(os.path.join(d, r + '.ir.json')); open(os.path.join(d, r + '.rc'), 'w').write('1\n'); open(os.path.join(d, r + '.log'), 'w').write(line + '\n')
$2
open(d + '.runs', 'w').write(''.join(r + '\n' for r in taken))" "$p" "$tmp/out" || { fail "plant $1 could not be made"; return; }
  mapfile -t runs < "$p.runs"
  if [ "${#runs[@]}" = 0 ]; then p="$tmp/out"; fi
  if python3 -B "$here/tools/records.py" "$p" "$tmp/records.txt" "$here/expected/findings.txt" ${runs[@]+"${runs[@]}"} > "$tmp/plant-$1.txt" 2>&1; then fail "plant $1: the judge gives pass"
  else echo "ok   plant $1: the judge gives fail"; fi
}
plant n7-d-beside "j = doc('n7'); j['methods'][0]['refused'].insert(0, {'code': 'UNKNOWN_EXTERNAL', 'detail': 'p.N7#g(Z)I', 'at': 1}); put('n7', j)"
plant n8-step2-beside "j = doc('n8'); j['methods'][0]['refused'].insert(0, {'code': 'UNSUPPORTED_INSN', 'detail': 'iconst_0', 'at': 2}); put('n8', j)"
plant n1-refused "j = doc('n1'); m = j['methods'][3]; j['methods'][3] = {'id': m['id'], 'compiler': m['compiler'], 'refused': [{'code': 'UNKNOWN_EXTERNAL', 'detail': 'java.lang.Object#<init>()V', 'at': 3}]}; put('n1', j)"
plant f1-extra "j = doc('f1-ret'); j['methods'][0]['refused'].append({'code': 'UNKNOWN_EXTERNAL', 'detail': 'java.lang.Object#<init>()V', 'at': 1}); put('f1-ret', j)"
plant f1-stop "stop('f1-ret', 'java.lang.IllegalStateException: p.BadRet#<init>()V: internal error reading constructor receivers: java.lang.IllegalArgumentException: Invalid descriptor: ()X')"
plant f1-deep-stop "stop('f1-deep', 'java.lang.IllegalStateException: p.Deep#<init>()V: internal error reading constructor receivers: java.lang.IndexOutOfBoundsException: Insufficient maximum stack size.')"
plant f2-extra "j = doc('f2-lt'); j['methods'][0]['refused'].append({'code': 'UNKNOWN_EXTERNAL', 'detail': 'java.lang.Object#<init>()V', 'at': 5}); put('f2-lt', j)"
plant f3-stop "stop('f3-swap', 'java.lang.IllegalStateException: p.InSwap#<init>()V: internal error reading constructor receivers')"
plant f3c-refused "j = doc('f3c'); m = j['methods'][0]; j['methods'][0] = {'id': m['id'], 'compiler': m['compiler'], 'refused': [{'code': 'UNKNOWN_EXTERNAL', 'detail': 'java.lang.Object#<init>()V', 'at': 5}]}; put('f3c', j)"
plant n7j-d-beside "j = doc('n7j'); j['methods'][0]['refused'].insert(0, {'code': 'UNKNOWN_EXTERNAL', 'detail': 'java.util.Arrays#fill([BB)V', 'at': 4}); put('n7j', j)"
plant f3w-refused "refuse('f3w', 'p.WDupX2L#<init>()V', ('UNKNOWN_EXTERNAL', 'java.lang.Object#<init>()V', 8))"
plant f3k-kept "lift('f3k', 'p.KSwap#<init>()V')"
plant f3h-extra "refuse('f3h', 'p.HSwap#<init>()V', ('EXCEPTION_HANDLER', None, 9), ('UNKNOWN_EXTERNAL', 'java.lang.Object#<init>()V', 12))"
plant f3n-kept "lift('f3n', 'p.NTwoCuts#<init>()V')"
plant f3z-kept "j = doc('f3z'); m = next(m for m in j['methods'] if 'refused' in m); m.pop('refused'); put('f3z', j)"
plant f3z-lost "j = doc('f3z'); m = next(m for m in j['methods'] if 'refused' not in m and m['id'].endswith('#<init>()V')); m['refused'] = [dict(code='UNKNOWN_EXTERNAL', detail='java.lang.Object#<init>()V', at=7)]; put('f3z', j)"
plant f4-stop "stop('f4', 'java.lang.IllegalStateException: p.Store0#<init>()V: internal error')"
plant f4c-refused "refuse('f4c', 'p.Store0s#<init>()V', ('UNKNOWN_EXTERNAL', 'p.Base0#<init>()V', 1))"
plant f4s-kept "lift('f4s', 'p.SBetween#<init>()V')"
plant f4s-lost "refuse('f4s', 'p.SVia#<init>()V', ('UNKNOWN_EXTERNAL', 'java.lang.Object#<init>()V', 5))"
plant f4z-kept "j = doc('f4z'); m = next(m for m in j['methods'] if 'refused' in m); m.pop('refused'); put('f4z', j)"
plant f4z-lost "j = doc('f4z'); m = next(m for m in j['methods'] if 'refused' not in m and m['id'].endswith('#<init>()V')); m['refused'] = [dict(code='UNKNOWN_EXTERNAL', detail='java.lang.Object#<init>()V', at=9)]; put('f4z', j)"
plant f5-other-stop "stop('f5', 'java.lang.IllegalStateException: p.HEnd#<init>()V: internal error: java.lang.NullPointerException')"
plant f5c-extra "refuse('f5c', 'p.HStore#<init>()V', ('UNKNOWN_EXTERNAL', 'java.lang.Object#<init>()V', 1), ('EXCEPTION_HANDLER', None, 6))"
plant f6-pre "refuse('f6', 'p.HDeadR#<init>()V', ('UNKNOWN_EXTERNAL', 'java.lang.Object#<init>()V', 5), ('EXCEPTION_HANDLER', None, 11), ('UNKNOWN_EXTERNAL', 'java.lang.Object#<init>()V', 14))"
plant f6c-extra "refuse('f6c', 'p.HLiveR#<init>()V', ('EXCEPTION_HANDLER', None, 11), ('UNKNOWN_EXTERNAL', 'java.lang.Object#<init>()V', 14))"
plant f7-other "refuse('f7', 'p.DHand#<init>()V', ('UNKNOWN_EXTERNAL', 'java.lang.Object#<init>()V', 9))"
plant f7c-extra "refuse('f7c', 'p.DHandc#<init>()V', ('EXCEPTION_HANDLER', None, 8), ('UNKNOWN_EXTERNAL', 'java.lang.Object#<init>()V', 9))"
plant f7c-lost "refuse('f7c', 'p.DBlockBetween#<init>()V', ('UNSUPPORTED_INSN', 'aload', 7))"
plant h4-extra "refuse('h4', 'p.Nest#<init>()V', ('EXCEPTION_HANDLER', None, 11), ('UNKNOWN_EXTERNAL', 'java.lang.Object#<init>()V', 26))"
plant h4t-stop "stop('h4t', 'java.lang.IllegalStateException: p.HRev#<init>()V: internal error: java.lang.ArrayIndexOutOfBoundsException')"
plant f8-pre "refuse('f8', 'p.EChainS#<init>()V', ('UNSUPPORTED_INSN', 'goto', 7), ('UNKNOWN_EXTERNAL', 'java.lang.Object#<init>()V', 11))"
plant f8l-catch "refuse('f8l', 'p.LCatchJump2S#<init>()V', ('EXCEPTION_HANDLER', None, 6), ('UNKNOWN_EXTERNAL', 'java.lang.Object#<init>()V', 9))"
plant f8l-pred "refuse('f8l', 'p.LDeadPredS#<init>()V', ('UNSUPPORTED_INSN', 'iconst_1', 3), ('UNKNOWN_EXTERNAL', 'java.lang.Object#<init>()V', 8))"
plant f8t-lost "refuse('f8t', 'p.EPrefixBetween#<init>()V', ('EXCEPTION_HANDLER', None, 14))"
plant f8t-stop "stop('f8t', 'java.lang.IllegalStateException: p.EPrefixS#<init>()V: internal error reading constructor receivers')"
plant rec-refused "j = doc('rec'); m = j['methods'][1]; j['methods'][1] = {'id': m['id'], 'compiler': m['compiler'], 'refused': [{'code': 'UNKNOWN_EXTERNAL', 'detail': 'java.lang.Record#<init>()V', 'at': 2}]}; put('rec', j)"

if [ "$fails" = 0 ]; then echo "C1-N1 review set: all ok"; exit 0; fi
echo "C1-N1 review set: $fails FAIL"
exit 1
