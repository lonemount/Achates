#!/usr/bin/env bash
# Reviewer probes for M5-T2-f1, step 0 (plan/M5-tasks.md, "M5-T2-f1"; decisions "M5-T2c, the person's fourth round and the closed
# form", "M5-T2c, N12 and N13" and "M5-T2-f1, the bound (J7)"), before any code (docs/reviews/M5-T1-f1.md, "Step 0, M5-T2-f1" and
# "Step 0, M5-T2-f1, round 2", in M5-T1-f1's step-0 session):
#   round 1 (tools/Probe2f1.java): the design J1 to J6 and CF5;
#   round 2 (tools/Bound2f1.java): J7 (V(m), A, H) and the words T2-N1 to T2-N3 — the outcome is a function of a method's own bytes
#     (--order), the chain is J7's third family member bounded by A not V (--chain), real code is far from V_L (--vjar).
# Usage, from anywhere:
#   tests/fixtures/review/M5-T2-f1/run.sh [--deep] [--update] [<repo root>]     (default: the current directory)
# Exit 0 when the first part's output, with its CPU brackets taken out, equals expected/probes.txt and each check below holds;
# --update rewrites the pin (read its diff).
#
# The property (the design's first sentence): what the lifter writes is a function of the bytes it reads and of the pinned JVM; the
# JVM's resources and state are not inputs. tools/Probe2f1.java runs main's lifter (the CLI's install, by reflection) on class files it
# generates, five JVMs one at a time:
#   1. work (step 0's "also": step 3's analysis on methods that steps 1 and 2 accept, no jsr, ret or exception table): crossCheck asks
#      World.assignable, a walk with no memo, for every class-typed local of every StackMapTable frame (F x E x H), and ASM's Analyzer
#      keeps n frames of max_locals + max_stack values; each grows linearly in each factor, and main lifts the method (finding F1).
#      Element values nested 1,024 (N_J) and 20,000 deep in three attributes ASM reads by recursion and in a class-path superclass, on
#      threads of 1 MiB and 256 MiB (main's outcome depends on the thread; CF5's words, note T2-N1). A chain of 1,000 calls with the
#      closure on 256 KiB. A class whose initializer overflowed once, used again (note T2-N3).
#   2. to 4. stack, under -Xint, the default after a warm-up, and -XX:TieredStopAtLevel=1: the smallest thread (of a ladder) on which
#      main completes the deepest switch-default chain 65,535 bytes hold and element values nested to N_J (J3's quantity; S/8 is 32 MiB).
#      These lines depend on the JIT and are checked, not pinned.
#   5. oom: the slots shape whose frames pass the heap, in a JVM of -Xmx64m: main's lifter throws OutOfMemoryError (J4, the tool's).
# --deep adds the chain of 10,000 calls on 512 KiB (about 25 CPU s).
#
# No file carries the fixture marker: nothing here is a program with a verdict of the product; M5-T2-f1's builder-trusted step turns
# the probes into module tests. No golden, no product code: the CLI's install gives ASM and the lifter. About 15 CPU s.
#
# Brought to the change at M5-T2-f1's reviewer step before round 1 (docs/reviews/M5-T2-f1.md, "Step before round 1"): the install is
# the branch's lifter from here on ("main" in the output names the lifter under test). What moved, each by the text: element values
# nested 20,000 deep are a stop of the reader on both threads (CF5, ir-spec 2.6; the thread is not an input, L41 J1), pinned with the
# rule's words; the stack ladder gives 128 KiB in every mode (J1: the lifter's own thread of S), checked exactly; the slots shape on
# -Xmx64m is a LiftFailure whose cause is the OutOfMemoryError (J4), not the bare error. The rest (F1's shapes, N_J, the chain, T2-N3,
# round 2's order, chain and jar) holds as pinned.
#
# Round 1 of the review (docs/reviews/M5-T2-f1.md, "Round 1", 2026-10-20): tools/Dims2f1.java, the finding F1 (array types past 255
# dimensions through a checkcast: the analysis's two per-dimension recursions copy the descriptor, and under -Xint the method ends in
# an OutOfMemoryError on a heap the default compiler completes on) and O1 (J6's two rows beside each other); expected/round1.txt is
# written from the text. About 10 CPU s more.
#
# Round 2 of the review (docs/reviews/M5-T2-f1.md, "Round 2", 2026-10-20, after F1's repair): Dims2f1 gains --casts, --aaloads,
# --descend, --call and --field; tools/Diff2f1.java (package achates.lift, as the builder's Stack harness) compares the repaired rules
# with the formulation before them; expected/round2b.txt. About 12 CPU s more.
#
# Sizes (C2-T1zc, decision "C2-T1zb"; the person to the operator, 2026-11-21 about 18:02 -0800: "make sure all the generated test
# cases are closer to real life code and don't go too extreme which wastes resources"): round 2's chain runs at 64, 128 and 140
# locals (140 is the most a real method has; it was 256, which reaches no bound). The shapes of the frames, the stack and the heap
# (Slots, DeepDefaults, element values, Dims2f1's dimensions and chains of values) are above the size envelope and stay: the
# property is that the JVM's stack and heap are not inputs, and each is the smallest shape of its ladder that reaches the thread,
# the heap or the reader's bound it is about (README.md, "Sizes").
set -u
deep=0; update=0
while [ $# -gt 0 ]; do
  case "$1" in
    --deep) deep=1; shift ;;
    --update) update=1; shift ;;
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

