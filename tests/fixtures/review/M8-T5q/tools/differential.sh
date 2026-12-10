#!/usr/bin/env bash
# The reviewer's differential for M8-T5q (not run by run.sh): the scan's refusals against a base revision's Scan.lean,
# over one corpus, must be the same refusals, at the same places, in the same order; only the deny list's line may
# differ, and only from `<identifier> outside nativeReductionNames` to `<identifier> in nativeReductionNames (the
# component <c>)`.
#   tests/fixtures/review/M8-T5q/tools/differential.sh <repo root> <base revision> <fresh scratch dir>
# The corpus: every string literal given to `native`/`clean` in review/M8-T5n's Leaf.lean, to `refusedNative` in the
# product's ScanTest.lean, and given to `scan` in this set's Line.lean, plus the 700 names of Line.lean's part (2).
# The base's Scan.lean is compiled alone with plain lean beside links to the package's other oleans (as plants.sh
# does). Exit 0 when the two agree as above; the counts are printed. About 10 s.
set -uo pipefail
root="$(cd "$1" && pwd)"; base="$2"
bash "$root/scripts/lake.sh" --root "$root" --check || exit 1
here="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
[ -e "$3" ] && { echo "differential: $3 exists; give a fresh directory" >&2; exit 2; }
mkdir -p "$3" && w="$(cd "$3" && pwd)"
( cd "$root/lean" && lake build AchatesProof ) > "$w/build.txt" 2>&1 || { echo "differential: lake build failed" >&2; exit 2; }
lp="$(cd "$root/lean" && lake env printenv LEAN_PATH)"
lib="$root/lean/.lake/build/lib/lean"

# the corpus: one source per record, records separated by a line holding only ␞
python3 -I - "$here/../M8-T5n/lean/ReviewM8T5n/Leaf.lean" "$root/lean/AchatesProof/ScanTest.lean" \
  "$here/lean/ReviewM8T5q/Line.lean" > "$w/corpus.txt" <<'PY' || { echo "differential: no corpus" >&2; exit 2; }
import re, sys
lit = r'"((?:[^"\\]|\\.)*)"'
def unescape(s):
    return re.sub(r'\\(.)', lambda m: {'n': '\n', 't': '\t', '"': '"', '\\': '\\'}[m.group(1)], s)
out = []
leaf = open(sys.argv[1], encoding='utf-8').read()
out += ['import AchatesProof\n' + unescape(m.group(1)) for m in re.finditer(r'\b(?:native|clean) ' + lit, leaf)]
test = open(sys.argv[2], encoding='utf-8').read()
out += [unescape(m.group(1)) for m in re.finditer(r'refusedNative ' + lit, test)]
line = open(sys.argv[3], encoding='utf-8').read()
body = re.search(r'String\.intercalate "\\n" \[(.*?)\]', line, re.S).group(1)
out.append('\n'.join(unescape(m.group(1)) for m in re.finditer(lit, body)))
out += [unescape(m.group(1)) for m in re.finditer(r'scan "P\.lean" ' + lit, line)]
ws = ["reduceBool", "reduceNat", "ofReduceBool", "ofReduceNat", "Lean", "x", "_root_"]
qs = ["reduceBool", "reduceNat", "ofReduceBool", "ofReduceNat", "Lean", "x y", "reduceBool.x"]
def words(w):
    return [[a] for a in w] + [[a, b] for a in w for b in w] + [[a, b, c] for a in w for b in w for c in w]
names = ['.'.join(cs) for cs in words(ws) if '_root_' not in cs[1:]] + ['.'.join('«%s»' % c for c in cs) for cs in words(qs)]
out += ['import AchatesProof\ndef t := ' + n for n in names]
assert len(names) == 700 and len(out) >= 740, len(out)
sys.stdout.write('\n␞\n'.join(out))
PY
cat > "$w/Corpus.lean" <<'EOF'
import AchatesProof
open Lean Elab Command AchatesProof.Scan
run_cmd do
  let corpus ← liftIO <| IO.FS.readFile (← liftIO <| IO.getEnv "REVIEW_M8T5Q_CORPUS").get!
  let mut i := 0
  for source in corpus.splitOn "\n␞\n" do
    let r ← liftIO <| scanSource (← getEnv) s!"C{i}.lean" source
    for x in r.refusals do liftIO <| IO.println ((toString x).replace "\n" " ")
    liftIO <| IO.println s!"-- {i}"
    i := i + 1
EOF
mkdir -p "$w/base/src/AchatesProof" "$w/base/olean/AchatesProof"
git -C "$root" show "$base:lean/AchatesProof/Scan.lean" > "$w/base/src/AchatesProof/Scan.lean" || { echo "differential: no Scan.lean at $base" >&2; exit 2; }
for f in "$lib/AchatesProof"/*; do
  case "$(basename "$f")" in Scan.*) ;; *) ln -s "$f" "$w/base/olean/AchatesProof/$(basename "$f")" ;; esac
done
ln -s "$lib/AchatesProof.olean" "$w/base/olean/AchatesProof.olean"
( cd "$root/lean" && LEAN_PATH="$w/base/olean:$lp" lean -R "$w/base/src" -o "$w/base/olean/AchatesProof/Scan.olean" \
    "$w/base/src/AchatesProof/Scan.lean" ) > "$w/base/compile.txt" 2>&1 || { echo "differential: $base's Scan.lean does not compile" >&2; exit 2; }
( cd "$root/lean" && REVIEW_M8T5Q_CORPUS="$w/corpus.txt" LEAN_PATH="$lp" lean "$w/Corpus.lean" ) > "$w/head.txt" 2>&1 \
  || { echo "differential: the corpus does not run on the checkout" >&2; sed -n '1,5p' "$w/head.txt" >&2; exit 2; }
( cd "$root/lean" && REVIEW_M8T5Q_CORPUS="$w/corpus.txt" LEAN_PATH="$w/base/olean:$lp" lean "$w/Corpus.lean" ) > "$w/base.txt" 2>&1 \
  || { echo "differential: the corpus does not run on $base" >&2; sed -n '1,5p' "$w/base.txt" >&2; exit 2; }
# the one change the rule allows, applied to the checkout's lines; a line of the deny list must have the new form
sed -E 's/ in nativeReductionNames \(the component (reduceBool|reduceNat|ofReduceBool|ofReduceNat)\)$/ outside nativeReductionNames/' \
  "$w/head.txt" > "$w/head.as-base.txt"
records="$(grep -c '^-- ' "$w/head.txt")"; denied="$(grep -c ' in nativeReductionNames (the component ' "$w/head.txt")"
other="$(grep -v '^-- ' "$w/head.txt" | grep -vc ' in nativeReductionNames (the component ')"
if grep -q 'outside nativeReductionNames' "$w/head.txt"; then
  echo "differential: WRONG, the checkout still prints the old line:" >&2; grep -m3 'outside nativeReductionNames' "$w/head.txt" >&2; exit 1
elif ! cmp -s "$w/head.as-base.txt" "$w/base.txt"; then
  echo "differential: WRONG, the refusals differ from $base's beyond the line's form:" >&2; diff "$w/base.txt" "$w/head.as-base.txt" | sed -n '1,20p' >&2; exit 1
fi
echo "differential: ok against $base: $records sources, $denied deny-list lines (each the base's line in the new form), $other other lines byte-equal"
