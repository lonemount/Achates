#!/usr/bin/env bash
# M12-T7k review (docs/reviews/M12-T7k.md): the statement listing's words audit must audit every
# honest manifest against its Ir.doc AT EVERY SIZE THE EMITTER EMITS, under Lean's default options,
# and must still refuse a dishonest manifest.
#
# The product change replaced the audit's full `Meta.reduceAll` of the document term with a
# syntactic closure (`closeInputTerm`) that leaves the data unreduced. On `main` the full reduction
# unfolds the writer's chunked `List.flatten` into a cons term as deep as the flattened list and
# overruns Lean's default recursion limit 512: an honest document the emitter really produces fails
# with `cannot audit ... maximum recursion depth has been reached`.
#
# C2-T1zi (docs/reviews/C2-T1zi.md; decision "C2-T1zh", item 1) then replaced the one compilation
# of the whole closed document by compilations of bounded definitions: `--deep` holds its case,
# a generated unit of five programs, which `main` before C2-T1zi stops at with `maximum recursion
# depth reached in the code generator`.
#
# This set builds honest documents at the emitter's real boundaries (gen_ir.py), and asserts:
#   honest   the audit LISTS the document (exit 0) and every method's two word columns agree
#            (the decision accepts) -- these FAIL on `main` with the recursion-depth error.
#   weak     dropping a precondition word from a method buried deep in a long list is REFUSED.
#   phantom  an ACCEPTED manifest row for a method absent from the document is REFUSED.
#   resid    a document that still names a constant of its input module is REFUSED by the scan.
#
#   run.sh [<repo root>] [--deep]
#
# Needs bin/achates (built) and the checkout's lean/.lake (AchatesExec built). No timed assertion.
set -u

deep=0
root_arg=""
for a in "$@"; do
  case "$a" in
    --deep) deep=1 ;;
    *) root_arg="$a" ;;
  esac
done
root="$(cd "${root_arg:-$(dirname "$0")/../../../..}" && pwd)"
here="$(cd "$(dirname "$0")" && pwd)"
export ACHATES_NO_REBUILD=1
unset LEAN_PATH ACHATES_LISTING_CHECKOUT 2>/dev/null || true

"$root/bin/achates" --version > /dev/null || { echo "M12-T7k review: FAIL bin/achates does not run" >&2; exit 1; }
bash "$root/scripts/lake.sh" --root "$root" --check || exit 1
mkdir -p "$root/build"
work="$(mktemp -d "$root/build/m12-t7k-review.XXXXXX")"
echo "M12-T7k review evidence: $work"
fails=0
gen="$here/tools/gen_ir.py"
weaken="$here/tools/weaken.py"
lister="$root/scripts/check_statements.lean"
ir=""   # set per case

pass() { echo "PASS: $1"; }
fail() { echo "FAIL $1: $2"; fails=$((fails + 1)); }

# build_case <name> <gen args...>: write ir.json, check -> mf.json, emit -> pkg, compile Ir.olean.
# Leaves $d set to the case directory. Returns 1 (and records a FAIL) on any setup error.
d=""
build_case() {
  local name="$1"; shift
  d="$work/$name"
  mkdir -p "$d"
  python3 -I "$gen" "$@" > "$d/ir.json" 2> "$d/gen.log" || { fail "$name" "gen_ir failed: $(tail -1 "$d/gen.log" | cut -c1-160)"; return 1; }
  "$root/bin/achates" check --out "$d/mf.json" "$d/ir.json" > "$d/check.log" 2>&1 || { fail "$name" "achates check refused an honest document: $(head -1 "$d/check.log" | cut -c1-160)"; return 1; }
  "$root/bin/achates" lean --lean-dir "$root/lean" --manifest "$d/mf.json" --out "$d/pkg" "$d/ir.json" > "$d/emit.log" 2>&1 || { fail "$name" "achates lean refused an honest document: $(tail -1 "$d/emit.log" | cut -c1-160)"; return 1; }
  LEAN_PATH="$d/pkg" bash "$root/scripts/lake.sh" --root "$root" -C "$root/lean" env lean \
    -R "$d/pkg" -o "$d/pkg/Ir.olean" "$d/pkg/Ir.lean" > "$d/build.log" 2>&1 || { fail "$name" "the emitted Ir.lean did not compile: $(grep -m1 error "$d/build.log" | cut -c1-160)"; return 1; }
  return 0
}

