#!/usr/bin/env bash
# C2-T1n review: the validation check's capacity restored by construction (decision "C2-T1m", item 1, and the decisions that
# amend it to "C2-T1zj"): `TvEmitter` writes library commands above the theorems of `Tv.lean`, each over a bounded part, and
# `achates_tv` reads what they computed.
# The property: every theorem `<fn>.tv` that builds states what the validation check (lean/AchatesProof/TvCheck, unchanged)
# builds from the manifest and the document, and is checked by the kernel with the three standard axioms; what the commands
# add to the `Tv` module are `_tv_data_<n>` definitions and lemmas without a declaration range, never an axiom, an option
# or an equation of a model realized by the validation; a document of valid IR whose methods the emitter marks covered
# builds and validates; a document or a block above the validation's bounds has its records `document.size` or
# `call.component`, no theorem, and the check accepts it uncovered.
#   run.sh [--deep] [<repo root>]
# Part 1 (gate), the library's text: tools/judge.py static (no option but the linters' and autoImplicit, no heartbeat call,
#   no trusted evaluation, no `keyByteLimit`; every auxiliary lemma added under commitIfNoEx with Elab.async off).
# Part 2, finding F1 of round 1 (tools/gen_handles.py): a class named `callee:rv.M`, which docs/ir-spec.md 2.2 admits,
#   beside a marker helper that calls rv.M#t(I)I. Gate: no handle of `Tv.lean` is installed twice. --deep: the package
#   builds and its three accepted methods validate, as its plain twin's (class `calleeXrv.M`); and the document edited
#   after its package was written (the twin's package with the `Ir.lean` of the document whose rv.M#t adds 3, not 1): the
#   theorems of rv.M#t and of its caller through the helper fail at their own proof, the other closes.
# Part 3 (gate), the document's bounds at their cheapest shapes, no Lean build (decision "C2-T1zh", item 5: "with no larger
#   probe built"; tools/gen_bounds.py): 512 theorems and 513; 2,048 class-side names and 2,049.
# Part 4 (--deep), order (probes/Uni.java): methods, constants and classes whose names sort one way by their UTF-8 bytes
#   (the IR's order, V-DOC-2 and V-CST-1) and the other way by UTF-16 units (Java's own String order), a call cycle among
#   them: seven theorems validate.
# Part 5 (--deep), the cycle part at the validation's bound (expected/cycles.tsv; task item 5, decisions "C2-T1zb", item 2,
#   "C2-T1zd", item 3, and "C2-T1ze", item 3): within the bound and at each of the three limits every theorem validates;
#   one past each, every method of the block is `call.component`, its caller uncovered by the coverage rule, no theorem,
#   and the check accepts the package uncovered. Shapes within decision "C2-T1zb"'s envelope and real shapes only.
# Part 6 (--deep), an activation above one part (tools/gen_tree.py 8 40): `top` reaches 329 methods through eight callers
#   of forty leaves each (forty calls a body, the size scope's real size); 329 theorems, above the 256 from which the
#   emitter joins the pending checks every eight theorems: all validate.
# Every package built in parts 2 and 4 to 6 also has the declarations of its `Tv` module listed (tools/kinds.lean) and
#   judged (tools/judge.py kinds).
# No timed assertion. The gate's part is about 25 CPU seconds; --deep about 25 minutes (its checks reach 5 GB).
# Needs java, javac, python3, bin/achates (built) and the checkout's lean/.lake (AchatesProof built).
set -u
deep=0
[ "${1:-}" = "--deep" ] && { deep=1; shift; }
root="$(cd "${1:-$(dirname "$0")/../../../..}" && pwd)"
here="$(cd "$(dirname "$0")" && pwd)"
for t in java javac python3; do
  command -v "$t" > /dev/null || { echo "C2-T1n review: FAIL $t is not on PATH" >&2; exit 1; }
done
bash "$root/scripts/lake.sh" --root "$root" --check || exit 1
export ACHATES_NO_REBUILD=1
A="$root/bin/achates"
"$A" --version > /dev/null || { echo "C2-T1n review: FAIL bin/achates does not run" >&2; exit 1; }
mkdir -p "$root/build"
work="$(mktemp -d "$root/build/c2-t1n-review.XXXXXX")"
echo "C2-T1n review evidence: $work"
fails=0
pass() { echo "PASS: $1"; }
fail() { echo "FAIL $1: $2"; fails=$((fails + 1)); }
judge() { python3 -I "$here/tools/judge.py" "$@"; }
# said <name> <judge arguments>: one judge, its line
said() { local name="$1" line; shift; line="$(judge "$@" 2>&1)" && pass "${line#ok }" || fail "$name" "${line#FAIL }"; }

