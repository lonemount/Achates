#!/usr/bin/env bash
# Reviewer fixtures for M3-T18 (the `java-patch` mutants of the trusted Java components: each patch under mutation/patches against its
# entry in mutation/catalog.toml). Usage, from anywhere:
#   tests/fixtures/review/M3-T18/run.sh [--deep] [<repo root>]     (default: the current directory)
# Exit 0 when all pass. The gate runs this script (scripts/gate.sh, review_runs). The gate part needs python3 and git only (no JVM, under
# a second); --deep needs java, javac and bin/achates and takes about 5 min per four entries (a module compile and a dump of every
# fixture per entry), and the cold builds of its own new store: with the catalog's 103 java-patch entries (C1-S2-f3), far over ten
# minutes, so it runs detached. Its scratch keeps every entry (about 2.2 GB shared and 0.2 GB per entry).
#
# The property (decision "M3-mutkinds", items 1, 4 and 5; plan/M3-tasks.md M3-T18 step 3): each patch plants its entry's `bug`, in its
# entry's `component`, and changes nothing else; it applies to the tree without fuzz, touches only existing .java files of
# frontend/<component>/src/main/java, and the lines it changes are the ones the reviewer checked (docs/reviews/M3-T18.md).
#   1. tools/patches.py: entries and patches match one to one; the shape of each patch; strict apply on a copy of the touched files
#      outside any repository; the changed lines hash to expected/changed-lines.sha256 and count as expected/patches.tsv says (a refreshed
#      patch whose changed lines differ fails until the reviewer re-pins it; a context-only refresh passes); the bug by text: the lift
#      patches delete the CheckIndex statement before the L23 read and/or the L24 store and nothing else, the store patch's hunk is the
#      other's second; the two own patches add the same lines but one condition, and the two conditions are complements over the two
#      facts they read, so that together they accept every ALIAS_STORE store and none under both.
#   --deep: the product's launch, `bin/achates mutate --check-patches --with-waiting --keep` from the checkout (MutateCommand builds
#      the runner's launch itself, table L of M5-mutdeep-f2), with a new empty result store of the set's own, into a scratch directory
#      by its real path (every entry applies, compiles, changes a part, but those of expected/check-patches.tsv, each exactly as
#      recorded: not applicable, or lift-cf2-name-only's harness error; the exit the lines give; the runner's standard output and
#      standard error read apart, its standard error exactly one `mutation-snapshot<TAB><64 hex>` line: tools/checkpatches.py);
#      f2's kept layout (shared/plants/<component> for each control, m/<id> for each entry) is read through a view of links,
#      jp/control-<component> and jp/<id>, so every reader keeps its paths;
#      then tools/dumps.py over the control and mutant dumps: the lift mutants change exactly the parts with a check.index (resp. a store),
#      each a V-IDX-1 refusal of the lifter's own validation or, for the store entry, a document with only the store's check.index gone;
#      the own mutants drop ALIAS_STORE from every method the product rejects with it, each method under exactly one of the two, the
#      methods of expected/flipped.tsv among them, and change no other method; then tools/Attribution.java (the stores where the two
#      rules overlap: a moved fresh array read back from its slot, a slot that is a move target on one branch and a parameter's row on
#      the other, in both text orders, one store statement in a loop with both roles) through the control and both mutants' checkers must
#      give expected/attribution.tsv.
#   The gate part also runs tools/checkpatches.py --self-test: deep step 1's judge on lines made from the catalog and the pins, and
#      its plants of what it must fail on (C1-S2-f3, third session; the snapshot line's, M5-mutdeep-f2; the dump stop's, M12-S4; the
#      lean-patch lines', C2-T2c).
#   C2-T2c (reviewer): the launch's default `--targets all` holds the component `tvcheck` since C2-T2b, so deep 1 also applies each
#      `lean-patch` entry's patch and builds the validation check with it (a cold build of AchatesProof in the runner's scratch first,
#      some twenty minutes), and prints `<id> applies, builds`; the judge reads those lines too (tools/checkpatches.py), and the view
#      jp/ leaves the kept roots of those entries out (they hold no dump: tools/dumps.py reads the java-patch entries).
set -u
deep=0
if [ "${1:-}" = "--deep" ]; then deep=1; shift; fi
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
root="$(cd "${1:-.}" && pwd)"
fails=0
fail() { echo "FAIL $1"; fails=$((fails + 1)); }
# jp_view <scratch> <view>: f2's kept layout as main's jp/ (M5-mutdeep-f2, the twenty-ninth note, Б4.2): <view>/control-<component> a link
# to <scratch>/shared/plants/<component>, <view>/<id> a link to <scratch>/m/<id> (with --check-patches, the java-patch entries only)
# C2-T2c: m/<id> of a `lean-patch` entry (a copy of lean/ with the patch, no dump) is not linked; <lean ids> is their list, one per line
jp_view() {
  local d
  mkdir "$2" || return 1
  for d in "$1"/shared/plants/*/; do [ -d "$d" ] && ln -s "${d%/}" "$2/control-$(basename "$d")"; done
  for d in "$1"/m/*/; do
    [ -d "$d" ] || continue
    if printf '%s\n' "$3" | grep -qxF -- "$(basename "$d")"; then continue; fi
    ln -s "${d%/}" "$2/$(basename "$d")"
  done
  return 0
}