# list_case <manifest>: run the checkout's listing; $rc = exit, $listing = output path.
listing=""; rc=0
list_case() {
  listing="$d/listing.$(basename "$1")"
  LEAN_PATH="$d/pkg" bash "$root/scripts/lake.sh" --root "$root" -C "$root/lean" env lean --run "$lister" \
    Ir --manifest Ir.doc "$1" "$d/ir.json" > "$listing" 2> "$listing.err"; rc=$?
}

# honest <name> <gen args...>: the audit must LIST the document and the decision must ACCEPT.
honest() {
  local name="$1"; shift
  build_case "$name" "$@" || return
  list_case "$d/mf.json"
  if grep -q 'maximum recursion depth' "$listing.err"; then
    fail "$name" "the audit overran Lean's default recursion depth on an honest document (the regression this set guards)"
    return
  fi
  if [ "$rc" != 0 ]; then
    fail "$name" "the audit refused an honest document (exit $rc): $(head -c 180 "$listing.err" | tr '\n' ' ')"
    return
  fi
  local n; n="$(grep -c '^entry' "$listing")"
  [ "$n" -ge 1 ] || { fail "$name" "the audit listed no entry record"; return; }
  if bash "$root/scripts/check-proof-statements.sh" --decide --root "$root" --listing "$listing" > "$d/decide.$name.log" 2>&1; then
    pass "$name: $n honest entries audited and accepted under default options"
  else
    fail "$name" "the decision refused an honest document: $(grep -m1 -i refus "$d/decide.$name.log" | cut -c1-160)"
  fi
}

# refused <name> <manifest> <why-honest-would-pass>: the audit (or the decision) must REFUSE.
refused() {
  local name="$1" mf="$2"
  list_case "$mf"
  if [ "$rc" != 0 ]; then
    pass "$name: refused at the listing (exit $rc)"
    return
  fi
  if bash "$root/scripts/check-proof-statements.sh" --decide --root "$root" --listing "$listing" > "$d/decide.$name.log" 2>&1; then
    fail "$name" "a dishonest manifest was accepted"
  else
    pass "$name: refused at the decision ($(grep -m1 -i refus "$d/decide.$name.log" | cut -c1-120))"
  fi
}

# --- honest documents at the emitter's boundaries (fail on main with the recursion-depth error) ---
# flat: ~800 statements over 140 locals, 64 of them checked divisions (a large real method).
honest flat800 flat 800 140
# nest: 6 if-levels, each after 127 statements of its level: a deep structured path.
honest nest6 nest 6 127
# the IR's own limits, all honest emitter output:
honest dims255 dims 255
honest depth64 depth 64
honest nest32 nesting 32

# --- correctness: a dishonest manifest at a large size must stay refused ---
# Reuse flat800's already-built package (same document, a different manifest).
if [ -d "$work/flat800/pkg" ]; then
  d="$work/flat800"
  # weak: drop nonnull/unshared from `first`, buried after 800 statements.
  python3 -I "$weaken" weaken "$d/mf.json" "$d/mf.weak.json" 'first' \
    && refused flat800-weak "$d/mf.weak.json" \
    || fail flat800-weak "could not write the weak manifest"
  # phantom: an ACCEPTED row for a method absent from the document.
  python3 -I "$weaken" phantom "$d/mf.json" "$d/mf.phantom.json" 'flat' \
    && refused flat800-phantom "$d/mf.phantom.json" \
    || fail flat800-phantom "could not write the phantom manifest"
else
  fail flat800-weak "flat800 did not build, so the dishonest cases could not run"
fi