# emit <dir>: `achates check` and `achates lean` of <dir>/ir.json; the package is <dir>/pkg
emit() {
  local d="$1"
  "$A" check --out "$d/mf.json" "$d/ir.json" > "$d/check.out" 2>&1 || { fail "$(basename "$d")" "achates check: $(tail -1 "$d/check.out" | cut -c1-200)"; return 1; }
  "$A" lean --manifest="$d/mf.json" --out="$d/pkg" "$d/ir.json" > "$d/lean.out" 2>&1 || { fail "$(basename "$d")" "achates lean: $(head -1 "$d/lean.out" | cut -c1-200)"; return 1; }
}
# extract <dir> <class path> <ids file>
extract() {
  local d="$1" cp="$2" e=() id
  while IFS= read -r id; do [ -n "$id" ] && e+=(--entry "$id"); done < "$3"
  "$A" extract --compiler javac --classpath "$cp" "${e[@]}" --out "$d/ir.json" > "$d/extract.out" 2>&1 ||
    { fail "$(basename "$d")" "achates extract: $(tail -1 "$d/extract.out" | cut -c1-200)"; return 1; }
}
build() { bash "$root/scripts/lake.sh" --root "$root" -C "$1/pkg" build Tv > "$1/build.out" 2>&1; }
# validates <dir> <name> <accepted> <validated> <uncovered>: the package builds and the validation check says so
validates() {
  local d="$1" name="$2" want="tv-check: $3 accepted, $4 validated, $5 uncovered" rc line
  build "$d" || { fail "$name" "the package does not build: $(grep -m1 'error' "$d/build.out" | cut -c1-200) (see $d/build.out)"; return 1; }
  bash "$root/scripts/tv-check.sh" --package "$d/pkg" --manifest "$d/mf.json" --ir "$d/ir.json" > "$d/tvcheck.out" 2> "$d/tvcheck.err"; rc=$?
  line="$(tail -1 "$d/tvcheck.out")"
  [ "$rc" = 0 ] && [ "$line" = "$want" ] && pass "$name: ${line#tv-check: }" ||
    { fail "$name" "the validation check exits $rc, '$line', expected '$want' (see $d/tvcheck.out)"; return 1; }
}
# kinds <dir> <name>: the declarations of the built `Tv` module
kinds() {
  local d="$1"
  ( cd "$d/pkg" && bash "$root/scripts/lake.sh" --root "$root" -C . env lean --run "$here/tools/kinds.lean" ) > "$d/kinds.out" 2> "$d/kinds.err" ||
    { fail "kinds $2" "tools/kinds.lean does not run (see $d/kinds.err)"; return; }
  said "kinds $2" kinds "$d/kinds.out" "$d/pkg/Tv.lean"
}

# ---- Part 1: the library's text.
said static static "$root"

# ---- Part 2: F1, a class named `callee:<class>`.
mkdir -p "$work/colon" "$work/plain"
python3 -I "$here/tools/gen_handles.py" "$work/colon/ir.json" 'callee:rv.M'
if emit "$work/colon"; then
  said "F1 handles" handles "$work/colon/pkg/Tv.lean"
  said "header" header "$work/colon/pkg/Tv.lean"
  [ "$(grep -c '^-- tv-covered: yes$' "$work/colon/pkg/Tv.lean")" = 3 ] && pass "F1: the three accepted methods are marked covered" ||
    fail "F1 records" "the document's three accepted methods are not all marked covered"
  if [ "$deep" = 1 ]; then validates "$work/colon" "F1 the class callee:rv.M" 3 3 0 && kinds "$work/colon" "F1"; fi
