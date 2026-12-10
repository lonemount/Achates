#!/usr/bin/env bash
# M12-T7g acceptance plants: stale, missing, broken and concurrent checkout builds.
set -uo pipefail

root="$(cd "$(dirname "${BASH_SOURCE[0]}")/../../.." && pwd)"
bash "$root/scripts/lake.sh" --root "$root" --check || exit 1

fail() {
  echo "m12-t7g plants: FAIL: $*" >&2
  exit 1
}

[ -x "$root/frontend/cli/build/install/achates/bin/achates" ] \
  || fail "the CLI install is absent (run t0's Gradle install first)"

mkdir -p "$root/build"
scratch="$(mktemp -d "$root/build/m12-t7g-plants.XXXXXX")" || exit 2
trap 'rm -rf "$scratch"' EXIT
copy="$scratch/copy"
mkdir -p "$copy/docs/promise" "$copy/frontend/cli/build" \
  "$copy/tests/fixtures/expected/ir/assembler/java/spec" \
  "$copy/tests/fixtures/expected/manifest/assembler/java/spec"
cp -a "$root/lean" "$root/scripts" "$root/bin" "$root/versions.toml" "$copy/"
cp -a "$root/docs/promise/proof-templates.md" "$copy/docs/promise/"
cp -a "$root/frontend/cli/build/install" "$copy/frontend/cli/build/"
cp -a "$root/tests/fixtures/expected/ir/assembler/java/spec/AllStaticField.ir.json" \
  "$copy/tests/fixtures/expected/ir/assembler/java/spec/"
cp -a "$root/tests/fixtures/expected/manifest/assembler/java/spec/AllStaticField.manifest.json" \
  "$copy/tests/fixtures/expected/manifest/assembler/java/spec/"

export ACHATES_NO_REBUILD=1
manifest="$copy/tests/fixtures/expected/manifest/assembler/java/spec/AllStaticField.manifest.json"
ir="$copy/tests/fixtures/expected/ir/assembler/java/spec/AllStaticField.ir.json"
package="$scratch/package"
"$copy/bin/achates" lean --lean-dir "$copy/lean" --manifest "$manifest" --out "$package" "$ir" \
  > "$scratch/package-generate.log" 2>&1 || fail "cannot generate the honest package"
bash "$copy/scripts/lake.sh" --root "$copy" -C "$package" build Types Consts Funs Ir Tv \
  > "$scratch/package-build.log" 2>&1 || fail "cannot build the honest package"

last_rc=0
last_stdout=""
last_stderr=""
last_ms=0
run_wrapper() {
  local label="$1" start end
  last_stdout="$scratch/$label.stdout"
  last_stderr="$scratch/$label.stderr"
  start="$(date +%s%N)"
  bash "$copy/scripts/tv-check.sh" --package "$package" --manifest "$manifest" --ir "$ir" \
    > "$last_stdout" 2> "$last_stderr"
  last_rc=$?
  end="$(date +%s%N)"
  last_ms=$(((end - start) / 1000000))
}

require_honest() {
  local label="$1"
  run_wrapper "$label"
  [ "$last_rc" = 0 ] || fail "$label: honest wrapper exit $last_rc"
  grep -qxF 'tv-check: 2 accepted, 2 validated, 0 uncovered' "$last_stdout" \
    || fail "$label: honest verdict is absent"
  ! grep -Eq '^(Build completed|[[:space:]]*[✔ℹ])' "$last_stdout" \
    || fail "$label: build output reached stdout"
  printf '%s\thonest\twall_ms=%s\n' "$label" "$last_ms"
}

checkout_digest() {
  {
    find -P "$copy/lean" -type f -name '*.olean' -print0 | LC_ALL=C sort -z \
      | while IFS= read -r -d '' file; do
          printf 'f %s\0' "$file"
          sha256sum < "$file"
        done
    printf 'f %s\0' "$copy/lean/AchatesProof/TvCheck/Main.lean"
    sha256sum < "$copy/lean/AchatesProof/TvCheck/Main.lean"
  } | sha256sum | cut -c1-64
}

source="$copy/lean/AchatesProof/TvCheck/Source.lean"

# (i) A source refusal newer than the build is compiled before the verdict.
require_honest source-control
[ "$(grep -cF 'if typesOnly && !admittedTypeCommand classes stx then' "$source")" = 1 ] \
  || fail "the Source.lean plant has no unique anchor"