for t in java javac; do command -v "$t" > /dev/null || { echo "M5-T2-f1 review: FAIL $t is not on PATH" >&2; exit 1; }; done
ACHATES_NO_REBUILD="${ACHATES_NO_REBUILD:-}" "$root/bin/achates" --version > /dev/null 2>&1 || { echo "M5-T2-f1 review: FAIL bin/achates does not run" >&2; exit 1; }
lib="$root/frontend/cli/build/install/achates/lib"
for j in lift ir asm asm-tree asm-analysis; do
  ls "$lib"/$j-*.jar > /dev/null 2>&1 || { echo "M5-T2-f1 review: FAIL no $j jar in $lib" >&2; exit 1; }
done
cp="$lib/*"
jvm=(-XX:ActiveProcessorCount=1 -XX:+UseSerialGC -XX:-UsePerfData)
javac -J-XX:ActiveProcessorCount=1 -J-XX:TieredStopAtLevel=1 -J-XX:+UseSerialGC -nowarn -cp "$cp" -d "$tmp/cls" "$here/tools/Probe2f1.java" "$here/tools/Bound2f1.java" "$here/tools/Dims2f1.java" "$here/tools/Diff2f1.java" > "$tmp/javac.txt" 2>&1 \
  || { echo "M5-T2-f1 review: FAIL tools/*.java do not compile:" >&2; cat "$tmp/javac.txt" >&2; exit 1; }

out="$tmp/probes.txt"
java "${jvm[@]}" -Xmx1g -cp "$tmp/cls:$cp" review.Probe2f1 > "$out" 2> "$tmp/err.txt" || { cat "$tmp/err.txt"; fail "the first part exits with an error"; }
st="$tmp/stack.txt"
: > "$st"
for m in -Xint "" -XX:TieredStopAtLevel=1; do
  java "${jvm[@]}" $m -cp "$tmp/cls:$cp" review.Probe2f1 --stack >> "$st" 2> "$tmp/err.txt" || { cat "$tmp/err.txt"; fail "the stack part ($m) exits with an error"; }
done
java "${jvm[@]}" -Xmx64m -cp "$tmp/cls:$cp" review.Probe2f1 --oom >> "$st" 2> "$tmp/err.txt" || { cat "$tmp/err.txt"; fail "the oom part exits with an error"; }
cat "$out" "$st"

pinned="$tmp/pinned.txt"
sed 's/ \[CPU [^]]*\]$//' "$out" > "$pinned"
pin="$here/expected/probes.txt"
if [ "$update" = 1 ]; then
  [ "$deep" = 0 ] || { echo "M5-T2-f1 review: --update writes the first part's pin: run it without --deep" >&2; exit 1; }
  mkdir -p "$here/expected"; cp "$pinned" "$pin"; echo "wrote $pin ($(wc -l < "$pin") lines)"
