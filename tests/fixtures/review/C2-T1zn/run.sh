#!/usr/bin/env bash
# Judge the shape comparison and the accounting of the generated TV row.
set -eu
deep=0
if [[ ${1:-} == --deep ]]; then deep=1; shift; fi
root="$(cd "${1:-.}" && pwd)"
here="$(cd "$(dirname "$0")" && pwd)"
mkdir -p "$root/build"
work="$(mktemp -d "$root/build/c2-t1zn-review.XXXXXX")"
trap 'rm -rf "$work"' EXIT
lib="$root/frontend/cli/build/install/achates/lib/*"
python3 -I "$here/cases.py" "$work/sources"
javac -cp "$lib" -d "$work/tools" "$here"/*.java
rc=0
java -cp "$work/tools:$lib" achates.cli.Review "$work" "$root" || rc=1
if ((deep)); then
    bash "$here/row.sh" "$work" "$root" || rc=1
fi
exit "$rc"
