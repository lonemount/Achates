#!/usr/bin/env bash
# M12-T6a round 1 (docs/reviews/M12-T6a.md): the products of the proof suite and the scripts that write, list and judge them.
# The property: a product in the suite is exactly what the tools generate, and the checks pass only when every Sem.tv theorem
# says what the entry requires. Eight plants, each named below; the set fails on any FAIL line. No timed assertions.
#   run.sh [<repo root>]
# Needs bin/achates (built), javac of the pinned JDK, and the checkout's lean/.lake (AchatesProof built; scripts/lake.sh --check).
set -u
root="$(cd "${1:-$(dirname "$0")/../../../..}" && pwd)"
here="$(cd "$(dirname "$0")" && pwd)"
export ACHATES_NO_REBUILD=1
"$root/bin/achates" --version > /dev/null || { echo "M12-T6a review: FAIL bin/achates does not run" >&2; exit 1; }
bash "$root/scripts/lake.sh" --root "$root" --check || exit 1
mkdir -p "$root/build"
work="$(mktemp -d "$root/build/m12-t6a-review.XXXXXX")"
echo "M12-T6a review evidence: $work"
fails=0
pass() { echo "PASS: $1"; }
fail() { echo "FAIL $1: $2"; fails=$((fails + 1)); }
model=lean/ProofRegression/Models/java/tricky/AlgoGcdIter
gold_ir=tests/fixtures/expected/ir/javac/java/tricky
gold_mf=tests/fixtures/expected/manifest/javac/java/tricky

# scratch_root <dir>: a bare root with an empty suite root and the AchatesExec.Sem stub the model rewrite looks for.
scratch_root() {
  mkdir -p "$1/lean/ProofRegression" "$1/lean/AchatesExec" "$1/$gold_ir" "$1/$gold_mf" "$1/docs/promise"
  : > "$1/lean/AchatesExec/Sem.lean"
  printf 'import AchatesProof\n' > "$1/lean/ProofRegression.lean"
  cp "$root/docs/promise/proof-templates.md" "$1/docs/promise/"
}

# ---- P1 (pin, item 5): a product under lean/.lake with no source module is refused by name before anything runs ----
p1="$work/p1"; mkdir -p "$p1/lean/ProofRegression" "$p1/lean/.lake/build/lib/lean/ProofRegression/Models/java/tricky/Gone" "$p1/lean/.lake/build/ir/ProofRegression/Models/java/tricky/Gone"
: > "$p1/lean/ProofRegression.lean"
: > "$p1/lean/.lake/build/lib/lean/ProofRegression/Models/java/tricky/Gone/Tv.olean"
: > "$p1/lean/.lake/build/ir/ProofRegression/Models/java/tricky/Gone/Tv.c"
bash "$root/scripts/proofs.sh" --root "$p1" > "$p1/out.txt" 2> "$p1/err.txt"; rc=$?
if [ "$rc" = 1 ] && grep -qF 'stale product lean/.lake/build/lib/lean/ProofRegression/Models/java/tricky/Gone/Tv.olean has no source module' "$p1/err.txt" \
   && grep -qF 'stale product lean/.lake/build/ir/ProofRegression/Models/java/tricky/Gone/Tv.c has no source module' "$p1/err.txt" \
   && ! grep -qF '== 1.' "$p1/out.txt"; then pass "P1 a stale .olean and a stale .c with no source are refused by name, nothing built"
else fail P1 "exit $rc: $(head -3 "$p1/err.txt" | tr '\n' ' ')"; fi