fi
if diff "$pin" "$pinned" > "$tmp/diff.txt"; then ok "the first part's output, CPU brackets taken out, equals expected/probes.txt ($(wc -l < "$pin") lines)"
else head -40 "$tmp/diff.txt"; fail "the first part's output differs from expected/probes.txt (above: < pin, > now)"; fi

has() { grep -qxF -- "$2" "$pinned" && ok "$1" || fail "$1: no line '$2'"; }
cpu() { # <what> <line prefix> <allowed buckets, a regex>
  grep -F -- "$2" "$out" | grep -qE "\[CPU ($3) the first row's\]$" && ok "$1" || fail "$1: $(grep -F -- "$2" "$out")"
}
# F1: step 3's analysis on accepted methods, superlinear: F x E x H walks, and n x max_locals values.
for g in "F 400, E 64, H 100" "F 800, E 64, H 100" "F 400, E 128, H 100" "F 400, E 64, H 200"; do
  grep -q "^Frames $g: .*; main's verdict on the method: lifted \[CPU" "$out" && ok "F1: main lifts the frames shape at $g" || fail "F1: the frames shape at $g is not lifted"
done
cpu "F1: twice the frames, twice the CPU" "Frames F 800, E 64, H 100: " "about 2 times|about 3 times"
cpu "F1: twice the class-typed locals, twice the CPU" "Frames F 400, E 128, H 100: " "about 2 times|about 3 times"
cpu "F1: twice the chain's depth, twice the CPU" "Frames F 400, E 64, H 200: " "about 2 times|about 3 times"
cpu "F1: with no walk (the frame names the analysis' class) the same method costs under half" "Frames F 800, E 64, H 100, the frame naming" "under half"
has "F1: at the format's bound, one method walks two billion classes" \
  "At the format's bound: about 21,845 frames (one per 3-byte goto), 255 parameters, and a chain of 360 classes (W_L) give 2010941475 classes walked for one method"
cpu "F1: twice the instructions, twice the CPU (ASM's frames)" "Slots n 4000 nop, max_locals 4000: " "about 2 times|about 3 times"
cpu "F1: twice max_locals, twice the CPU (ASM's frames)" "Slots n 2000 nop, max_locals 8000: " "about 2 times|about 3 times"
grep -q "^Slots n 4000 nop, max_locals 4000: .*; main's verdict: lifted \[CPU" "$out" && ok "F1: main lifts the slots shape" || fail "F1: the slots shape is not lifted"
# T2-N1: element values nested past N_J, in each attribute ASM reads by recursion: main's outcome depends on the thread.
for w in "RuntimeInvisibleAnnotations of the class" "AnnotationDefault of the method" "RuntimeInvisibleTypeAnnotations of an instruction in Code" \
    "RuntimeInvisibleAnnotations of the superclass, a class of the class path"; do
  has "CF5 (was T2-N1): 20,000 deep in the $w: the reader stops the class file by N_J on both threads (J2 (b)); the thread is not an input (J1)" \
    "Nested 20000 deep in the $w, C#m()I: on 1 MiB a failure of the tool (CF5: element_value nesting exceeds N_J = 1024); on 256 MiB a failure of the tool (CF5: element_value nesting exceeds N_J = 1024)"
  has "T2-N1: 1,024 deep (N_J) in the $w: lifted on both" "Nested 1024 deep in the $w, C#m()I: on 1 MiB lifted; on 256 MiB lifted"
done
has "J2 (c): 7.1's closure over a chain of 1,000 calls needs no stack per call" "Chain#m0()I with the closure: 1000 records, 1000 lifted"
has "T2-N3: an erroneous class's next use has no VirtualMachineError in its chain" \
  "First use: throws StackOverflowError; the next use, on this thread: NoClassDefFoundError over ExceptionInInitializerError; a VirtualMachineError in its chain: no"
