#!/usr/bin/env bash
# A helper of probes2.sh (not a fixture): scripts/gate-probe.sh as B7 of revision 2 describes it, a prototype. Each of its three commands runs
# under /usr/bin/env -i with constants the script holds (the image's directories of javac, java and lean, then /usr/bin:/bin; the toolchain
# home lean needs). It reads the committed scripts/probe files, so its CPU compares with the committed quiet CPU.
set -euo pipefail
here="$(cd "$(dirname "${BASH_SOURCE[0]}")/../../../../.." && pwd)"
E=(/usr/bin/env -i PATH=/opt/java/openjdk/bin:/cache/elan/bin:/usr/bin:/bin ELAN_HOME=/cache/elan HOME=/nonexistent)
tmp="$(mktemp -d)"; trap 'rm -rf "$tmp"' EXIT
"${E[@]}" javac -d "$tmp" "$here/scripts/probe/Probe.java"
"${E[@]}" java -cp "$tmp" Probe > "$tmp/out"
[ -s "$tmp/out" ]
"${E[@]}" sh -c 'cd "$1" && exec lean "$2"' - "$here/lean" "$here/scripts/probe/Probe.lean" > "$tmp/lean.out"