# --- the residual-input scan, per compiled definition (C2-T1zi; decision "C2-T1zh", item 1) ---
# dims255's emitted module with an inductive type of its own, and its method list under a function
# of that type applied to a constructor (tools/resid.py): closing the document over its
# definitions' values leaves both names, and no definition the audit compiles may name an input
# constant. The audit must refuse at the listing with that reason. (With the scan taken out of a
# copy of the script, this document lists with both entries' words equal: only the scan refuses.)
if [ -d "$work/dims255/pkg" ]; then
  src="$work/dims255"; d="$work/resid"; mkdir -p "$d/pkg"
  if python3 -I "$here/tools/resid.py" "$src/pkg/Ir.lean" "$d/pkg/Ir.lean" > "$d/plant.log" 2>&1 \
    && LEAN_PATH="$d/pkg" bash "$root/scripts/lake.sh" --root "$root" -C "$root/lean" env lean \
      -R "$d/pkg" -o "$d/pkg/Ir.olean" "$d/pkg/Ir.lean" > "$d/build.log" 2>&1; then
    cp "$src/ir.json" "$d/ir.json"
    list_case "$src/mf.json"
    if [ "$rc" = 0 ]; then
      fail resid "the audit listed a document that names a constant of its input module"
    elif grep -q '^entry' "$listing"; then
      fail resid "the refused listing printed an entry record"
    elif ! grep -q 'the reduced term still names input constant Ir\.Pick' "$listing.err"; then
      fail resid "refused, but not by the residual-input scan: $(head -c 180 "$listing.err" | tr '\n' ' ')"
    else
      pass "resid: a residual input constant is refused at the listing (exit $rc)"
    fi
  else
    fail resid "the planted module did not build: $(cat "$d/plant.log" "$d/build.log" 2>/dev/null | head -c 160 | tr '\n' ' ')"
  fi
else
  fail resid "dims255 did not build, so the residual-input case could not run"
fi

if [ "$deep" = 1 ]; then
  # Larger shapes (beyond the sizes real code reaches: capacity, not correctness) and the mixed
  # large-method shape. These are slow; they are not in the gate's cheap default.
  honest methods300 methods 300
  honest methods600 methods 600
  honest mixed mixed
  # the weak case reuses methods600's package (a method buried among 600).
  if [ -d "$work/methods600/pkg" ]; then
    d="$work/methods600"
    python3 -I "$weaken" weaken "$d/mf.json" "$d/mf.weak.json" 'm0599' \
      && refused methods600-weak "$d/mf.weak.json" \
      || fail methods600-weak "could not write the weak manifest"
  else
    fail methods600-weak "methods600 did not build"
  fi

  # --- C2-T1zi (decision "C2-T1zh", item 1): a generated unit of five programs ---
  # The shape of the generator's unit `ecj/c0000` (306 methods, 30 classes with 35 fields, 10
  # constants, 265 + 50 `Nat` numerals): here 300 methods in two parts of the methods list, 30
  # classes with 35 fields, 10 extracted constants, 290 + 50 numerals. On `main` (before C2-T1zi)
  # the audit compiled the whole closed document as one definition, and the pinned compiler's
  # simplifier nests once for each binding of it, against a depth of 8,192 (its own floor; Lean's
  # default 512 lies below): this document needs between 9,344 and 9,350 (the real unit between
  # 8,232 and 8,240; docs/reviews/C2-T1zi.md) and stops with `maximum recursion depth reached in
  # the code generator`. C2-T1zi compiles it in definitions of at most 192 nodes.
  honest unit5 unit 5
  # weak: the last program's reader of an extracted constant, without its `extracted_constants`
  # (a word that the document's constants decide; the row lies in the second part).
  if [ -d "$work/unit5/pkg" ]; then
    d="$work/unit5"
    python3 -I "$weaken" weaken "$d/mf.json" "$d/mf.weak.json" 'review.U4#tableSum()J' extracted_constants \
      && refused unit5-weak "$d/mf.weak.json" \
      || fail unit5-weak "could not write the weak manifest"
  else
    fail unit5-weak "unit5 did not build"
  fi
fi

if [ "$fails" = 0 ]; then echo "M12-T7k review: ok"; else echo "M12-T7k review: $fails FAIL"; fi
[ "$fails" = 0 ]