sed -i 's/if typesOnly && !admittedTypeCommand classes stx then/if typesOnly then/' "$source"
run_wrapper source-stale
[ "$last_rc" = 1 ] && grep -q $'\ttypes.command\t' "$last_stdout" \
  || fail "source-stale: the rebuilt check did not refuse by types.command (exit $last_rc)"
printf 'source-stale\trefused types.command\twall_ms=%s\n' "$last_ms"
cp -a "$root/lean/AchatesProof/TvCheck/Source.lean" "$source"
touch "$source"
require_honest source-honest

# (ii) Check modules compiled from the older review commit cannot survive current sources.
old=987fd9586
mapfile -t old_files < <(git -C "$root" diff --name-only "$old" HEAD -- lean/AchatesProof/TvCheck/)
[ "${#old_files[@]}" = 8 ] || fail "old-check plant expected 8 changed modules, found ${#old_files[@]}"
for file in "${old_files[@]}"; do
  git -C "$root" show "$old:$file" > "$copy/$file" || fail "cannot read $old:$file"
  touch "$copy/$file"
done
bash "$copy/scripts/lake.sh" --root "$copy" -C "$copy/lean" build AchatesProof.TvCheck.Main \
  > "$scratch/old-check-build.log" 2>&1 || fail "cannot build the old check modules"
for file in "${old_files[@]}"; do
  cp -a "$root/$file" "$copy/$file"
  touch "$copy/$file"
done
old_digest="$(checkout_digest)"
require_honest old-check-stale
current_digest="$(checkout_digest)"
[ "$old_digest" != "$current_digest" ] || fail "old-check plant did not replace the compiled checkout"
require_honest old-check-honest
[ "$current_digest" = "$(checkout_digest)" ] || fail "old-check honest control changed the checkout build"

# (iii) Missing check products are rebuilt before the program starts.
lib_check="$copy/lean/.lake/build/lib/lean/AchatesProof/TvCheck"
ir_check="$copy/lean/.lake/build/ir/AchatesProof/TvCheck"
[ -d "$lib_check" ] && [ -d "$ir_check" ] || fail "the check products are absent before the missing-product plant"
mv "$lib_check" "$scratch/missing-lib"
mv "$ir_check" "$scratch/missing-ir"
require_honest products-missing
[ -d "$lib_check" ] && [ -d "$ir_check" ] || fail "the wrapper did not restore the check products"
require_honest products-honest

# (iv) A failed checkout build has no program verdict on stdout.
printf '\nthis_is_not_a_Lean_command\n' >> "$source"
run_wrapper broken-build
[ "$last_rc" = 3 ] || fail "broken-build: the invalid module returned $last_rc, not the wrapper's no-verdict exit 3"
[ ! -s "$last_stdout" ] || fail "broken-build: the wrapper or program wrote stdout"
grep -Eq 'error:|error\[' "$last_stderr" || fail "broken-build: the build error is absent from stderr"
printf 'broken-build\tbuild failed, no verdict\twall_ms=%s\n' "$last_ms"
cp -a "$root/lean/AchatesProof/TvCheck/Source.lean" "$source"
touch "$source"
require_honest broken-build-honest

# (v) Four no-change starts serialize safely and do not change replay inputs.
require_honest concurrent-control
before="$(checkout_digest)"
pids=()
for n in 1 2 3 4; do
  (
    start="$(date +%s%N)"
    bash "$copy/scripts/tv-check.sh" --package "$package" --manifest "$manifest" --ir "$ir" \
      > "$scratch/concurrent-$n.stdout" 2> "$scratch/concurrent-$n.stderr"
    rc=$?
    end="$(date +%s%N)"
    printf '%s\t%s\n' "$rc" "$(((end - start) / 1000000))" > "$scratch/concurrent-$n.result"
    exit "$rc"
  ) &
  pids+=("$!")
done
parallel_rc=0
for pid in "${pids[@]}"; do wait "$pid" || parallel_rc=1; done
[ "$parallel_rc" = 0 ] || fail "one of the four concurrent starts failed"
for n in 1 2 3 4; do
  read -r rc ms < "$scratch/concurrent-$n.result"
  [ "$rc" = 0 ] || fail "concurrent-$n: exit $rc"
  grep -qxF 'tv-check: 2 accepted, 2 validated, 0 uncovered' "$scratch/concurrent-$n.stdout" \
    || fail "concurrent-$n: honest verdict is absent"
  printf 'concurrent-%s\thonest\twall_ms=%s\n' "$n" "$ms"
done
[ "$before" = "$(checkout_digest)" ] || fail "the four starts changed the checkout replay digest"

echo "m12-t7g plants: all ok"
