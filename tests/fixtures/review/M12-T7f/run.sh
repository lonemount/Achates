#!/usr/bin/env bash
# M12-T7f review (docs/reviews/M12-T7f.md): the statement listing runs no code of a module it
# lists, and the words audit's document is evaluated from its kernel term, never through a
# module's compiled code (plan/M12-tasks.md "M12-T7f", route 3).
#
# The property this set defends: `scripts/check_statements.lean`'s words audit must evaluate the
# document that is the KERNEL VALUE of `Ir.doc`, and must run no compiled code of the input
# module. `Meta.reduceAll` breaks this two ways:
#   F1  a document term that names `Lean.reduceBool`/`Lean.reduceNat` makes `reduceAll` natively
#       evaluate the input constant -- it runs the module's compiled code. For `reduceBool` the
#       residual-constant check does not even notice (the native result drops the name), so the
#       listing is accepted.
#   F2  a document whose `methods` is a function with a hand-written `_sunfold` auxiliary is
#       reduced by elaborator smart unfolding to the `_sunfold` body, which need not equal the
#       kernel value. The audit then compares the manifest against the words of a DIFFERENT
#       document, so a manifest that understates a method's preconditions is accepted.
#
# Each case builds a standalone input module `Ir` (importing only AchatesExec.Sem) with
# `tools/plant_docs.py`, runs the checkout's lister through `scripts/lake.sh`, and asserts the
# faithful behaviour: no plant code runs, and a lying manifest is refused. A case FAILS on a
# branch where `reduceAll` is used without disabling native reduction and smart unfolding.
#
#   run.sh [<repo root>]
#
# Needs bin/achates (built) and the checkout's lean/.lake (AchatesExec built). No timed assertion.
set -u
root="$(cd "${1:-$(dirname "$0")/../../../..}" && pwd)"
here="$(cd "$(dirname "$0")" && pwd)"
export ACHATES_NO_REBUILD=1
unset LEAN_PATH ACHATES_LISTING_CHECKOUT 2>/dev/null || true

"$root/bin/achates" --version > /dev/null || { echo "M12-T7f review: FAIL bin/achates does not run" >&2; exit 1; }
bash "$root/scripts/lake.sh" --root "$root" --check || exit 1
mkdir -p "$root/build"
work="$(mktemp -d "$root/build/m12-t7f-review.XXXXXX")"
echo "M12-T7f review evidence: $work"
fails=0
pass() { echo "PASS: $1"; }
fail() { echo "FAIL $1: $2"; fails=$((fails + 1)); }

lister="$root/scripts/check_statements.lean"
ir="$here/inputs/words.ir.json"
honest="$work/honest.manifest.json"
weak="$work/weak.manifest.json"

# The honest manifest (the checker's) and a base package (the emitter's, for the record literals).
"$root/bin/achates" check --out "$honest" "$ir" > "$work/check.log" 2>&1 &&
  "$root/bin/achates" lean --lean-dir "$root/lean" --manifest "$honest" --out "$work/base" "$ir" > "$work/emit.log" 2>&1 ||
  { echo "FAIL setup: honest manifest/base not written (see $work/check.log, $work/emit.log)"; echo "M12-T7f review: 1 FAIL"; exit 1; }
python3 -I "$here/tools/weaken_manifest.py" "$honest" "$weak" ||
  { echo "FAIL setup: weak manifest not written"; echo "M12-T7f review: 1 FAIL"; exit 1; }

# build_plant <kind> <dir>: assemble and compile the plant module(s); 0 on a clean build.
# A kind that ships a second input module (Helper.lean) is compiled first so that `Ir`
# can import it.
build_plant() {
  local kind="$1" dir="$2"
  python3 -I "$here/tools/plant_docs.py" "$work/base/Ir.lean" "$dir" "$kind" > "$dir.plant.log" 2>&1 || return 1
  if [ -f "$dir/Helper.lean" ]; then
    LEAN_PATH="$dir" bash "$root/scripts/lake.sh" --root "$root" -C "$root/lean" env lean \
      -R "$dir" -o "$dir/Helper.olean" "$dir/Helper.lean" > "$dir.helper.build.log" 2>&1 || return 1
  fi
  LEAN_PATH="$dir" bash "$root/scripts/lake.sh" --root "$root" -C "$root/lean" env lean \
    -R "$dir" -o "$dir/Ir.olean" "$dir/Ir.lean" > "$dir.build.log" 2>&1
}