echo "== 1. the patches against their entries, by text"
python3 "$here/tools/patches.py" "$root" "$here" || fail "tools/patches.py"
python3 "$here/tools/checkpatches.py" --self-test "$root" "$here" || fail "tools/checkpatches.py --self-test"

if [ "$deep" = 1 ]; then
  # outside the checkout (RunCatalog refuses a scratch under it), by its real path; a failed mktemp stops here, before any trap
  tmp="$(mktemp -d)" && tmp="$(cd "$tmp" && pwd -P)" && [ -n "$tmp" ] || { echo "FAIL no temporary directory"; exit 1; }
  trap 'chmod -R u+w "$tmp" 2> /dev/null; rm -rf "$tmp"' EXIT     # the runner keeps its snapshot read-only
  echo "== deep 1. achates mutate --check-patches --with-waiting --keep"
  # The product's launch (M5-mutdeep-f2; docs/mutation.md): MutateCommand builds the runner's launch itself (table L) and passes
  # ACHATES_CACHE as its result store, here a new empty one of the set's own. It forwards the runner's standard output and standard
  # error on two threads, so their merged order is not the runner's: they are kept apart. The runner's own exit, not tee's, is judged,
  # with every line of both, by tools/checkpatches.py against expected/check-patches.tsv (the entries that fail the check on today's
  # trees, each as recorded: C1-S2-f3, third session).
  mkdir "$tmp/store"
  (cd "$root" && ACHATES_CACHE="$tmp/store" bin/achates mutate --check-patches --with-waiting --keep --scratch "$tmp/scratch" --root "$root" 2> "$tmp/check-patches.err") | tee "$tmp/check-patches.txt"
  code="${PIPESTATUS[0]}"
  sed 's/^/  (standard error) /' "$tmp/check-patches.err"
  jp="$tmp/jp"
  lean_ids="$(python3 "$here/tools/checkpatches.py" --lean-patch-ids "$root")" || fail "tools/checkpatches.py --lean-patch-ids"
  [ -d "$tmp/scratch" ] && jp_view "$tmp/scratch" "$jp" "$lean_ids"
  python3 "$here/tools/checkpatches.py" "$tmp/check-patches.txt" "$tmp/check-patches.err" "$code" "$root" "$here" "$jp" || fail "achates mutate --check-patches (tools/checkpatches.py)"
  echo "== deep 2. the dumps against the entries' bugs"
  if [ -d "$jp" ]; then python3 "$here/tools/dumps.py" "$jp" "$here" || fail "tools/dumps.py"; else fail "no $jp"; fi
  echo "== deep 3. tools/Attribution.java through the control and the two own mutants"
  control="$jp/control-own/install/bin/achates"
  pb="$jp/own-off-alias-store-params-borrowed/install/bin/achates"
  fa="$jp/own-off-alias-store-fresh-allocations/install/bin/achates"
  if [ -x "$control" ] && [ -x "$pb" ] && [ -x "$fa" ]; then
    mkdir -p "$tmp/attr/classes"
    if javac -d "$tmp/attr/classes" "$here/tools/Attribution.java"; then
      entries=()
      while IFS=$'\t' read -r method _; do
        case "$method" in '#'*|'') continue;; esac
        entries+=("--entry=review.Attribution#$method")
      done < "$here/expected/attribution.tsv"
      if "$control" extract --compiler=javac --classpath="$tmp/attr/classes" "${entries[@]}" --out "$tmp/attr/ir.json" >/dev/null; then
        for who in control pb fa; do
          eval cli="\$$who"
          "$cli" check --out "$tmp/attr/$who.manifest.json" "$tmp/attr/ir.json" >/dev/null || fail "achates check ($who)"
        done
        python3 - "$tmp/attr" "$here/expected/attribution.tsv" <<'PY' || fail "attribution table"
import json, sys
d, exp = sys.argv[1], sys.argv[2]
def table(name):
    m = json.load(open(f"{d}/{name}.manifest.json"))
    out = {}
    for x in m["methods"]:
        codes = sorted({r["code"] for r in x.get("reasons", [])})
        out[x["id"].split("#")[1]] = "ACCEPT" if x["status"] == "ACCEPTED" else "REJECT " + ",".join(codes)
    return out
got = {n: table(n) for n in ("control", "pb", "fa")}
bad = 0
for line in open(exp):
    line = line.rstrip("\n")
    if not line or line.startswith("#"):
        continue
    method, c, p, f = line.split("\t")
    have = (got["control"].get(method), got["pb"].get(method), got["fa"].get(method))
    if have != (c, p, f):
        print(f"FAIL attribution: {method}: expected {(c, p, f)}, got {have}")
        bad += 1
    else:
        print(f"ok   {method:40} {c:22} {p:22} {f}")
sys.exit(1 if bad else 0)
PY
      else fail "achates extract on tools/Attribution.java"; fi
    else fail "javac tools/Attribution.java"; fi
  else fail "the mutants' CLIs are not where --keep leaves them"; fi
fi

if [ "$fails" = 0 ]; then echo "M3-T18 review set: all ok"; else echo "M3-T18 review set: $fails FAIL"; fi
[ "$fails" = 0 ]