# J1 (was J3's margin, measured on main): the deepest shapes complete on the smallest thread of the ladder, 128 KiB, in each compiler
# mode: the lifter runs its work on its own thread of S (L41), so the caller's thread is not an input. On main the smallest was 1 to
# 2 MiB and depended on the mode (the record below, "What held").
for m in "-Xint" "the default, after a warm-up" "C1 alone"; do
  for w in "DeepDefaults, 5461 switch defaults" "element values nested 1,024 deep"; do
    awk -v t="== stack ($m)" 'index($0, t) == 1 { on = 1; next } /^== / { on = 0 } on' "$st" | grep -F -- "$w" \
      | grep -qE ": 128 KiB \(lifted\)" \
      && ok "J1 ($m): $w completes on the caller's 128 KiB: the lifter's thread is its own (S), the caller's is not an input" \
      || fail "J1 ($m): $w does not complete on the caller's 128 KiB"
  done
done

grep -qx "Slots n 4000, max_locals 8000, unrefused, in a JVM of -Xmx64m: a failure of the tool (OutOfMemoryError) (J4: the tool's, never another document)" "$st" \
  && ok "J4: the analysis on a heap too small for its frames is the tool's failure with the OutOfMemoryError as its cause (no document, no other outcome)" \
  || fail "J4: the slots shape under -Xmx64m"

if [ "$deep" = 1 ]; then
  java "${jvm[@]}" -Xmx1g -cp "$tmp/cls:$cp" review.Probe2f1 --deep > "$tmp/deep.txt" 2>&1 || fail "the deep part exits with an error"
  cat "$tmp/deep.txt"
  grep -qx "Chain#m0()I with the closure: 10000 records, 10000 lifted" "$tmp/deep.txt" \
    && ok "J2 (c) (--deep): a chain of 10,000 calls with the closure on 512 KiB" || fail "J2 (c) (--deep): the chain of 10,000"
fi

# ---- round 2 (J7 and the three words): tools/Bound2f1.java -----------------------------------------------------------------------
# The outcome is a function of a method's own bytes, not of the run's order or of another method (round 1's F1 against N_L was the
# opposite); the chain is J7's third family member (work ~ l^3, bounded by A not by V); real code is far from V_L.
r2="$tmp/round2.txt"
java "${jvm[@]}" -Xmx1g -cp "$tmp/cls:$cp" review.Bound2f1 --order > "$r2" 2> "$tmp/err.txt" || { cat "$tmp/err.txt"; fail "round 2 --order exits with an error"; }
java "${jvm[@]}" -Xmx1g -cp "$tmp/cls:$cp" review.Bound2f1 --chain 64 128 140 >> "$r2" 2> "$tmp/err.txt" || { cat "$tmp/err.txt"; fail "round 2 --chain exits with an error"; }
cat "$r2"
r2pin="$tmp/round2-pinned.txt"
sed 's/ \[CPU [^]]*\]//' "$r2" > "$r2pin"
pin2="$here/expected/round2.txt"
if [ "$update" = 1 ]; then mkdir -p "$here/expected"; cp "$r2pin" "$pin2"; echo "wrote $pin2 ($(wc -l < "$pin2") lines)"; fi
if diff "$pin2" "$r2pin" > "$tmp/diff2.txt"; then
  ok "round 2 (order + chain), CPU brackets taken out, equals expected/round2.txt ($(wc -l < "$pin2") lines)"
else head -40 "$tmp/diff2.txt"; fail "round 2 output differs from expected/round2.txt (above: < pin, > now)"; fi
# The margin on real code (independent of Work2f1): V_L is far above the largest V of a jar of the tool's own code.
vj="$tmp/vj.txt"
java "${jvm[@]}" -Xmx512m -cp "$tmp/cls:$cp" review.Bound2f1 --vjar "$(ls "$lib"/lift-*.jar | head -1)" > "$vj" 2> "$tmp/err.txt" || { cat "$tmp/err.txt"; fail "round 2 --vjar exits with an error"; }
cat "$vj"
factor="$(sed -n 's/.* = \([0-9]*\)x the max$/\1/p' "$vj")"
if [ -n "$factor" ] && [ "$factor" -ge 50 ]; then ok "round 2: V_L is at least 50x the largest V of the lifter's own jar (here ${factor}x)"
else fail "round 2: V_L is under 50x the largest V of the lifter's own jar (factor '${factor}')"; fi