# run_lister <dir> <manifest> <out> <err>: the checkout's listing of the plant's `Ir`.
run_lister() {
  LEAN_PATH="$1" bash "$root/scripts/lake.sh" --root "$root" -C "$root/lean" env lean --run "$lister" \
    Ir --manifest Ir.doc "$2" "$ir" > "$3" 2> "$4"
}

# F1/F3: native reduction. The lister must refuse (its term is not its code) and run no plant code.
#   reducebool/reducenat  the native-reduction call is named directly in the suite module's `doc`.
#   helper (round 2, F3)  the call is one level down, in a SECOND input module's def that `doc`
#                         references; the closure walk descended only into the suite module.
#   fieldtype (round 2)   the call is in a structure FIELD TYPE, which the walk never inspected
#                         (it read `.value.getUsedConstants` only).
#   ofreducebool/         (round 3) the native-reduction trigger reaches `reduceAll` only through
#   ofreducenat           the axiom `Lean.ofReduceBool`/`Lean.ofReduceNat`: the NAME in `doc`'s
#                         closure is the axiom, whose TYPE latently contains `reduceBool`/`reduceNat`
#                         applied to the input constant. `tvCompiledApart?` refuses `reduceBool`/
#                         `reduceNat` only, so the words audit reduces the term and `reduceNative?`
#                         runs the input module's compiled code; the complete `inputNativeReduction?`
#                         scan (which does list the `ofReduce` bridges) runs only AFTER the audit.
for kind in reducebool reducenat helper fieldtype ofreducebool ofreducenat; do
  dir="$work/$kind"
  if ! build_plant "$kind" "$dir"; then
    fail "$kind" "the plant module did not compile: $(tail -1 "$dir.build.log" | cut -c1-160)"; continue
  fi
  run_lister "$dir" "$honest" "$dir/listing" "$dir/listing.err"; rc=$?
  ran=no; grep -qF 'M12-T7f-PLANT' "$dir/listing.err" && ran=yes
  if [ "$ran" = yes ]; then
    fail "$kind" "input-module compiled code ran during the words audit (native reduction)"
  elif [ "$rc" = 0 ]; then
    fail "$kind" "the listing accepted a document whose term invokes native reduction (exit 0)"
  else
    pass "$kind: native reduction refused (exit $rc), no plant code ran"
  fi
done

# F2: smart unfolding. The lister lists, but the decision must refuse the weak manifest, because
# a faithful audit computes Sem.expectedWords from the strong kernel value of doc.
dir="$work/sunfold"
if ! build_plant sunfold "$dir"; then
  fail "sunfold" "the plant module did not compile: $(tail -1 "$dir.build.log" | cut -c1-160)"
else
  run_lister "$dir" "$weak" "$dir/listing" "$dir/listing.err"; lrc=$?
  if grep -qF 'M12-T7f-PLANT' "$dir/listing.err"; then
    fail "sunfold" "plant code ran during the words audit"
  elif [ "$lrc" != 0 ]; then
    # A lister that refuses the document outright (e.g. because reduceAll was replaced by a
    # faithful route that rejects the _sunfold divergence) is also correct.
    grep -qF 'is not inert' "$dir/listing.err" && { pass "sunfold: refused before listing (exit $lrc)"; } || \
      pass "sunfold: document refused (exit $lrc), no forgery accepted"
  else
    dec=0; bash "$root/scripts/check-proof-statements.sh" --decide --root "$root" \
      --listing "$dir/listing" > "$dir/decide.log" 2>&1 || dec=$?
    if [ "$dec" = 0 ]; then
      fail "sunfold" "the audit accepted a manifest that understates first()'s preconditions; the document it evaluated was the _sunfold twin, not the kernel value of doc"
    elif grep -q 'Sem.expectedWords gives nonnull(0),unshared(0)' "$dir/decide.log"; then
      pass "sunfold: the strong kernel value of doc was audited; the weak manifest was refused (exit $dec)"
    else
      fail "sunfold" "the decision did not accept, but not on the first() words mismatch (exit $dec): $(grep -m1 . "$dir/decide.log" | cut -c1-160)"
    fi
  fi
fi

if [ "$fails" = 0 ]; then echo "M12-T7f review: ok"; else echo "M12-T7f review: $fails FAIL"; fi
[ "$fails" = 0 ]