fi
if [ "$deep" = 1 ]; then
  python3 -I "$here/tools/gen_handles.py" "$work/plain/ir.json" 'calleeXrv.M'
  if emit "$work/plain" && validates "$work/plain" "F1's plain twin, the class calleeXrv.M" 3 3 0; then
    kinds "$work/plain" "plain twin"
    # the document edited after its package was written: the twin's package, the Ir.lean of the document whose rv.M#t adds 3
    mkdir -p "$work/edited" "$work/stale/pkg"
    python3 -I "$here/tools/gen_handles.py" "$work/edited/ir.json" 'calleeXrv.M' 3
    if emit "$work/edited"; then
      for f in "$work/plain/pkg"/*; do cp -r "$f" "$work/stale/pkg/"; done
      cmp -s "$work/edited/pkg/Tv.lean" "$work/plain/pkg/Tv.lean" || fail "stale" "the edited document's Tv.lean is not the twin's: the plant is not the one described"
      cp "$work/edited/pkg/Ir.lean" "$work/stale/pkg/Ir.lean"
      grep -o '^theorem [^ ]*' "$work/stale/pkg/Tv.lean" | sed 's/^theorem /#print axioms /' >> "$work/stale/pkg/Tv.lean"
      build "$work/stale"
      said "the document edited under its package" axioms "$work/stale/build.out" 'calleeXrv.M.t.tv' 'rv.M.t.tv,rv.M.use.tv'
    fi
  fi
fi

# ---- Part 3: the document's bounds, emitted only.
bound() {
  local d="$work/b-$1-$2"
  mkdir -p "$d"
  python3 -I "$here/tools/gen_bounds.py" "$d/ir.json" "$1" "$2"
  emit "$d" && said "bound $1 $2" bound "$d/pkg/Tv.lean" "$3" "$4"
}
bound methods 512 covered 512
bound methods 513 size 513
bound classes 2047 covered 257
bound classes 2048 size 257

if [ "$deep" = 1 ]; then
  # ---- Part 4: order.
  mkdir -p "$work/uni"
  if javac -J-XX:TieredStopAtLevel=1 -encoding UTF-8 -g -d "$work/uni/cls" "$here/probes/Uni.java" 2> "$work/uni/javac.err"; then
    printf '%s\n' 'Uni#fＡ(I)I' 'Uni#f𝐀(I)I' 'Uni#run(I)I' 'Uni#gＡ(I)I' 'Uni#g𝐀(I)I' 'UniＡ#at(I)I' 'Uni𝐀#at(I)I' > "$work/uni/ids"
    extract "$work/uni" "$work/uni/cls" "$work/uni/ids" && emit "$work/uni" &&
      validates "$work/uni" "order: names that sort apart by UTF-8 bytes and by UTF-16 units" 7 7 0 && kinds "$work/uni" "order"
  else fail "order" "probes/Uni.java does not compile (see $work/uni/javac.err)"; fi

  # ---- Part 5: the cycle part at the validation's bound.
  mkdir -p "$work/cyc/src" "$work/cyc/in" "$work/cyc/past"
  : > "$work/cyc/in/ids"; : > "$work/cyc/past/ids"
  while IFS=$'\t' read -r cls side gen args _; do
    case "$cls" in '#'*|'') continue ;; esac
    # shellcheck disable=SC2086
    if [ "$gen" = cycle ]; then
      set -- $args
      python3 -I "$here/tools/gen_cycle.py" "$cls" "$1" "$2" "$3" "$4" "$work/cyc/src/$cls.java" >> "$work/cyc/$side/ids"
    else
      set -- $args
      python3 -I "$root/tests/fixtures/review/C2-T1w/tools/gen_live.py" "$cls" "$1" "$2" "$work/cyc/src/$cls.java" "$3"
      printf 'public class %sCaller { public static int caller(int n) { return %s.run(n); } }\n' "$cls" "$cls" > "$work/cyc/src/${cls}Caller.java"
      printf '%s\n' "$cls#run(I)I" "${cls}Caller#caller(I)I" >> "$work/cyc/$side/ids"
    fi
  done < "$here/expected/cycles.tsv"
  if javac -J-XX:TieredStopAtLevel=1 -g -d "$work/cyc/cls" "$work/cyc/src"/*.java 2> "$work/cyc/javac.err"; then
    for side in in past; do
      d="$work/cyc/$side"
      extract "$d" "$work/cyc/cls" "$d/ids" && emit "$d" || continue
      said "cycle faces $side" records "$d/pkg/Tv.lean" "$d/ids" "$side"
      n="$(grep -c . "$d/ids")"
      if [ "$side" = in ]; then validates "$d" "cycle faces within the bound and at the three limits" "$n" "$n" 0 && kinds "$d" "cycle faces"
      else validates "$d" "cycle faces one past each" "$n" 0 "$n"; fi
    done
  else fail "cycle faces" "the generated programs do not compile (see $work/cyc/javac.err)"; fi

  # ---- Part 6: an activation above one part.
  mkdir -p "$work/tree/src"
  python3 -I "$here/tools/gen_tree.py" "$work/tree/src/Tree.java" 8 40 > "$work/tree/ids"
  if javac -J-XX:TieredStopAtLevel=1 -g -d "$work/tree/cls" "$work/tree/src/Tree.java" 2> "$work/tree/javac.err"; then
    if extract "$work/tree" "$work/tree/cls" "$work/tree/ids" && emit "$work/tree"; then
      [ "$(grep -c '^achates_tv_active_join ' "$work/tree/pkg/Tv.lean")" -ge 1 ] && [ "$(grep -c '^achates_tv_checked ' "$work/tree/pkg/Tv.lean")" -ge 1 ] ||
        fail "tree" "the document does not reach what it is for: no joined activation, or no joined check"
      validates "$work/tree" "an activation of 329 methods, 329 theorems" 329 329 0 && kinds "$work/tree" "tree"
    fi
  else fail "tree" "the generated program does not compile (see $work/tree/javac.err)"; fi
fi

if [ "$fails" = 0 ]; then rm -rf "$work"; echo "C2-T1n review: ok"; else echo "C2-T1n review: $fails FAILED (evidence kept: $work)"; exit 1; fi