# ---- round 1 (the diff: docs/reviews/M5-T2-f1.md, "Round 1"): tools/Dims2f1.java ------------------------------------------------
# F1: a checkcast's CONSTANT_Class name is a Utf8 of up to 65,535 bytes, and nothing before step 3 reads its dimensions (the JVM's 255
# is asked at L12, after the rows), so L36's question (arrayAssignable) and the merge (mergeTypes) recurse once per dimension, each
# copying the descriptor: the frames hold O(n^2) bytes of strings where the mode keeps dead locals (the interpreter), and the outcome
# by the text, the same refusal at every n in every mode on every heap that holds the run, is an OutOfMemoryError under -Xint on a
# heap the default compiler completes on. The pin, expected/round1.txt, is derived from the text (the property), not from the run:
# a line that differs is the finding. O1 (J6): a type row and L38's row beside each other, as section 7 says.
r1="$tmp/round1.txt"
java "${jvm[@]}" -Xmx32m -cp "$tmp/cls:$cp" review.Dims2f1 --dims 255 6000 > "$r1" 2> "$tmp/err.txt" || { cat "$tmp/err.txt"; fail "round 1 --dims (the default compiler) exits with an error"; }
java "${jvm[@]}" -Xint -Xmx32m -cp "$tmp/cls:$cp" review.Dims2f1 --dims 255 6000 >> "$r1" 2> "$tmp/err.txt" || { cat "$tmp/err.txt"; fail "round 1 --dims (-Xint) exits with an error"; }
java "${jvm[@]}" -Xmx32m -cp "$tmp/cls:$cp" review.Dims2f1 --statics2 >> "$r1" 2> "$tmp/err.txt" || { cat "$tmp/err.txt"; fail "round 1 --statics2 exits with an error"; }
cat "$r1"
r1pin="$tmp/round1-pinned.txt"
sed 's/ \[[0-9]* ms\]$//' "$r1" > "$r1pin"
pin1="$here/expected/round1.txt"
if diff "$pin1" "$r1pin" > "$tmp/diff1.txt"; then
  ok "round 1 (dims in two modes, statics2), the millisecond brackets taken out, equals expected/round1.txt ($(wc -l < "$pin1") lines)"
else head -40 "$tmp/diff1.txt"; fail "round 1 output differs from expected/round1.txt (above: < the text's, > now)"; fi
grep -qx "Dims 6000 (-Xint, -Xmx32m): refused UNSUPPORTED_INSN, UNSUPPORTED_INSN, UNSUPPORTED_INSN" "$r1pin" \
  && ok "F1: 6,000 dimensions under -Xint on -Xmx32m give the refusal the default compiler gives (L41: the mode and the heap are not inputs; J7: the analyses' heap is bounded)" \
  || fail "F1: 6,000 dimensions under -Xint on -Xmx32m: $(grep -F 'Dims 6000 (-Xint' "$r1pin")"
grep -qx "Statics2 p.W#m(I)I: refused IDENTITY, STATIC_ARRAY_WRITE" "$r1pin" \
  && ok "O1 (J6): IDENTITY (a type row) and STATIC_ARRAY_WRITE (L38's row) beside each other at step 3" \
  || fail "O1 (J6): the two rows: $(grep -F 'Statics2' "$r1pin")"

