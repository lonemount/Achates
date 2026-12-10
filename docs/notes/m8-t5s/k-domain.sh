#!/usr/bin/env bash
# M8-T5s, item 2: the K steps' cold build (mutation/KSteps.java `cold`) now runs the Lake route inside the native domain (mutation/NativeDomain.java) instead
# of the toolchain's `bin/lake`. This runs the route's line for a tree (default: the probe's plant, a full copy of the checkout) in that domain, in the
# environment `RunCatalog.environmentForOwner` builds (the pinned toolchain's bin, then the JDK's, then the system's), with the session store denied for reads,
# once with `--version` and once with `build AchatesExec`, and prints what each said. Run docs/notes/m8-t5s/probe.sh plant first (or give another tree).
#
#   docs/notes/m8-t5s/k-domain.sh [TREE]
set -uo pipefail
here="$(cd "$(dirname "${BASH_SOURCE[0]}")/../../.." && pwd)"
tree="$(cd "${1:-$here/build/m8-t5s-probe/plant}" && pwd)"
work="$(mktemp -d "$here/build/k-domain.XXXXXX")"
mkdir -p "$work/classes" "$work/scratch/home" "$work/store" "$work/owner"
jdk="$(dirname "$(dirname "$(readlink -f "$(command -v java)")")")"
pin="$(cat "$tree/lean/lean-toolchain")"; tc="${ELAN_HOME:-$HOME/.elan}/toolchains/${pin//\//--}"; tc="${tc//:/---}"
"$jdk/bin/javac" --release 21 --enable-preview -d "$work/classes" "$here/mutation/NativeDomain.java" 2>&1 | grep -v '^Note' || true
domain() {   # domain <lake arguments...>: the route's line for the tree, in the domain
  local line; line=("$tree/scripts/lake.sh" --root "$tree" -C "$tree/lean" "$@")
  env -i PATH="$tc/bin:$jdk/bin:/usr/local/bin:/usr/bin:/bin" JAVA_HOME="$jdk" ELAN_HOME="${ELAN_HOME:-$HOME/.elan}" HOME="$work/owner/home" \
      XDG_CACHE_HOME="$work/owner/cache" XDG_CONFIG_HOME="$work/owner/config" TMPDIR="$work/owner/tmp" GIT_CEILING_DIRECTORIES="$work" ACHATES_CACHE="$work/store" ACHATES_NO_REBUILD=1 LANG=C LC_ALL=C \
      "$jdk/bin/java" --enable-preview --enable-native-access=ALL-UNNAMED -XX:-UsePerfData --class-path "$work/classes" NativeDomain \
      --scratch "$(dirname "$tree")" --store "$work/store" --deny-read "$work/store" --tmp -- "${line[@]}"
}
mkdir -p "$work/owner/home" "$work/owner/cache" "$work/owner/config" "$work/owner/tmp"
domain --version; echo "[domain] --version: exit $?"
domain build AchatesExec 2>&1 | tail -3; echo "[domain] build AchatesExec: exit ${PIPESTATUS[0]}"
echo "work directory: $work"
