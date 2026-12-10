#!/usr/bin/env bash
# Reviewer step 2 (M5-mutdeep-f2), F41: K (d)'s Ш2 comparison of a line that judges no result, run twice through the BUILT KSteps with a
# directory made beside the denied store in between (tools/DomLine2.java). It must PASS; on the branch it is RED, because the domain
# helper's own stderr line `domain: abi 6, {read=N, ...}` counts the entries above the denied path and no mask covers it.
# The install of the worktree stands for both A and B (the case runs the line under B only); the denied store is a new directory
# beneath a new /var/tmp parent, never the session's store.
#   bash tests/fixtures/review/M5-mutdeep-f2/tools/domline2.sh      (from the worktree's root; about 20 s)
set -u
CO=$(pwd -P); here=$(cd "$(dirname "$0")" && pwd -P)
JDK=/opt/java/openjdk; INSTALL=$CO/frontend/cli/build/install/achates
[ -x "$INSTALL/bin/achates" ] || { echo "the install is not there"; exit 2; }
V=$(mktemp -d /var/tmp/rv2-domline.XXXXXXXX); mkdir -p "$V/cls" "$V/empty" "$V/scratch" "$V/denied-parent/denied" "$V/store"
"$JDK/bin/javac" --release 21 --enable-preview --class-path "$V/empty" --source-path "$V/empty" -d "$V/cls" \
  "$CO"/mutation/{CodeCacheReading,KSteps,K5,KPlants,KRows,KReads,KStores,K0,K0Cases,KLines,RunCatalog,GateListing,FixtureSelection,CliModel,StoreWalk,NativeDomain,NativeTrace,TraceRecord,TraceKinds}.java \
  "$here/DomLine2.java" 2> "$V/javac.err" || { cat "$V/javac.err"; exit 2; }
tc=$(realpath -e "${ELAN_HOME:-/cache/elan}/toolchains/$(sed 's#/#--#; s#:#---#' "$CO/lean/lean-toolchain")")
( unset ACHATES_CACHE_BELOW JAVA_OPTS JAVA_TOOL_OPTIONS JDK_JAVA_OPTIONS _JAVA_OPTIONS; export ACHATES_CACHE=$V/store
  "$JDK/bin/java" --enable-preview --enable-native-access=ALL-UNNAMED -XX:-UsePerfData --class-path "$V/cls" DomLine2 \
    "$CO" "$(git -C "$CO" merge-base main HEAD)" "$(git -C "$CO" rev-parse HEAD)" "$INSTALL" "$INSTALL" "$V/scratch" "$V/cls" "$tc" "$V/denied-parent/denied" ) > "$V/out" 2> "$V/err"
grep -E 'stderr line 1|OUTCOME' "$V/out" | cut -c1-160
grep -q '^OUTCOME	PASS' "$V/out" && { echo "domline2: PASS"; exit 0; } || { echo "domline2: not PASS (F41)"; exit 1; }
