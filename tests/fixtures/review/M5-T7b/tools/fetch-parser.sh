#!/usr/bin/env bash
# Download Ubuntu noble's AppArmor 4.0.1 parser (the host's version) and unpack it under <dir>; nothing is installed or loaded.
# The two package hashes are the ones the container change's notes record. Network; not run by the gate.
# Usage: tools/fetch-parser.sh <dir>     then: ACHATES_APPARMOR_PARSER=<dir> tools/pin.sh [<repo root>]
set -euo pipefail
dir="${1:?usage: fetch-parser.sh <dir>}"
mkdir -p "$dir/deb"
pool=https://archive.ubuntu.com/ubuntu/pool/main/a/apparmor
while read -r sum deb; do
  [ -f "$dir/deb/$deb" ] || curl -sSf -o "$dir/deb/$deb" "$pool/$deb"
  echo "$sum  $dir/deb/$deb" | sha256sum -c --quiet
  dpkg-deb -x "$dir/deb/$deb" "$dir"
done <<'EOF'
59af23f557d666039708ec176aa056d2fd85125dabd452accf6d86f5c608fb74 apparmor_4.0.1really4.0.1-0ubuntu0.24.04.9_amd64.deb
75b570d7517e24c3693c4503b4691ac1fd82934d93faa91460309f22104c5617 libapparmor1_4.0.1really4.0.1-0ubuntu0.24.04.9_amd64.deb
EOF
LD_LIBRARY_PATH="$dir/usr/lib/x86_64-linux-gnu" "$dir/sbin/apparmor_parser" --config-file /dev/null --version | head -1
