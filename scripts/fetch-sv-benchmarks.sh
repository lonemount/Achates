#!/usr/bin/env bash
# scripts/fetch-sv-benchmarks.sh [DIR]: the SV-Benchmarks checkout that `achates adapt` reads (M4-T8b): the commit of versions.toml [sv_benchmarks], with
# `java/` and `LICENSES/` (the license files of the sets are links into it), `.reuse/` and `debian/` (the files that state licenses by path, rule 3 of
# docs/promise/licenses.md) and the files of the root (its README, `REUSE.toml` and license files, which rules 1 and 3 read). DIR defaults to build/upstream/sv-benchmarks. A checkout that is already at the commit is left as it is.
# It needs the network once; `achates adapt` itself does not. Exit 0 when DIR is at the commit, 1 otherwise.
#   scripts/fetch-sv-benchmarks.sh --self-test      with a stand-in repository (file://), in a scratch directory; no network
# SV_BENCHMARKS_VERSIONS names another versions.toml (the self-test's).
set -uo pipefail
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# toml_get <file> <table> <key>: the string value of key in [table] (as scripts/bootstrap.sh reads it).
toml_get() {
  awk -v t="[$2]" -v k="$3" '
    /^\[/ { cur = $1; sub(/#.*/, "", cur) }
    cur == t && $0 ~ "^" k "[ \t]*=" {
      v = $0; sub(/^[^=]*=[ \t]*/, "", v)
      if (match(v, /^"[^"]*"/)) { print substr(v, 2, RLENGTH - 2); exit }
    }' "$1"
}

fetch() {
  set -e
  local versions="${SV_BENCHMARKS_VERSIONS:-$here/../versions.toml}" url commit dir
  url="$(toml_get "$versions" sv_benchmarks url)"
  commit="$(toml_get "$versions" sv_benchmarks commit)"
  dir="$(realpath -m "${1:-$here/../build/upstream/sv-benchmarks}")"
  if [ -z "$url" ] || ! [[ "$commit" =~ ^[0-9a-f]{40}$ ]]; then echo "fetch-sv-benchmarks: $versions has no usable [sv_benchmarks] url and commit" >&2; return 1; fi
  if [ -d "$dir/.git" ] && [ "$(git -C "$dir" rev-parse HEAD 2>/dev/null || true)" = "$commit" ] && [ -d "$dir/java" ] &&
     [ "$(git -C "$dir" sparse-checkout list 2>/dev/null | LC_ALL=C sort | tr "\n" " ")" = ".reuse LICENSES debian java " ]; then
    echo "fetch-sv-benchmarks: $dir is at $commit"
    return 0
  fi
  rm -rf "$dir"
  mkdir -p "$dir"
  git -C "$dir" init -q
  git -C "$dir" remote add origin "$url"
  git -C "$dir" sparse-checkout init --cone
  git -C "$dir" sparse-checkout set java LICENSES .reuse debian
  # A shallow, blobless fetch of the one commit: the files of the four paths are fetched when they are checked out. `.reuse` and `debian` hold the files that state
  # licenses by path (rule 3 of docs/promise/licenses.md): `.reuse/dep5` and `debian/copyright`; the cone checks out a root file such as `REUSE.toml` by itself.
  git -C "$dir" fetch -q --depth 1 --filter=blob:none origin "$commit"
  git -C "$dir" checkout -q --detach FETCH_HEAD
  local have
  have="$(git -C "$dir" rev-parse HEAD)"
  if [ "$have" != "$commit" ]; then echo "fetch-sv-benchmarks: $dir is at $have, not $commit" >&2; return 1; fi
  echo "fetch-sv-benchmarks: $dir is at $commit"
}

self_test() {
  local scratch bad=0 src commit second
  check() { if [ "$2" = 0 ]; then echo "self-test ok: $1"; else echo "self-test FAIL: $1"; bad=1; fi; }
  scratch="$(mktemp -d)"
  trap 'rm -rf "$scratch"' RETURN
  src="$scratch/src"
  mkdir -p "$src/java/set/task" "$src/LICENSES" "$src/c/other" "$src/.reuse" "$src/debian"
  echo "root readme" > "$src/README.md"
  echo "mit" > "$src/LICENSES/MIT.txt"
  ln -s ../../LICENSES/MIT.txt "$src/java/set/LICENSE.MIT.txt"
  echo "class Main {}" > "$src/java/set/task/Main.java"
  echo "not wanted" > "$src/c/other/big.c"
  echo "Files: *" > "$src/.reuse/dep5"
  echo "Files: *" > "$src/debian/copyright"
  git -C "$src" init -q
  git -C "$src" config uploadpack.allowFilter true
  git -C "$src" config uploadpack.allowAnySHA1InWant true
  git -C "$src" add -A
  git -C "$src" -c user.name=t -c user.email=t@t commit -q -m one
  commit="$(git -C "$src" rev-parse HEAD)"
  printf '[sv_benchmarks]\nurl = "file://%s"\ncommit = "%s"\nsets = "set"\n' "$src" "$commit" > "$scratch/versions.toml"
  SV_BENCHMARKS_VERSIONS="$scratch/versions.toml" "$here/fetch-sv-benchmarks.sh" "$scratch/co" > "$scratch/out1" 2>&1
  check "a fresh fetch ends at the pinned commit (exit 0)" "$?"
  [ "$(git -C "$scratch/co" rev-parse HEAD)" = "$commit" ]; check "the checkout's HEAD is the pinned commit" "$?"
  [ "$(cat "$scratch/co/java/set/LICENSE.MIT.txt" 2>/dev/null)" = "mit" ]; check "a link of java/ into LICENSES/ resolves (LICENSES/ is fetched)" "$?"
  [ -f "$scratch/co/README.md" ]; check "the files of the root are there" "$?"
  [ -f "$scratch/co/.reuse/dep5" ]; check "the files that state licenses by path are checked out (.reuse/dep5)" "$?"
  [ -f "$scratch/co/debian/copyright" ]; check "the files that state licenses by path are checked out (debian/copyright)" "$?"
  [ ! -e "$scratch/co/c/other/big.c" ]; check "a directory that is not asked for is not checked out" "$?"
  SV_BENCHMARKS_VERSIONS="$scratch/versions.toml" "$here/fetch-sv-benchmarks.sh" "$scratch/co" > "$scratch/out2" 2>&1
  check "a second run is accepted" "$?"
  [ "$(wc -l < "$scratch/out2")" = 1 ] && grep -q "is at $commit" "$scratch/out2"; check "a second run reads the checkout and does not fetch" "$?"
  git -C "$src" -c user.name=t -c user.email=t@t commit -q --allow-empty -m two
  second="$(git -C "$src" rev-parse HEAD)"
  sed -i "s/$commit/$second/" "$scratch/versions.toml"
  SV_BENCHMARKS_VERSIONS="$scratch/versions.toml" "$here/fetch-sv-benchmarks.sh" "$scratch/co" > "$scratch/out3" 2>&1
  [ "$(git -C "$scratch/co" rev-parse HEAD)" = "$second" ]; check "a new pin is fetched again" "$?"
  printf '[sv_benchmarks]\nurl = "file://%s"\ncommit = "abc"\n' "$src" > "$scratch/short.toml"
  SV_BENCHMARKS_VERSIONS="$scratch/short.toml" "$here/fetch-sv-benchmarks.sh" "$scratch/co2" > "$scratch/out4" 2>&1
  [ "$?" = 1 ]; check "a pin that is not a full commit is refused (exit 1)" "$?"
  return "$bad"
}

case "${1:-}" in
  --self-test) self_test ;;
  *) fetch "${1:-}" ;;
esac
