#!/usr/bin/env bash
# Reviewer fixtures for C2-T2c: the patches of the validation check's catalog entries (kind `lean-patch`, component `tvcheck`;
# mutation/patches/tvcheck/<id>.patch against its entry's `bug` in mutation/catalog.toml). README.md has the property and the tables.
#   tests/fixtures/review/C2-T2c/run.sh [--deep] [<repo root>]     (default: the current directory)
#   CASES="<id> ..." run.sh --deep                                  only the named entries of the deep part (a reviewer's rerun)
# Exit 0 when all pass. The gate runs this script (scripts/gate.sh, review_runs): python3 and git only, under a second.
#   1. tools/tvpatches.py: entries and patches one to one; each patch's shape; strict apply on a copy of the files it names; the lines
#      it changes are the pinned ones (expected/changed-lines.sha256, expected/patches.tsv).
#   --deep (no gate; 28 runs of the check for the control and for each of the 19 entries, some 7 s each on a quiet core, one at a
#      time: over an hour): the witnesses. A copy of lean/ with its build, in a scratch root under
#      build/ whose other entries link to the checkout's (so the checkout's lean/ is never patched); tools/witness.py writes each
#      witness package there and scripts/lake.sh builds it; the unplanted check gives each witness the control's verdict of
#      expected/verdicts.tsv; then, for each entry, its patch is applied to the copy, the check is built with it as scripts/tv-check.sh
#      builds it, and every witness is run again: the planted check must answer as the file says for the entry (accepting what the
#      entry's `bug` says it accepts, refusing what it says it refuses) and as the control on every other witness (tools/verdicts.py).
#      The check runs by the line of scripts/tv-check.sh's run_program.
set -u
deep=0
if [ "${1:-}" = "--deep" ]; then deep=1; shift; fi
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
root="$(cd "${1:-.}" && pwd)"
fails=0
fail() { echo "FAIL $1"; fails=$((fails + 1)); }

echo "== 1. the patches against their pins, by text"
python3 "$here/tools/tvpatches.py" "$root" "$here" || fail "tools/tvpatches.py"

if [ "$deep" = 1 ]; then
  export ACHATES_NO_REBUILD=1
  "$root/bin/achates" --version > /dev/null || { echo "FAIL bin/achates does not run"; exit 1; }
  bash "$root/scripts/lake.sh" --root "$root" --check || exit 1
  [ -d "$root/lean/.lake/build/lib/lean/AchatesProof/TvCheck" ] || { echo "FAIL lean/ holds no build of the validation check (the gate's lake step and scripts/tv-check.sh leave one)"; exit 1; }
  mkdir -p "$root/build"
  tmp="$(mktemp -d "$root/build/c2-t2c-review.XXXXXX")" || { echo "FAIL no scratch directory"; exit 1; }
  trap 'rm -rf "$tmp"' EXIT
  echo "C2-T2c review evidence: $tmp (removed at the end)"
  R="$tmp/root"; W="$R/build/w"
  mkdir -p "$W"
  # the scratch root: the checkout's entries as links, lean/ a copy with its build, build/ its own
  for e in "$root"/* "$root"/.[!.]*; do
    [ -e "$e" ] || continue
    case "$(basename "$e")" in lean|build|.git|wt) ;; *) ln -s "$e" "$R/$(basename "$e")" ;; esac
  done
  cp -a "$root/lean" "$R/lean" || { echo "FAIL lean/ was not copied"; exit 1; }
  T="$here/tools/witness.py"; V="$here/tools/verdicts.py"
  build_check() { bash "$R/scripts/lake.sh" --root "$R" -C "$R/lean" build AchatesProof AchatesProof.TvCheck.Main > "$W/check.build.log" 2>&1; }
  # verdict <tag> <witness>: the check of the scratch root on the witness; one line `<witness> TAB <exit> TAB <what>`
  verdict() {
    local pkg mf ir rc
    read -r pkg mf ir <<< "$(python3 "$T" inputs "$R" "$W" "$2")"
    ( cd "$R" && bash scripts/lake.sh --root "$R" -C "$R/lean" env lean --run "$R/lean/AchatesProof/TvCheck/Main.lean" \
        --package "$pkg" --manifest "$mf" --ir "$ir" ) > "$W/$1.$2.out" 2> "$W/$1.$2.err"
    rc=$?
    python3 "$V" line "$2" "$rc" "$W/$1.$2.out" "$W/$1.$2.err"
  }
  # verdicts <tag>: every witness through the scratch root's check, one at a time. Not in parallel: one run of the check holds up to
  # 5.9 GB (measured under the plant of tvcheck-replay-trusts-olean, which imports the package's compiled output beside the replay's
  # library), and three at a time were ended by a 16 GB container's memory limit in round 1 (two verdicts read `stage2.run`).
  verdicts() {
    local n
    for n in $names; do verdict "$1" "$n"; done
  }
  apply() { ( cd "$R" && GIT_CEILING_DIRECTORIES="$tmp" git apply "$@" ); }

  echo "== deep 1. the witnesses, written and built against the unplanted copy"
  build_check || { tail -5 "$W/check.build.log"; echo "FAIL the unplanted check does not build in the copy"; exit 1; }
  cp "$here/inputs/plant.ir.json" "$W/plant.ir.json"
  "$R/bin/achates" check --out "$W/plant.manifest.json" "$W/plant.ir.json" > "$W/check.log" 2>&1 || { echo "FAIL achates check on inputs/plant.ir.json"; exit 1; }
  names="$(python3 "$T" names)"
  for n in $names; do
    python3 "$T" make "$R" "$W" "$n" > "$W/$n.make.log" 2>&1 || { tail -2 "$W/$n.make.log"; echo "FAIL the witness $n was not written"; exit 1; }
    # shellcheck disable=SC2046
    bash "$R/scripts/lake.sh" --root "$R" -C "$W/$n" build $(python3 "$T" targets "$n") > "$W/$n.build.log" 2>&1 ||
      { grep -m3 -A4 'error' "$W/$n.build.log" | cut -c1-300; echo "FAIL the witness $n does not build"; exit 1; }
  done
  echo "ok   $(echo "$names" | wc -w) witnesses built"

  echo "== deep 2. the unplanted check on every witness"
  verdicts control > "$W/control.tsv"
  python3 "$V" judge "$here/expected/verdicts.tsv" control "$W/control.tsv" || fail "the control's verdicts"

  echo "== deep 3. each entry's patch planted in the copy, every witness through the planted check"
  ids="$(python3 "$here/tools/tvpatches.py" --ids "$root")" || fail "the lean-patch ids"
  for id in $ids; do
    if [ -n "${CASES:-}" ] && [[ " $CASES " != *" $id "* ]]; then continue; fi
    patch="$root/mutation/patches/tvcheck/$id.patch"
    apply -p1 "$patch" || { fail "$id: the patch does not apply to the copy"; continue; }
    if build_check; then
      verdicts "$id" > "$W/$id.tsv"
      python3 "$V" judge "$here/expected/verdicts.tsv" "$id" "$W/$id.tsv" || fail "$id: the planted check's verdicts"
    else
      grep -m3 -A4 'error' "$W/check.build.log" | cut -c1-300
      fail "$id: the check does not build with the patch"
    fi
    apply -R -p1 "$patch" || { echo "FAIL $id: the patch does not come off the copy: stopped"; exit 1; }
  done
fi

if [ "$fails" = 0 ]; then echo "C2-T2c review set: all ok"; else echo "C2-T2c review set: $fails FAIL"; fi
[ "$fails" = 0 ]