# ---- round 2 (the diff: docs/reviews/M5-T2-f1.md, "Round 2", after F1's repair 49f8f4fd): tools/Dims2f1.java, tools/Diff2f1.java ----
# The repair compares dimension counts and leaves (arrayAssignable, mergeTypes, interfaceElement, the verifier's newValue): no copy
# and no frame per dimension. The pins, expected/round2b.txt, are written from the text: F1's shape at the reader's bound (65,534
# dimensions, a CONSTANT_Class name of 65,535 bytes) gives the same refusal under -Xint and the default compiler on -Xmx32m (L41:
# the mode and the heap are not inputs); a loop whose join descends one dimension per pass (--descend) ends in L12's failure of the
# tool (ASM's aaload operand check throws when the join reaches Object), the same in both modes; and the repaired rules answer every
# pair of 85 types (and 52 at 255, 256 and 1,000 dimensions) as the formulation before the repair did (Diff2f1: 0 disagreements).
# O1 (measured, pinned so that it stays said): a chain of k values whose types are distinct arrays of about d dimensions holds about
# k x d bytes in the analysis's frames, in every mode: on -Xmx24m the tool's failure (J4), on -Xmx256m the refusal.
r2b="$tmp/round2b.txt"
d2() { # <mode flag or ""> <heap> <args...>
  local m="$1" h="$2"; shift 2
  java "${jvm[@]}" $m -Xmx$h -cp "$tmp/cls:$cp" review.Dims2f1 "$@" >> "$r2b" 2> "$tmp/err.txt" || { cat "$tmp/err.txt"; fail "round 2 Dims2f1 $* ($m, -Xmx$h) exits with an error"; }
}
: > "$r2b"
d2 "" 32m --dims 65534
d2 -Xint 32m --dims 65534
d2 "" 24m --aaloads 16384 2048
d2 -Xint 24m --aaloads 16384 2048
d2 "" 256m --aaloads 16384 2048
d2 "" 24m --casts 16384 2048
d2 "" 256m --casts 16384 2048
d2 "" 32m --descend 1024
d2 -Xint 32m --descend 1024
java "${jvm[@]}" -Xmx256m -cp "$tmp/cls:$cp" achates.lift.Diff2f1 >> "$r2b" 2> "$tmp/err.txt" || { cat "$tmp/err.txt"; fail "round 2 Diff2f1 exits with an error"; }
cat "$r2b"
r2bpin="$tmp/round2b-pinned.txt"
sed 's/ \[[0-9]* ms\]$//' "$r2b" > "$r2bpin"
pin2b="$here/expected/round2b.txt"
if diff "$pin2b" "$r2bpin" > "$tmp/diff2b.txt"; then
  ok "round 2 (the bound in two modes, the chains, the descent, the rules against the formulation before), the millisecond brackets taken out, equals expected/round2b.txt ($(wc -l < "$pin2b") lines)"
else head -40 "$tmp/diff2b.txt"; fail "round 2 output differs from expected/round2b.txt (above: < the text's, > now)"; fi
grep -qx "Dims 65534 (-Xint, -Xmx32m): refused UNSUPPORTED_INSN, UNSUPPORTED_INSN, UNSUPPORTED_INSN" "$r2bpin" \
  && ok "F1 repaired: at the reader's bound, 65,534 dimensions, -Xint on -Xmx32m gives the refusal the default compiler gives" \
  || fail "F1 at the bound under -Xint: $(grep -F 'Dims 65534 (-Xint' "$r2bpin")"
for w in "Aaloads 16384 x 2048|-Xmx24m" "Descend 1024|-Xmx32m"; do
  s="${w%%|*}"; h="${w##*|}"
  a="$(grep -F "$s (the default compiler, $h)" "$r2bpin" | sed 's/^.*): //')"; b="$(grep -F "$s (-Xint, $h)" "$r2bpin" | sed 's/^.*): //')"
  [ -n "$a" ] && [ "$a" = "$b" ] && ok "round 2: $s on $h has one outcome in both modes ($a)" || fail "round 2: $s on $h differs by mode: default '$a', -Xint '$b'"
done
grep -q "^small dimensions (85 types): castCannotThrow [0-9]* pairs, [0-9]* cannot throw, 0 disagreements; mergeTypes [0-9]* pairs, [0-9]* arrays, 0 disagreements$" "$r2bpin" \
  && ok "round 2: the repaired castCannotThrow and mergeTypes agree with the formulation before the repair on every pair of 85 types (two callers)" \
  || fail "round 2: a disagreement with the formulation before the repair (see Diff2f1's lines above)"

echo "M5-T2-f1 review: $oks ok, $fails failed"
[ "$fails" = 0 ]
