#!/usr/bin/env bash
# The demo, end to end (see README.md): Demo.java -> class files -> IR -> manifest -> Lean package -> build ->
# the JVM and the model on the same inputs -> the proofs (true claims proved, false claims refuted).
#
#   run.sh                 a walkthrough when stdin and stdout are a terminal, else --batch
#   run.sh --interactive   the walkthrough: each step is explained, its command shown and run, its artifact shown,
#                          then it waits for Enter (q quits)
#   run.sh --batch         straight through, no explanations, no waiting; exits non-zero when any step fails, so
#                          'run.sh > /dev/null || echo broken' is a smoke check
#
# One pipeline serves both modes: the commands and the checks are the same, the walkthrough only adds the words and
# the excerpts. Run it from anywhere; it can be run again at any time.
#
# Writes under demo/java-to-lean/out/ (git-ignored), plus what the builds of Lake write for the library in lean/.lake/
# (git-ignored too) and lake-manifest.json in proofs/ (git-ignored). Needs java 21, javac, javap, lake and lean on the
# path.
set -euo pipefail

here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
root="$(cd "$here/../.." && pwd)"

interactive=auto
for arg in "$@"; do
  case "$arg" in
    --interactive) interactive=1 ;;
    --batch) interactive=0 ;;
    -h|--help) sed -n '2,11p' "${BASH_SOURCE[0]}" | sed 's/^# \{0,1\}//'; exit 0 ;;
    *) printf 'run.sh: unknown argument %s (use --interactive or --batch)\n' "$arg" >&2; exit 2 ;;
  esac
done
if [ "$interactive" = auto ]; then
  if [ -t 0 ] && [ -t 1 ]; then interactive=1; else interactive=0; fi
fi

# Everything runs from the root of the checkout, with paths relative to it, so that the commands shown can be typed.
cd "$root"
d=demo/java-to-lean
out=$d/out
achates=bin/achates

# The methods of Demo.java: id, input file, parameters the method writes (for jvm-run's --writes).
methods=(
  'demo.Demo#add(II)I|add|'
  'demo.Demo#max(II)I|max|'
  'demo.Demo#clamp(III)I|clamp|'
  'demo.Demo#sumBelow(I)I|sumBelow|'
  'demo.Demo#quotient(II)I|quotient|'
  'demo.Demo#setFirst([II)V|setFirst|0'
)

if [ "$interactive" = 1 ] && [ -t 1 ]; then bold=$'\033[1m'; plain=$'\033[0m'; else bold=; plain=; fi

fail() { printf 'run.sh: FAILED: %s\n' "$*" >&2; exit 1; }

