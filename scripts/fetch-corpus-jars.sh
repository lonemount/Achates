#!/usr/bin/env bash
# Fetches the jars of realworld/libs.toml into realworld/jars/ (or --jars DIR) by their urls and checks each SHA-256 against the file (M7-T2).
# `achates eval-corpus` downloads nothing: it reads these jars and stops on a missing one or a hash that differs. The jars are not committed
# (.gitignore). With library names, only those libraries and the jars of their dependencies.
#
#   scripts/fetch-corpus-jars.sh [--libs FILE] [--jars DIR] [NAME...]
#
# Exit 0: every wanted jar is in place with the pinned hash. Exit 1: a download failed or a hash differs (the bad file is removed).
set -euo pipefail

libs="realworld/libs.toml"
jars=""
names=()
while [ $# -gt 0 ]; do
  case "$1" in
    --libs) libs="$2"; shift 2 ;;
    --jars) jars="$2"; shift 2 ;;
    -h|--help) sed -n '2,10p' "$0"; exit 0 ;;
    -*) echo "fetch-corpus-jars: unknown option $1" >&2; exit 1 ;;
    *) names+=("$1"); shift ;;
  esac
done
[ -f "$libs" ] || { echo "fetch-corpus-jars: $libs is not there" >&2; exit 1; }
[ -n "$jars" ] || jars="$(dirname "$libs")/jars"
mkdir -p "$jars"

# One line for each table: kind (L library, D dependency), the library it belongs to, file, url, sha256.
records="$(awk '
  function flush() { if (file != "") print kind "\t" lib "\t" file "\t" url "\t" sha; file = ""; url = ""; sha = "" }
  function value(s) { sub(/^[^=]*=[ \t]*"/, "", s); sub(/"[ \t]*(#.*)?$/, "", s); return s }
  /^\[\[library\]\]/ { flush(); kind = "L"; lib = ""; next }
  /^\[\[library\.dependencies\]\]/ { flush(); kind = "D"; next }
  /^name[ \t]*=/ { if (kind == "L") lib = value($0); next }
  /^file[ \t]*=/ { file = value($0); next }
  /^url[ \t]*=/ { url = value($0); next }
  /^sha256[ \t]*=/ { sha = value($0); next }
  END { flush() }
' "$libs")"

fail=0
declare -A done_files=()
while IFS=$'\t' read -r kind lib file url sha; do
  [ -n "$file" ] || continue
  if [ ${#names[@]} -gt 0 ]; then
    wanted=0
    for n in "${names[@]}"; do [ "$n" = "$lib" ] && wanted=1; done
    [ "$wanted" = 1 ] || continue
  fi
  [ -z "${done_files[$file]:-}" ] || continue
  done_files[$file]=1
  target="$jars/$file"
  if [ -f "$target" ] && [ "$(sha256sum "$target" | cut -d' ' -f1)" = "$sha" ]; then
    echo "have   $file"
    continue
  fi
  tmp="$(mktemp "$jars/.fetch.XXXXXX")"
  if ! curl -fsSL --retry 3 -o "$tmp" "$url"; then
    echo "FAILED $file: cannot fetch $url" >&2
    rm -f "$tmp"; fail=1; continue
  fi
  actual="$(sha256sum "$tmp" | cut -d' ' -f1)"
  if [ "$actual" != "$sha" ]; then
    echo "FAILED $file: SHA-256 is $actual, $libs pins $sha ($url)" >&2
    rm -f "$tmp"; fail=1; continue
  fi
  chmod 0644 "$tmp"
  mv "$tmp" "$target"
  echo "fetched $file"
done <<< "$records"
exit $fail
