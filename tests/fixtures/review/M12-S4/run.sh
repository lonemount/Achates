#!/usr/bin/env bash
# M12-S4 review, round 1 (reviewer): the builder's repair of the catalog entry ir-reader-switch-key-sign-dropped (a299d3e00).
# Usage: run.sh [--deep] [<repo root>]. Exit 0 when nothing fails. Not product code; no file here is a judged fixture (no marker).
#
# The entry's bug is the reader's: a leading '-' of a switch key is dropped. Its repaired patch also changes IrValidator.java
# (V-SWITCH-1 converts a key's text the same way), so that keys the dropped sign leaves out of order are refused with a reason
# code. That refusal is the planted validator's, of a document the texts accept, and it is what the catalog check now reads as
# the catch (diff:smoke, detection `error`, no input row); the recorded catch of the same entry was the oracle's
# (docs/runs/M5-mutation.md and docs/runs/C1-mutate-quick-final.md: `oracle`, spec.LookupSwitch#unsortedScaled(I)I).
# Decision "M5-F3b-guards", item 3, is why a planted component's own failure is no catch: "the runner cannot tell the bug's
# effect from a patch that does more than its bug".
#
#   1. tools/S4Switch.java (five switches) through the product and through three plants (review/M5-F3a's tools/Plant5.java and
#      tools/probes5.py): the entry's patch, that patch less its part of IrReader.java (tools/rest.py), and the reviewer's
#      proposal repair/ir-reader-switch-key-sign-dropped.patch (the reader alone: the dropped sign is kept where the keys of
#      the switch still pass V-SWITCH-1, and the keys are read as written where they would not). tools/judge.py: the plant
#      refuses no document the control takes (A), the model of `one` and of `wide` changes (B), `min` and `pos` do not (C), and
#      the patch less its reader's part changes nothing (D). The proposal's rows are pinned (expected/repair.tsv).
#   --deep 2. the product's patch check of the entry alone over every fixture (`bin/achates mutate --check-patches --with-waiting
#      --keep --only <id>`, a result store of the set's own): it changes at least one part, and no part of the mutant's dump is an
#      error where the control's is none (A over the fixtures: on the branch 24 of the 26 changed parts are that refusal, and
#      they are the 24 that the patch less its reader's part gives, byte for byte).
set -u
deep=0
if [ "${1:-}" = "--deep" ]; then deep=1; shift; fi
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
root="$(cd "${1:-.}" && pwd)"
fails=0
fail() { echo "FAIL $1"; fails=$((fails + 1)); }
id=ir-reader-switch-key-sign-dropped
f3a="$root/tests/fixtures/review/M5-F3a/tools"
jvm=(-XX:TieredStopAtLevel=1 -XX:+UseSerialGC -XX:-UsePerfData -XX:ActiveProcessorCount=1)
jc=(-J-XX:TieredStopAtLevel=1 -J-XX:+UseSerialGC -J-XX:ActiveProcessorCount=1)
lib="$root/frontend/cli/build/install/achates/lib"
# outside the checkout (git apply must find no repository, the runner refuses a scratch under it), by its real path
tmp="$(mktemp -d)" && tmp="$(cd "$tmp" && pwd -P)" && [ -n "$tmp" ] || { echo "FAIL no temporary directory"; exit 1; }
trap 'chmod -R u+w "$tmp" 2> /dev/null; rm -rf "$tmp"' EXIT     # the runner keeps its snapshot read-only

