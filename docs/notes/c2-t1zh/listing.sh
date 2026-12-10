#!/usr/bin/env bash
# listing.sh <package> <manifest> <ir>: build the package's Types, Consts, Funs and Ir, then run the
# checkout's statement listing on them with the manifest (C2-T1n's isolated command, `Tv` left out).
# Prints the build's and the listing's exits, the listing's entry, unequal-words and missing counts, and
# the first 300 bytes of its stderr. Writes build.log, listing.txt and listing.err beside the package.
set -u
root="$(cd "$(dirname "$0")/../../.." && pwd)"
bash "$root/scripts/lake.sh" --root "$root" --check || exit 1
p="$1"; mf="$2"; ir="$3"; out="$(dirname "$p")"
bash "$root/scripts/lake.sh" --root "$root" -C "$p" build Types Consts Funs Ir > "$out/build.log" 2>&1; echo "model build rc=$?"
bash "$root/scripts/lake.sh" --root "$root" -C "$p" env lean --run "$root/scripts/check_statements.lean" Types Consts Funs Ir \
  --manifest Ir.doc "$mf" "$ir" > "$out/listing.txt" 2> "$out/listing.err"; rc=$?
printf 'listing rc=%s entries=%s unequal=%s missing=%s parts=%s\n' "$rc" "$(grep -c '^entry' "$out/listing.txt")" \
  "$(awk -F'\t' '$1 == "entry" && $4 != $5' "$out/listing.txt" | wc -l)" "$(grep -c '^missing' "$out/listing.txt")" \
  "$(grep -c '^def «#methodsmethodspart' "$p/Ir.lean")"
head -c 300 "$out/listing.err"; echo
