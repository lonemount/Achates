#!/usr/bin/env bash
# Write expected/exprs/<sha256>.exprs for the tree's containers/apparmor-perimeter and for every variants/*.apparmor, from the pinned
# parser's --dump=rule-exprs (compile only: --skip-kernel-load --skip-cache, the package's include tree, its abi/4.0 as the kernel
# features; abi/3.0 gives the same mount lines). With --compare, write nothing and fail when a pin differs from the parser's output.
# With --into <dir>, write only the tree's profile's pin, into <dir> (run.sh's live judgement of a text not yet pinned).
# Usage: ACHATES_APPARMOR_PARSER=<dir from tools/fetch-parser.sh> tools/pin.sh [--compare | --into <dir>] [<repo root>]
set -euo pipefail
here="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
mode=write; into=""
case "${1:-}" in
  --compare) mode=compare; shift ;;
  --into) mode=into; into="$(cd "${2:?--into needs a directory}" && pwd)"; shift 2 ;;
esac
root="$(cd "${1:-.}" && pwd)"
p="${ACHATES_APPARMOR_PARSER:?set ACHATES_APPARMOR_PARSER to a directory made by tools/fetch-parser.sh}"
p="$(cd "$p" && pwd)"
tmp="$(mktemp -d)"; trap 'rm -rf "$tmp"' EXIT
profiles=("$root/containers/apparmor-perimeter")
[ "$mode" = into ] || profiles+=("$here"/variants/*.apparmor)
bad=0
for f in "${profiles[@]}"; do
  LD_LIBRARY_PATH="$p/usr/lib/x86_64-linux-gnu" "$p/sbin/apparmor_parser" --config-file /dev/null --skip-kernel-load --skip-cache \
    --base "$p/etc/apparmor.d" --kernel-features "$p/etc/apparmor.d/abi/4.0" --dump=rule-exprs "$f" > "$tmp/dump" 2>&1
  python3 "$here/tools/mounts.py" pin "$tmp/dump" "$f" > "$tmp/pin"
  name="$(sha256sum "$f" | cut -d' ' -f1).exprs"
  case "$mode" in
    compare)
      if cmp -s "$tmp/pin" "$here/expected/exprs/$name"; then echo "ok pin ${f#$root/}"
      else echo "FAIL pin ${f#$root/} differs from the parser's output (or has no pin)"; bad=1; fi ;;
    into) cp "$tmp/pin" "$into/$name" ;;
    write) cp "$tmp/pin" "$here/expected/exprs/$name"; echo "wrote expected/exprs/$name for ${f#$root/}" ;;
  esac
done
exit "$bad"