echo "== 1. the entry's patch, the patch less its reader's part and the proposal on tools/S4Switch.java"
patch="$root/mutation/patches/$id.patch"
variants=("$id")
if [ ! -f "$patch" ]; then fail "no $patch"
else
  python3 "$here/tools/rest.py" "$patch" IrReader.java "$tmp/less-reader.patch" > "$tmp/rest.txt" 2> "$tmp/rest.err" || { cat "$tmp/rest.err"; fail "tools/rest.py"; }
  if [ -f "$tmp/less-reader.patch" ]; then
    variants+=("$tmp/less-reader.patch")
    echo "     the entry's patch has a part outside IrReader.java: $(tr '\n' ' ' < "$tmp/rest.txt")"
  fi
  cp "$here/repair/$id.patch" "$tmp/repair.patch"; variants+=("$tmp/repair.patch")
  mkdir -p "$tmp/cls"
  if javac "${jc[@]}" -g -d "$tmp/cls" "$here/tools/S4Switch.java" "$here/tools/S4Own.java" > "$tmp/javac.txt" 2>&1 \
     && javap "${jc[@]}" -p -s -cp "$tmp/cls" review.S4Own | python3 "$root/tests/fixtures/review/M4-F4/tools/ids.py" | grep -v '#<init>' > "$tmp/own.ids" \
     && javap "${jc[@]}" -p -s -cp "$tmp/cls" review.S4Switch | python3 "$root/tests/fixtures/review/M4-F4/tools/ids.py" | grep -v '#<init>' > "$tmp/lift.ids" \
     && [ "$(grep -c . "$tmp/lift.ids")" = 5 ]; then
    # the probe driver lifts in its own JVM: compiled and started with java -cp, never by the source-file launcher
    if javac "${jc[@]}" -nowarn -d "$tmp/plant5" "$f3a/Plant5.java" > "$tmp/javac-plant5.txt" 2>&1; then
      java "${jvm[@]}" -cp "$tmp/plant5" Plant5 "$root" "$lib" "$tmp/plant" "$tmp/cls" "$tmp/own.ids" "$tmp/lift.ids" "${variants[@]}" > "$tmp/plant5.txt" 2>&1 \
        || { grep -v '^ok ' "$tmp/plant5.txt" | head -5; fail "the probe driver (a variant does not apply or compile)"; }
      if [ -d "$tmp/plant/control" ]; then
        python3 "$here/tools/judge.py" "$tmp/plant" "$f3a" "$here/expected/repair.tsv" ${S4_WRITE:+--write} || fail "tools/judge.py"
      else head -5 "$tmp/plant5.txt"; fail "the probe driver ran no control"; fi
    else head -10 "$tmp/javac-plant5.txt"; fail "review/M5-F3a's tools/Plant5.java does not compile"; fi
  else head -10 "$tmp/javac.txt"; fail "javac or javap on the probes (wanted the five methods of S4Switch)"; fi
fi

if [ "$deep" = 1 ]; then
  echo "== deep 2. achates mutate --check-patches --with-waiting --keep --only $id: the mutant's dump of every fixture"
  # the product's launch, with a new empty result store of the set's own and a scratch outside the checkout (as review/M3-T18's --deep)
  (cd "$root" && ACHATES_CACHE="$tmp/store" bin/achates mutate --check-patches --with-waiting --keep --only "$id" --scratch "$tmp/scratch" --root "$root" 2> "$tmp/check-patches.err") > "$tmp/check-patches.txt"
  code=$?
  sed 's/^/     /' "$tmp/check-patches.txt" | cut -c1-300
  control="$tmp/scratch/shared/plants/ir/dump"; mutant="$tmp/scratch/m/$id/dump"
  changed="$(sed -n "s/^$id  *applies, compiles, changed \([0-9][0-9]*\)\( (.*)\)\{0,1\} ([0-9]* s)\$/\1/p" "$tmp/check-patches.txt")"
  if [ "$code" != 0 ] || [ -z "$changed" ] || [ "$changed" = 0 ]; then
    tail -n 3 "$tmp/check-patches.err" | cut -c1-300; fail "the entry does not print 'applies, compiles, changed <n>' with n > 0 (exit $code)"
  elif [ ! -d "$control" ] || [ ! -d "$mutant" ]; then fail "no kept dump of the control ($control) or of the mutant ($mutant)"
  else
    (cd "$control" && find . -name '*.error' | sort) > "$tmp/control.errors"
    (cd "$mutant" && find . -name '*.error' | sort) > "$tmp/mutant.errors"
    comm -13 "$tmp/control.errors" "$tmp/mutant.errors" > "$tmp/new.errors"
    n="$(grep -c . "$tmp/new.errors")"
    if [ "$n" = 0 ]; then echo "ok   $changed part(s) change and none is an error where the control's is none: what the mutant changes is a document or a model"
    else
      f="$(head -n 1 "$tmp/new.errors")"
      echo "     first: ${f#./}: $(head -c 260 "$mutant/$f")"
      fail "$n of the $changed changed part(s) are an error where the control's part is none: the plant refuses documents the control takes, and a suite that meets the refusal 'catches' the entry by it"
    fi
  fi
fi

echo "M12-S4 review: $fails failed ($([ "$deep" = 1 ] && echo '--deep: the probes and the dump of the mutant over every fixture' || echo 'the gate part: the probes'))"
if [ "$fails" = 0 ]; then echo "M12-S4 review fixtures: all ok"; else echo "M12-S4 review fixtures: FAILED" >&2; exit 1; fi