# ---- P2 (pin, item 1): --check names a hand-edited product, an extra file, a missing module, a model stale against its goldens, a leftover directory ----
p2="$work/p2"; scratch_root "$p2"; M="$p2/lean/ProofRegression/Models/java/tricky"
for n in Edited Missing; do cp "$root/$gold_ir/AlgoGcdIter.ir.json" "$p2/$gold_ir/$n.ir.json"; cp "$root/$gold_mf/AlgoGcdIter.manifest.json" "$p2/$gold_mf/$n.manifest.json"; done
cp "$root/$gold_ir/AlgoAdler.ir.json" "$p2/$gold_ir/Stale.ir.json"; cp "$root/$gold_mf/AlgoAdler.manifest.json" "$p2/$gold_mf/Stale.manifest.json"
if bash "$root/scripts/proof-models.sh" --root "$p2" --update javac/java/tricky/Edited javac/java/tricky/Missing > "$p2/update.txt" 2>&1; then
  cp -a "$M/Edited" "$M/Stale"; printf 'ir %s/Stale.ir.json\nmanifest %s/Stale.manifest.json\n' "$gold_ir" "$gold_mf" > "$M/Stale/SOURCE"
  mkdir -p "$M/Leftover"; cp "$M/Edited"/*.lean "$M/Leftover/"
  printf '\n-- hand edit\n' >> "$M/Edited/Tv.lean"; : > "$M/Edited/Notes.md"; mv "$M/Missing/Ir.lean" "$p2/Ir.moved"
  bash "$root/scripts/proof-models.sh" --root "$p2" --check > "$p2/check.out" 2> "$p2/check.err"; rc=$?
  want=0
  for line in 'Models/java/tricky/Edited/Tv.lean differs from what the emitter writes now' 'Models/java/tricky/Edited/Notes.md is not a file the model writes' \
              'Models/java/tricky/Missing/Ir.lean is missing' 'Models/java/tricky/Stale/Ir.lean differs from what the emitter writes now' \
              'Models/java/tricky/Stale/Tv.lean differs from what the emitter writes now' 'Models/java/tricky/Leftover has no SOURCE'; do
    grep -qF "$line" "$p2/check.err" || { want=1; echo "  P2 missing: $line"; }
  done
  if [ "$rc" != 0 ] && [ "$want" = 0 ]; then pass "P2 --check names every planted product defect (edited, extra file, missing, stale, leftover)"
  else fail P2 "exit $rc; see $p2/check.err"; fi
else fail P2 "--update did not write the control models: $(tail -2 "$p2/update.txt" | tr '\n' ' ')"; fi

# ---- the tv-build stubs (F1, F2, F4): three fixture packages a, b, c; a stand-in CLI and Lake; the audits a stand-in that passes ----
tv="$work/tv"; mkdir -p "$tv/root/tests/fixtures/expected"/{ir,manifest}/javac "$tv/root/build/fixtures/javac"/{a,b,c} "$tv/root/lean/Sem" "$tv/root/bin" "$tv/root/docs/promise"
for u in a b c; do
  printf '{"unit":"%s"}\n' "$u" > "$tv/root/tests/fixtures/expected/ir/javac/$u.ir.json"
  printf '{"ir_sha256":"%064d"}\n' 0 > "$tv/root/tests/fixtures/expected/manifest/javac/$u.manifest.json"
  printf 'class %s\n' "$u" > "$tv/root/build/fixtures/javac/$u/$u.class"
done
printf 'sem\n' > "$tv/root/lean/Sem/X.lean"; printf 'doc\n' > "$tv/root/docs/promise/proof-templates.md"
# M12-T9: the worker replays the library once for a run and digests the replay's inputs (the root's .olean files and the
# program's source) before and after. The stand-in root holds a source for the digest, and the stand-in Lake answers the
# replay's call with a line of the form of its ok line, as the stand-ins of scripts/tv-build.sh's own --self-test do.
mkdir -p "$tv/root/lean/AchatesProof/TvCheck"; printf 'def main : IO Unit := pure ()\n' > "$tv/root/lean/AchatesProof/TvCheck/Main.lean"
cat > "$tv/root/bin/achates" <<'SH'
#!/usr/bin/env bash
if [ "$1" = --version ]; then echo stand-in-achates; exit 0; fi
if [ "$1" = affected ]; then [ -z "${PLANT_AFFECTED:-}" ] || printf '%s\n' $PLANT_AFFECTED; exit 0; fi
if [ "$1" = lean ]; then
  while [ $# -gt 0 ]; do [ "$1" = --out ] && { out="$2"; break; }; shift; done
  mkdir -p "$out"; printf '%s\n' '-- tv-method: "p.A#a()I"' '-- tv-kinds: expr.const' '-- tv-covered: yes' > "$out/Tv.lean"; : > "$out/Ir.lean"; exit 0
fi
exit 2
SH
cat > "$tv/bin-lake" <<'SH'
#!/usr/bin/env bash
case " $* " in
  *' --version '*) echo stand-in-lake ;;
  *' build '*' Tv '*) case " $* " in *"/${PLANT_KILL:-nothing-matches} "*) kill -9 $PPID ;; esac ;;   # `build Ir Tv` today, every product module after F3
  *' --replay-modules AchatesProof '*) printf 'replay: ok: 0 declarations of 0 modules replayed from the toolchain, 0 unsafe or partial not added, 0 duplicate theorems checked and dropped\n' ;;
  *' env lean --run '*) printf '%s\n' '# check_statements: 2 modules, 2 declarations, 0 without a source range left out, 0 axioms left to the audit, 0 verified, 0 refused, 0 bindings refused; 0 declarations of the library audited' 'entry	Ir.doc	p.A#a()I	w	w' 'tv	p.A.a.tv' 'verdict	bindings	ok' ;;
esac
exit 0
SH
printf '#!/usr/bin/env bash\nexit 0\n' > "$tv/bin-pass"; : > "$tv/check.lean"
chmod +x "$tv/root/bin/achates" "$tv/bin-lake" "$tv/bin-pass"
tvrun() { # tvrun <name> <args...>: scripts/tv-build.sh on the stand-in root; sets rc, out, err
  local name="$1"; shift
  TV_LAKE="$tv/bin-lake" TV_AUDIT_AXIOMS="$tv/bin-pass" TV_CHECK_PROOF="$tv/bin-pass" TV_VALIDATION="$tv/bin-pass" TV_CHECK_STATEMENTS="$tv/check.lean" \
    TV_DEP_ROOTS="$tv/root/lean $tv/root/bin" TV_CACHE="$tv/cache-$name" \
    bash "$root/scripts/tv-build.sh" --root "$tv/root" "$@" > "$tv/$name.out" 2> "$tv/$name.err"; rc=$?
  row="$(grep -A1 '^packages' "$tv/$name.out" | tail -1)"
}
tvrun control
[ "$rc" = 0 ] && [ "$row" = $'3\t3\t3\t0\t0' ] || { echo "M12-T6a review: ERROR the stand-in control run did not pass (exit $rc: $row)"; exit 2; }

# ---- P3 (F1): AFFECTED=1 selection: a subset that leaves out the last unit, and no unit at all, must both pass with the selected rows ----
PLANT_AFFECTED='javac/a' tvrun subset --affected-since HEAD
if [ "$rc" = 0 ] && [ "$row" = $'1\t1\t1\t0\t0' ]; then pass "P3a an affected subset without the last sorted unit runs that subset"
else fail P3a "exit $rc, row '$row': $(head -1 "$tv/subset.err")"; fi
PLANT_AFFECTED='' tvrun none --affected-since HEAD
if [ "$rc" = 0 ] && [ "$row" = $'0\t0\t0\t0\t0' ]; then pass "P3b nothing affected: the step passes with an empty table"
else fail P3b "exit $rc, row '$row': $(head -1 "$tv/none.err")"; fi

# ---- P4 (F2): a worker that ends without a verdict (killed in lake build) and the units xargs then never starts are failures the summary counts ----
PLANT_KILL=b JOBS=1 tvrun killed
if [ "$rc" = 1 ] && grep -qF 'tv-build: FAIL: javac/b' "$tv/killed.err" && [ "$(printf '%s' "$row" | cut -f1)" = 3 ] && [ "$(printf '%s' "$row" | cut -f4)" != 0 ]; then
  pass "P4 a killed worker is a counted, named failure and every selected unit has a row"
else fail P4 "exit $rc, row '$row': $(head -2 "$tv/killed.err" | tr '\n' ' ')"; fi

# ---- P5 (F4): the memo key covers every file the step reads: bin/achates, the sourced scripts/proof-suite.sh, docs/promise/proof-templates.md ----
mkdir -p "$tv/copy/scripts"; cp "$root"/scripts/*.sh "$root"/scripts/*.lean "$tv/copy/scripts/"
tvkey() { TV_LAKE="$tv/bin-lake" bash "$tv/copy/scripts/tv-build.sh" --root "$tv/root" --key; }
k0="$(tvkey)"; k0b="$(tvkey)"
if [ -n "$k0" ] && [ "$k0" = "$k0b" ]; then
  printf '\n# changed\n' >> "$tv/copy/scripts/proof-suite.sh"; k1="$(tvkey)"
  printf 'changed\n' >> "$tv/root/docs/promise/proof-templates.md"; k2="$(tvkey)"
  printf '# changed\n' >> "$tv/root/bin/achates"; k3="$(tvkey)"
  miss=""
  [ "$k1" != "$k0" ] || miss="$miss scripts/proof-suite.sh"
  [ "$k2" != "$k1" ] || miss="$miss docs/promise/proof-templates.md"
  [ "$k3" != "$k2" ] || miss="$miss bin/achates"
  if [ -z "$miss" ]; then pass "P5 the key moves with proof-suite.sh, proof-templates.md and bin/achates"
  else fail P5 "the key does not move with:$miss"; fi
else fail P5 "the key is empty or unstable ($k0 / $k0b)"; fi

# ---- P6 (F5): the model rewrite must not alter the emitter's strings: a method of a class in package _root_.Ir keeps its id ----
p6="$work/p6"; scratch_root "$p6"; mkdir -p "$p6/classes"
if javac -nowarn -d "$p6/classes" "$here/tools/X.java" > "$p6/javac.txt" 2>&1 \
   && "$root/bin/achates" extract --compiler javac --closure --classpath "$p6/classes" --out "$p6/$gold_ir/RootIr.ir.json" --entry='_root_.Ir.X#f(I)I' > "$p6/extract.txt" 2>&1 \
   && "$root/bin/achates" check "$p6/$gold_ir/RootIr.ir.json" --out "$p6/$gold_mf/RootIr.manifest.json" > "$p6/check.txt" 2>&1 \
   && grep -qF '"id": "_root_.Ir.X#f(I)I"' "$p6/$gold_ir/RootIr.ir.json"; then
  if bash "$root/scripts/proof-models.sh" --root "$p6" --update javac/java/tricky/RootIr > "$p6/update.txt" 2>&1; then
    m6="$p6/lean/ProofRegression/Models/java/tricky/RootIr"
    if grep -qF 'id := "_root_.Ir.X#f(I)I"' "$m6/Ir.lean" && grep -qF -- '-- tv-method: "_root_.Ir.X#f(I)I"' "$m6/Tv.lean" \
       && grep -qF '_root_.Sem.tv _root_.ProofRegression.Models.java.tricky.RootIr.Ir.doc "_root_.Ir.X#f(I)I"' "$m6/Tv.lean"; then
      pass "P6 the product keeps the golden's method id _root_.Ir.X#f(I)I; only the doc reference is rewritten"
    else fail P6 "the rewrite altered the emitter's text: $(grep -o 'id := "[^"]*"' "$m6/Ir.lean" | head -1)"; fi
  else fail P6 "--update failed: $(tail -2 "$p6/update.txt" | tr '\n' ' ')"; fi
else echo "M12-T6a review: ERROR P6 could not lift tools/X.java: $(tail -2 "$p6/extract.txt" "$p6/javac.txt" 2> /dev/null | tr '\n' ' ')"; fails=$((fails + 1)); fi

# ---- P7 (F3): the deep tier's listing walks every product module: a sorry'd Sem.tv theorem in Funs.lean is listed and refused ----
p7="$work/p7"; mkdir -p "$p7/root/tests/fixtures/expected"/{ir,manifest}/javac "$p7/root/build/fixtures/javac/hidden" "$p7/root/lean/Sem"
cp "$root/$gold_ir/AlgoGcdIter.ir.json" "$p7/root/tests/fixtures/expected/ir/javac/hidden.ir.json"
cp "$root/$gold_mf/AlgoGcdIter.manifest.json" "$p7/root/tests/fixtures/expected/manifest/javac/hidden.manifest.json"
: > "$p7/root/build/fixtures/javac/hidden/X.class"; printf 'sem\n' > "$p7/root/lean/Sem/X.lean"
if "$root/bin/achates" lean --lean-dir "$root/lean" --manifest "$root/$gold_mf/AlgoGcdIter.manifest.json" --out "$p7/pkg" "$root/$gold_ir/AlgoGcdIter.ir.json" > "$p7/lean.txt" 2>&1; then
  { printf 'import Ir\n'; cat "$p7/pkg/Funs.lean"; printf '\n-- a Sem.tv theorem in a product module the worker does not list\ntheorem hidden.tv : _root_.Sem.tv _root_.Ir.doc "tricky.AlgoGcdIter#gcdEuclid(II)I" _root_.tricky.AlgoGcdIter.gcdEuclid [] [.clinitOk, .noStackOverflow, .noOom] := sorry\n'; } > "$p7/Funs.new"
  mv "$p7/Funs.new" "$p7/pkg/Funs.lean"
  cat > "$p7/achates" <<SH
#!/usr/bin/env bash
if [ "\$1" = --version ]; then echo stand-in-achates; exit 0; fi
if [ "\$1" = lean ]; then
  while [ \$# -gt 0 ]; do [ "\$1" = --out ] && { out="\$2"; break; }; shift; done
  mkdir -p "\$out"; cp -a "$p7/pkg/." "\$out/"; exit 0
fi
exit 2
SH
  # M12-T9: the worker's once-per-run library replay (about 150 CPU seconds; `make proofs`, step 5a, and review/M12-T9 check
  # it) is answered by a stand-in on the worker's TV_LAKE seam, by its whole argument list; every other call (the version, the
  # build of the replay program, the package's build, the listing) goes to the real scripts/lake.sh unchanged.
  cat > "$p7/lake" <<SH
#!/usr/bin/env bash
if [ "\$#" = 10 ] && [ "\$1" = --root ] && [ "\$3" = -C ] && [ "\$4" = "\$2/lean" ] && [ "\$5 \$6 \$7" = "env lean --run" ] &&
   [ "\$8" = "\$2/lean/AchatesProof/TvCheck/Main.lean" ] && [ "\$9" = --replay-modules ] && [ "\${10}" = AchatesProof ]; then
  echo "library replay answered by the stand-in: \$*" >> "$p7/lake.calls"
  printf 'replay: ok: 0 declarations of 0 modules replayed from the toolchain, 0 unsafe or partial not added, 0 duplicate theorems checked and dropped\n'
  exit 0
fi
exec bash "$root/scripts/lake.sh" "\$@"
SH
  chmod +x "$p7/achates" "$p7/lake"
  # The root is the checkout (scripts/lake.sh wants its lean/); the inputs, outputs, reports and memo are the plant's own directories.
  # The validation check and the decision are stand-ins that pass: the plant is for the listing and the axiom audit behind them.
  TV_CLI="$p7/achates" TV_LAKE="$p7/lake" TV_CHECK_PROOF="$tv/bin-pass" TV_VALIDATION="$tv/bin-pass" TV_DEP_ROOTS="$p7/root/lean" TV_CACHE="$p7/cache" \
    TV_EXPECTED="$p7/root/tests/fixtures/expected" TV_BUILT="$p7/root/build/fixtures" TV_OUT="$p7/out" TV_REPORTS="$p7/reports" \
    bash "$root/scripts/tv-build.sh" --root "$root" --fixtures 'javac/hidden' > "$p7/tv.out" 2> "$p7/tv.err"; rc=$?
  if [ "$(wc -l < "$p7/lake.calls" 2> /dev/null)" != 1 ]; then fail P7 "the stand-in on TV_LAKE answered $(wc -l < "$p7/lake.calls" 2> /dev/null || echo 0) call(s) of the run; its part is one, the library replay"
  elif [ "$rc" = 1 ] && grep -q 'tv-build: FAIL: javac/hidden: .*axiom audit' "$p7/tv.err"; then pass "P7 a sorry'd Sem.tv theorem in a product's Funs.lean is listed and refused by the audit"
  elif [ "$rc" = 0 ]; then fail P7 "exit 0: the hidden theorem passed the deep step ($(grep -A1 '^packages' "$p7/tv.out" | tail -1 | tr '\t' ' '))"
  else echo "M12-T6a review: ERROR P7 the package failed before the audit (exit $rc): $(head -1 "$p7/tv.err")"; fails=$((fails + 1)); fi
else echo "M12-T6a review: ERROR P7 achates lean failed: $(tail -2 "$p7/lean.txt" | tr '\n' ' ')"; fails=$((fails + 1)); fi

# ---- P8 (F6): the products-checked scan admits a hand-written suite file that imports a model's Tv module (a module of the suite) ----
p8="$work/p8"; scratch_root "$p8"; mkdir -p "$p8/$model"; cp -a "$root/$model/." "$p8/$model/"
cp "$root/$gold_ir/AlgoGcdIter.ir.json" "$p8/$gold_ir/"; cp "$root/$gold_mf/AlgoGcdIter.manifest.json" "$p8/$gold_mf/"
printf '%s\n' 'import AchatesProof' 'import ProofRegression.Models.java.tricky.AlgoGcdIter.Tv' '-- a hand-written suite file that uses a generated translation-validation module' > "$p8/lean/ProofRegression/UsesTv.lean"
bash "$root/scripts/check-proof-statements.sh" --scan --products-checked --root "$p8" > "$p8/scan.out" 2> "$p8/scan.err"; rc=$?
if [ "$rc" = 0 ]; then pass "P8 a suite file importing a model's Tv module passes the products-checked scan"
else fail P8 "exit $rc: $(head -1 "$p8/scan.err")"; fi

if [ "$fails" = 0 ]; then echo "M12-T6a review: ok (8 plants)"; exit 0; fi
echo "M12-T6a review: $fails plant(s) FAIL"; exit 1