# ---- the walkthrough's voice: all of these print nothing in batch mode ----
step() { printf '\n%s== %s%s\n' "$bold" "$*" "$plain"; }
explain() { if [ "$interactive" = 1 ]; then sed 's/^/  /'; printf '\n'; else cat > /dev/null; fi; }
note() { if [ "$interactive" = 1 ]; then printf '  %s\n' "$*"; fi; }
quote() {
  local a
  for a in "$@"; do
    case "$a" in *[!A-Za-z0-9_./=:@%+,-]*) printf "'%s' " "$a" ;; *) printf '%s ' "$a" ;; esac
  done
}
show_cmd() {   # the command line as it can be typed from the root of the checkout, wrapped; $suffix follows it
  [ "$interactive" = 1 ] || return 0
  local line='  $' a w
  for a in "$@"; do
    w="$(quote "$a")"; w="${w% }"
    if [ "${#line}" -gt 3 ] && [ $(( ${#line} + ${#w} + 1 )) -gt 100 ]; then printf '%s \\\n' "$line"; line="      $w"; else line="$line $w"; fi
  done
  printf '%s%s\n' "$line" "${suffix:-}"
}
show_text() { if [ "$interactive" = 1 ]; then printf '  $ %s\n' "$*"; fi; }
# Show the command, then run it (stdin closed: nothing a tool does can eat the answers to the prompts).
run() { show_cmd "$@"; "$@" < /dev/null; }
artifact() {   # artifact <path> <what>: the file the step produced
  [ "$interactive" = 1 ] || return 0
  local size
  case "$1" in *.class) size="$(wc -c < "$1") bytes" ;; *) size="$(wc -l < "$1") lines" ;; esac
  printf '\n  %sartifact:%s %s  (%s)\n  %s\n\n' "$bold" "$plain" "$1" "$size" "$2"
}
indent() { if [ "$interactive" = 1 ]; then sed 's/^/    /'; else cat > /dev/null; fi; }
pause() {
  [ "$interactive" = 1 ] || return 0
  local ans=
  printf '\n  [Enter] next, [q] quit > '
  IFS= read -r ans || ans=
  printf '\n'
  case "$ans" in q|Q) printf 'run.sh: stopped at your request\n'; exit 0 ;; esac
}

# ---- cutting excerpts out of the artifacts ----
# json_block <file> <id>: the object of one method in the IR or the manifest (they are indented alike).
json_block() { awk -v id="\"$2\"" '/^    \{$/ { buf = ""; inb = 1 } inb { buf = buf $0 "\n" } /^    \},?$/ { if (inb && index(buf, id)) printf "%s", buf; inb = 0 }' "$1"; }
# lean_paras <file> <regex>: the paragraphs of a Lean file (blank-line separated) that start with the regex.
lean_paras() { awk -v pat="$2" 'BEGIN { RS = ""; ORS = "\n\n" } $0 ~ pat' "$1"; }
lean_theorem() { lean_paras "$1" "(^|\n)theorem $2[ (:]"; }

for tool in javac javap lake lean; do
  command -v "$tool" > /dev/null || fail "$tool is not on the path"
done

if [ "$interactive" = 1 ]; then
  cat <<EOT

${bold}Java to Lean: a walkthrough${plain}
Six small Java methods go through Achates, one step at a time: the compiler, the lifter, the ownership checker, the
emitter, the Lean build. Then the JVM and the generated Lean model run on the same inputs, and Lean checks proofs about
the model: some claims are proved, some are refuted.

This is the M3 subset (int, branches, loops, arrays). Every step shows what it is for, the command, and the file it
writes under $out/. Press Enter to go on, q to stop.
EOT
  pause
fi

# Fresh results each run; the Lake build directory of the generated package stays, so that a second run is quick.
mkdir -p "$out"
rm -rf "$out/classes" "$out/runs" "$out/demo.ir.json" "$out/demo.manifest.json"
find "$out/pkg" -maxdepth 1 -type f -delete 2> /dev/null || true
mkdir -p "$out/classes" "$out/runs"

# ---------------------------------------------------------------------------------------------------------------
step "0. the Java: $d/Demo.java"
if [ "$interactive" = 1 ]; then
  explain <<'EOT'
These are the six methods, all `static`, all in the part of Java that Achates handles today. `add` wraps on overflow,
`max` and `clamp` branch, `sumBelow` has a loop, `quotient` can throw, `setFirst` writes into an array its caller
passed. The questions of the demo: what does each one do, on every input, and what can we prove about it?
EOT
  awk '/^    \/\*\*/ { p = 1 } p { print } p && /^    \}$/ { p = 0; print "" }' "$d/Demo.java" | indent
fi
pause

# ---------------------------------------------------------------------------------------------------------------
step "1. javac: Demo.java -> class files"
explain <<'EOT'
Achates does not read the source. It reads the bytecode that the compiler produced (that is also how Kotlin and other
compilers' output is read). So the first step is plain `javac`. Below, `javap -c` shows the bytecode of `sumBelow`,
which is what the next step reads: a stack machine, with the loop as a `goto` back to offset 4.
EOT
run javac --release 21 -d "$out/classes" "$d/Demo.java"
if [ "$interactive" = 1 ]; then
  artifact "$out/classes/demo/Demo.class" "the compiled class; javap -c prints its bytecode:"
  show_cmd javap -c -cp "$out/classes" demo.Demo
  javap -c -cp "$out/classes" demo.Demo | awk '/public static int sumBelow/ { p = 1 } p { print } p && /ireturn/ { exit }' | indent
else
  ls "$out/classes/demo"
fi
pause

# ---------------------------------------------------------------------------------------------------------------
step "2. achates extract: class files -> IR (docs/ir-spec.md), one document with the six methods"
explain <<'EOT'
The lifter turns the bytecode of each named method into the IR: structured statements and expressions, no operand
stack, no jumps. The structurer recognises the `if_icmpge` / `goto` pair of `sumBelow` as a `loop` with a `break`. A
method the lifter cannot take is listed with reason codes instead of being guessed at; here none is.
EOT
entries=()
for m in "${methods[@]}"; do entries+=("--entry=${m%%|*}"); done
run "$achates" extract --compiler=javac --classpath="$out/classes" --out="$out/demo.ir.json" "${entries[@]}"
if [ "$interactive" = 1 ]; then
  artifact "$out/demo.ir.json" "the IR of sumBelow (the loads and constants shortened to their names and values):"
  json_block "$out/demo.ir.json" 'demo.Demo#sumBelow(I)I' \
    | sed -E 's/\{"k":"load","place":\{"k":"local","name":"([a-z0-9]+)"\}\}/\1/g; s/\{"k":"const","type":"I","value":"(-?[0-9]+)"\}/\1/g' | indent
  note "Read it against the bytecode: l1 is the sum (istore_1), l2 is i (istore_2), p0 is n. The loop has the test"
  note "(icmpge l2 p0) at the top, then 'break'; the line numbers are the source lines of Demo.java."
fi
pause

# ---------------------------------------------------------------------------------------------------------------
step "3. achates check: IR -> ownership verdict and assumption manifest (docs/ownership.md)"
explain <<'EOT'
The ownership checker decides, for each method, whether the model it will get can be trusted: ACCEPTED, or REJECTED
with reason codes. For an accepted method it also writes the manifest: what the method reads and writes, and the
assumptions the guarantee holds under. The emitter will not run without this file, and not with one the checker did
not write for the same IR.
EOT
run "$achates" check --out="$out/demo.manifest.json" "$out/demo.ir.json"
accepted="$(grep -c '"status": "ACCEPTED"' "$out/demo.manifest.json" || true)"
echo "accepted methods: $accepted"
[ "$accepted" = "${#methods[@]}" ] || fail "the checker did not accept every method"
if [ "$interactive" = 1 ]; then
  artifact "$out/demo.manifest.json" "the verdict of each method:"
  awk -F'"' '/^      "id"/ { id = $4 } /^      "status"/ { printf "%-28s %s\n", id, $4 }' "$out/demo.manifest.json" | indent
  printf '\n  and the entries of sumBelow and setFirst:\n\n'
  { json_block "$out/demo.manifest.json" 'demo.Demo#sumBelow(I)I'; json_block "$out/demo.manifest.json" 'demo.Demo#setFirst([II)V'; } | indent
  cat <<'EOT'

  What the fields say (the words are defined in docs/promise/assumptions.md):
    writes: ["p0"]   setFirst changes its array parameter p0; sumBelow writes nothing a caller can see.
    clinit_ok        the classes the method needs are initialized (or finish initializing normally).
    no_stack_overflow  the JVM throws no StackOverflowError while the method runs.
    no_oom           the JVM throws no OutOfMemoryError while the method runs.
    nonnull(p0)      the array p0 is not null (only for the reference parameter, so only setFirst has it).
    unshared(p0)     no other reference to p0's array is used or written at the same time (no aliasing, no other
                     thread writing it); only setFirst has it.
  The model is the model of the method *under these words*. Outside them the tool says nothing.
EOT
fi
pause

# ---------------------------------------------------------------------------------------------------------------
step "4. achates lean --manifest: IR + manifest -> Lean package (docs/naming.md, \"Generated code\")"
explain <<'EOT'
The emitter writes a Lean package: Types, Consts, Funs (the model: one function per method), Bridge (one entry per
method, for the runner) and Main. Each method becomes a function to `JResult α`: `.ok v`, `.throw e`, or `.div`
(does not end). An `int` is a `BitVec 32`, so addition wraps; every operation is one of the runtime's (lean/AchatesExec),
each written after the JVM instruction it models.
EOT
run "$achates" lean --manifest="$out/demo.manifest.json" --out="$out/pkg" "$out/demo.ir.json"
if [ "$interactive" = 1 ]; then
  artifact "$out/pkg/Funs.lean" "sumBelow, whose loop is a function of its own (a partial_fixpoint), and setFirst:"
  { lean_paras "$out/pkg/Funs.lean" '^-- demo\.Demo#sumBelow'; lean_paras "$out/pkg/Funs.lean" '^-- demo\.Demo#setFirst'; } | indent
  note "The loop is the recursion in sumBelow.loop0: the test is the 'if', 'break' is the .ok, the body updates l1 and"
  note "l2 (with the wrapping Java.iadd) and calls itself. setFirst takes the array as a value and returns the array"
  note "after the call: that is how a written parameter comes back. Its checks (null, index) come before the store."
else
  wc -l "$out"/pkg/{Types,Consts,Funs,Bridge,Main}.lean
fi
pause

# ---------------------------------------------------------------------------------------------------------------
step "5. lake build: the runtime (lean/AchatesExec), then the generated package"
explain <<'EOT'
Lean compiles the generated package against the runtime. Nothing is trusted here: if the emitter wrote text that does
not type-check, the build fails. It also must print nothing but progress lines (no warning): this script fails
otherwise. The result is an executable that runs the model on inputs, used in the next step.
EOT
log="$out/lake-pkg.log"
show_text "scripts/lake.sh -C $out/pkg build"
"$root/scripts/lake.sh" --root "$root" -C "$out/pkg" build < /dev/null > "$log" 2>&1 || { cat "$log" >&2; fail "lake build of the generated package"; }
if [ "$interactive" = 1 ]; then
  artifact "$log" "the end of the build log, and the executable it built:"
  tail -n 4 "$log" | indent
else
  tail -n 2 "$log"
fi
# The generated code must build with no warning (docs/naming.md): nothing but Lake's progress lines.
if grep -qvE '^(info: .*|[✔✓] \[[0-9]+/[0-9]+\] (Built|Replayed|Compiled|Linked) .*|Build completed successfully.*)$' "$log"; then
  cat "$log" >&2; fail "the build of the generated package printed more than progress lines"
fi
exe="$out/pkg/.lake/build/bin/main"
[ -x "$exe" ] || fail "no executable at $exe"
if [ "$interactive" = 1 ]; then ls -l "$exe" | awk '{ print "    " $NF "  (" $5 " bytes)" }'; fi
pause

# ---------------------------------------------------------------------------------------------------------------
step "6. the JVM and the model on the same inputs (achates jvm-run, achates run), line by line"
explain <<'EOT'
Does the model do what the method does? For each method, `jvm-run` runs the compiled method on the JVM on every input
line, and `run` runs the model executable from step 5 on the same lines. Each prints one outcome per input, in one
canonical form, and the two files are compared line by line. The inputs include the edges of `int` (MIN, MAX, wrapping
sums), empty arrays, and the cases that throw. Look for: add(2147483647, 1) wrapping to -2147483648; sumBelow(65537)
wrapping negative; quotient by 0 throwing; quotient(MIN, -1) giving MIN with no exception.
EOT
# outcome <jvm|model line>: the part after the version tag, in plain words.
table() {
  paste -d '\t' "$1" "$2" "$3" | awk -F '\t' '
    function words(line,   s) {
      s = line; sub(/^\{"v":"[^"]*",/, "", s); sub(/\}$/, "", s)
      if (s ~ /^"throw":/) { gsub(/"throw":"java\.lang\.|"$/, "", s); return "throws " s }
      if (s ~ /^"ok":null,"post":\[\[/) { sub(/^"ok":null,"post":/, "post ", s); return s }
      sub(/^"ok":/, "", s); sub(/,"post":\[\]$/, "", s); return s
    }
    function args(line,   s) { s = line; sub(/^\{"v":"[^"]*","args":/, "", s); sub(/\}$/, "", s); return s }
    BEGIN { printf "%-38s %-38s %-38s %s\n", "inputs", "JVM result", "model result", "agree" }
    { printf "%-38s %-38s %-38s %s\n", args($1), words($2), words($3), ($2 == $3 ? "yes" : "NO") }'
}
total=0
nm=${#methods[@]}
i=0
for m in "${methods[@]}"; do
  i=$((i + 1))
  IFS='|' read -r id name writes <<< "$m"
  inputs="$d/inputs/$name.ndjson"
  jvm_args=(--no-cache --classpath="$out/classes" --method="$id" --inputs="$inputs")
  [ -n "$writes" ] && jvm_args+=(--writes="$writes")
  suffix=" > $out/runs/$name.jvm.ndjson"
  show_cmd "$achates" jvm-run "${jvm_args[@]}"
  "$achates" jvm-run "${jvm_args[@]}" < /dev/null > "$out/runs/$name.jvm.ndjson"
  suffix=" > $out/runs/$name.model.ndjson"
  show_cmd "$achates" run --lean-exe="$exe" --method="$id" --inputs="$inputs"
  "$achates" run --lean-exe="$exe" --method="$id" --inputs="$inputs" < /dev/null > "$out/runs/$name.model.ndjson"
  suffix=
  rows="$(wc -l < "$inputs")"
  if [ "$interactive" = 1 ]; then
    printf '\n  %s%s%s (%s, in demo/java-to-lean/out/runs/%s.{jvm,model}.ndjson)\n\n' "$bold" "$name" "$plain" "$id" "$name"
    table "$inputs" "$out/runs/$name.jvm.ndjson" "$out/runs/$name.model.ndjson" | indent
    printf '\n'
  fi
  if cmp -s "$out/runs/$name.jvm.ndjson" "$out/runs/$name.model.ndjson"; then
    printf '%-10s %3d inputs, JVM and model agree\n' "$name" "$rows"
    total=$((total + rows))
  else
    diff "$out/runs/$name.jvm.ndjson" "$out/runs/$name.model.ndjson" >&2 || true
    fail "$name: the JVM and the model differ"
  fi
  if [ "$interactive" = 1 ] && [ "$i" -lt "$nm" ]; then pause; fi
done
echo "all $total inputs agree (outputs in out/runs/)"
pause

# ---------------------------------------------------------------------------------------------------------------
proofs="$d/proofs"
no_cheats() {   # no sorry and no native_decide in the proofs: they would make a theorem cheap
  if grep -nE '(^|[^`A-Za-z_])(sorry|native_decide)([^`A-Za-z_]|$)' "$proofs/Proofs.lean"; then fail "Proofs.lean uses sorry or native_decide"; fi
}
build_proofs() {   # builds the proofs package, checks the log, and leaves it in $out/lake-proofs.log
  log="$out/lake-proofs.log"
  "$root/scripts/lake.sh" --root "$root" -C "$proofs" build < /dev/null > "$log" 2>&1 || { cat "$log" >&2; fail "lake build of the proofs"; }
  grep -q "declaration uses .sorry." "$log" && fail "a proof uses sorry"
  grep -qE '^(warning|error):' "$log" && fail "the proofs build printed a warning or an error"
  # What the theorems rest on: Lean's three standard axioms, and the axiom that bv_decide records for its own certificate.
  local bad
  bad="$(grep -oE "depends on axioms: \[.*\]" "$log" | sed 's/depends on axioms: \[//; s/\]$//' | tr ',' '\n' | sed 's/^ *//' \
          | grep -vE '^(propext|Classical\.choice|Quot\.sound|[A-Za-z_0-9.]+\._native\.bv_decide\.ax_[0-9_]+)$' || true)"
  [ -z "$bad" ] || fail "a theorem depends on an unexpected axiom: $bad"
  [ "$(grep -c "depends on axioms" "$log")" -ge 14 ] || fail "fewer axiom reports than theorems: was Proofs.lean built?"
}

step "7. the proofs, positive: Lean checks theorems about the generated functions (proofs/Proofs.lean)"
explain <<'EOT'
A test shows the model right on the inputs tried; a theorem says it for every input. Each theorem below is about the
function `achates lean` wrote (`demo.Demo.max`, ...), not a copy of it. A proof unfolds the function, rewrites the
runtime's operations with their equations (`Java.icmplt_def`, ...), and ends in plain arithmetic on bit vectors that
`omega`, `simp` or `bv_decide` settle. Three of the theorems, as written:
EOT
if [ "$interactive" = 1 ]; then
  artifact "$proofs/Proofs.lean" "max_ge (a branch), quotient_zero (an exception), sumBelow_small (the loop, by induction):"
  { lean_theorem "$proofs/Proofs.lean" max_ge; lean_theorem "$proofs/Proofs.lean" quotient_zero
    lean_theorem "$proofs/Proofs.lean" sumBelow_small; } | indent
  note "max_ge: for ALL a, b the result is one of them and at least both (signed). quotient_zero: dividing by 0 throws"
  note "ArithmeticException, for every a. sumBelow_small: for 0 <= n <= 1000 the loop returns n(n-1)/2 exactly; its"
  note "proof uses the loop's equation and one step proved by bv_decide (tri_succ)."
  printf '\n'
fi
no_cheats
show_text "scripts/lake.sh -C $proofs build"
build_proofs
if [ "$interactive" = 1 ]; then
  artifact "$out/lake-proofs.log" "Lean accepted every theorem of the file (a failed proof is an error and stops the build). The log has what"
  note "'#print axioms' printed at the end of Proofs.lean, here for two theorems:"
  printf '\n'
  grep -E "'(max_ge|sumBelow_small)' depends" "$out/lake-proofs.log" | sed 's/^info: //' | indent
  note ""
  note "propext, Classical.choice and Quot.sound are Lean's standard axioms. sumBelow_small also lists"
  note "tri_succ._native.bv_decide.ax_..., the axiom bv_decide records for the SAT certificate it checked (PLAN §13 counts"
  note "compiled bv_decide in the trusted base). No sorryAx: nothing is assumed without saying so. No sorry and no"
  note "native_decide anywhere in Proofs.lean (checked by this script)."
else
  grep -E "depends on axioms|^(warning|error)" "$log" | sed 's/^info: //' || true
fi
pause

# ---------------------------------------------------------------------------------------------------------------
step "8. the proofs, negative: false claims are refused, or refuted with a counterexample"
explain <<'EOT'
Plausible claims about Java code are often false, and a proof system must say so. Two ways to see it. (a) A claim
stated as the negation of the naive claim, and proved with a witness: Lean accepts it, and the witness is the
counterexample. (b) The naive claim itself, which Lean must refuse: a live, failed proof.

(a) Three refutations in Proofs.lean, as written (each says why in its comment):
EOT
if [ "$interactive" = 1 ]; then
  artifact "$proofs/Proofs.lean" "add_not_monotone, clamp_not_always_in_range, sumBelow_not_exact:"
  { lean_theorem "$proofs/Proofs.lean" add_not_monotone; lean_theorem "$proofs/Proofs.lean" clamp_not_always_in_range
    lean_theorem "$proofs/Proofs.lean" sumBelow_not_exact; } | indent
  note "Witnesses: add(2147483647, 1) wraps to -2147483648; clamp(5, 1, 0) has no value in the empty range 1..0;"
  note "sumBelow(65537) = 2147516416 passes Integer.MAX_VALUE and wraps (the JVM gave -2147450880 in step 6)."
  printf '\n'
  show_text "scripts/lake.sh -C $proofs build"
  build_proofs
  grep -E "'(add_not_monotone|clamp_not_always_in_range|sumBelow_not_exact)' depends" "$out/lake-proofs.log" | sed 's/^info: //' | indent
  note ""
  note "Lean built the file without an error: the three negations are proved, with Lean's standard axioms only."
  pause

  printf '\n  %s(b) a live failed proof%s\n\n' "$bold" "$plain"
  explain <<'EOT'
Now the claim itself: "adding a positive int makes it larger", about the generated `add`, proved by `bv_decide` (it turns
a statement about bit vectors into a SAT problem). The file proofs/Rejected.lean is not part of the Lake package, so
the package build never sees it. It is false, so Lean must refuse it, and bv_decide says for which inputs the claim fails.
EOT
  artifact "$proofs/Rejected.lean" "the false claim (signed comparisons: 0 < b is (0#32).slt b):"
  sed -n '/^theorem/,$p' "$proofs/Rejected.lean" | indent
  printf '\n'
fi

# Lean must refuse Rejected.lean, and say why. Failing to refuse it is a failure of the demo.
# Lake is started in lean/, not in proofs/: the environment Lake derives in proofs/ puts the generated package's .lake/build/bin first on PATH and
# its .lake/build/lib on LD_LIBRARY_PATH (measured), so the word `lean` and the libraries its process loads would be the package's to choose
# (M12-T7i, round 1, F1; docs/notes/m12-t7i.md). `env -C` gives lean the proofs' directory, and LEAN_PATH the two builds Rejected.lean imports
# from, absolute (lean reads them from proofs/): the checkout's first, as at the statement lister's start (Lake in proofs/ gives the generated
# package's first; the two hold no root in common), then the generated package's; the toolchain's library is lean's own, after them.
rej="$out/rejected.log"
show_text "scripts/lake.sh -C lean env env -C $root/$proofs LEAN_PATH=$root/lean/.lake/build/lib/lean:$root/$out/pkg/.lake/build/lib/lean lean Rejected.lean"
if "$root/scripts/lake.sh" --root "$root" -C "$root/lean" env env -C "$root/$proofs" "LEAN_PATH=$root/lean/.lake/build/lib/lean:$root/$out/pkg/.lake/build/lib/lean" lean Rejected.lean < /dev/null > "$rej" 2>&1; then
  cat "$rej" >&2; fail "Lean ACCEPTED proofs/Rejected.lean, which claims something false"
fi
grep -q 'counterexample' "$rej" || { cat "$rej" >&2; fail "Lean refused Rejected.lean but named no counterexample"; }
if [ "$interactive" = 1 ]; then
  artifact "$rej" "what Lean said (it exited with an error):"
  indent < "$rej"
else
  cat "$rej"
fi
# The counterexample, as signed ints, and what the JVM and the model answer on it.
cx_a="$(sed -n 's/^a = \([0-9][0-9]*\)#32$/\1/p' "$rej")"
cx_b="$(sed -n 's/^b = \([0-9][0-9]*\)#32$/\1/p' "$rej")"
{ [ -n "$cx_a" ] && [ -n "$cx_b" ]; } || fail "could not read a and b from the counterexample in $rej"
signed() { local v=$(( $1 & 4294967295 )); [ "$v" -ge 2147483648 ] && v=$(( v - 4294967296 )); echo "$v"; }
sa="$(signed "$cx_a")"; sb="$(signed "$cx_b")"; ss="$(signed $((sa + sb)))"
[ "$sb" -gt 0 ] && [ "$ss" -le "$sa" ] || fail "the counterexample a=$sa b=$sb does not refute the claim"
printf '{"v":"achates-value/0.1","args":[%s,%s]}\n{"v":"achates-value/0.1","args":[2147483647,1]}\n' "$sa" "$sb" > "$out/runs/rejected.ndjson"
add_id='demo.Demo#add(II)I'
"$achates" jvm-run --no-cache --classpath="$out/classes" --method="$add_id" --inputs="$out/runs/rejected.ndjson" < /dev/null > "$out/runs/rejected.jvm.ndjson"
"$achates" run --lean-exe="$exe" --method="$add_id" --inputs="$out/runs/rejected.ndjson" < /dev/null > "$out/runs/rejected.model.ndjson"
cmp -s "$out/runs/rejected.jvm.ndjson" "$out/runs/rejected.model.ndjson" || fail "the JVM and the model differ on the counterexample"
[ "$(sed -n '1s/.*"ok":\(-\{0,1\}[0-9]*\).*/\1/p' "$out/runs/rejected.jvm.ndjson")" = "$ss" ] || fail "the JVM did not wrap to $ss on the counterexample"
printf 'Lean refused the claim: add(%s, %s) = %s, not larger than %s (the JVM and the model agree)\n' "$sa" "$sb" "$ss" "$sa"
if [ "$interactive" = 1 ]; then
  cat <<EOT

  Lean refuses the proof and gives inputs for which the claim fails: a = $sa, b = $sb (the output has them as unsigned
  bit patterns, $cx_a and $cx_b). Then a + b = $((sa + sb)), which does not fit in 32 bits and wraps to $ss, below a.
  The JVM says the same. The commands below ran the real method and the model on these inputs, and on the case of
  step 6, add(2147483647, 1) (the outputs are in out/runs/rejected.*.ndjson):

EOT
  suffix=" > $out/runs/rejected.jvm.ndjson"
  show_cmd "$achates" jvm-run --no-cache --classpath="$out/classes" "--method=$add_id" "--inputs=$out/runs/rejected.ndjson"
  suffix=" > $out/runs/rejected.model.ndjson"
  show_cmd "$achates" run "--lean-exe=$exe" "--method=$add_id" "--inputs=$out/runs/rejected.ndjson"
  suffix=
  printf '\n'
  paste -d '\t' "$out/runs/rejected.ndjson" "$out/runs/rejected.jvm.ndjson" "$out/runs/rejected.model.ndjson" \
    | awk -F '\t' '{ a = $1; sub(/^.*"args":/, "", a); sub(/\}$/, "", a); j = $2; sub(/^.*"ok":/, "", j); sub(/,"post".*$/, "", j)
                     m = $3; sub(/^.*"ok":/, "", m); sub(/,"post".*$/, "", m)
                     printf "add%s  JVM: %s   model: %s\n", a, j, m }' | sed 's/,/, /; s/\[/(/; s/\]/)/' | indent
  cat <<'EOT'

  The claim is false at exactly the place the first part of the demo found it: Java's int addition wraps. Lean did
  not accept a proof of it, and no proof can exist; the true statement, add_eq (add a b = .ok (a + b), in BitVec 32),
  is what the proofs in step 7 use instead.
EOT
fi

printf '\nrun.sh: ok (%d methods: extracted, accepted, modeled, built, %d inputs agree, proofs check, the false claim is refused)\n' "${#methods[@]}" "$total"
