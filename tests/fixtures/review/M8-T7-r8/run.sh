#!/usr/bin/env bash
# M8-T7 rounds 8/9: test the amended promise's finite census boundary.
# Shell-only evidence, not a JVM verdict fixture. No timed checks.
set -euo pipefail
root="$(cd "${1:-$(dirname "$0")/../../../..}" && pwd)"
bash "$root/scripts/lake.sh" --root "$root" --check || exit 1
mkdir -p "$root/build"
work="$(mktemp -d "$root/build/m8-t7-r8-census.XXXXXX")"
trap 'rm -rf "$work"' EXIT
unset GIT_DIR GIT_WORK_TREE GIT_INDEX_FILE GIT_COMMON_DIR GIT_OBJECT_DIRECTORY GIT_ALTERNATE_OBJECT_DIRECTORIES
mkdir -p "$work/scripts"
if [ -f "$root/scripts/lake.sh" ]; then
  cp "$root/scripts/lake.sh" "$work/scripts/lake.sh"
else
  # The promise branch need not yet contain the builder's merged mechanics.
  git -C "$root" show main:scripts/lake.sh > "$work/scripts/lake.sh"
fi
git -C "$work" init -q
bad=0
for spelling in lake 'l\ake' "l''ake"; do
  printf '#!/usr/bin/env bash\n%s --version\n' "$spelling" > "$work/scripts/probe.sh"
  git -C "$work" add scripts
  rc=0
  out="$(bash "$work/scripts/lake.sh" --census 2>&1)" || rc=$?
  # A function in this child shell logs the resolved command. It starts no
  # process and writes no file; neither Lake nor a configuration is executed.
  observed="$(bash --noprofile --norc -c 'lake() { printf "CALLED lake %s\n" "$*"; }; eval "$1 --version"' _ "$spelling")"
  [ "$observed" = 'CALLED lake --version' ] || { echo "ERROR: shell control: $observed"; exit 2; }
  printf '%s: census exit %s; %s; %s\n' "$spelling" "$rc" "$out" "$observed"
  want=0; [ "$spelling" != lake ] || want=1
  if [ "$rc" != "$want" ]; then
    echo "FAIL: expected census exit $want for the documented form $spelling"
    bad=1
  fi
done
# Also record the intentional exception, without running the host probe.
git -C "$work" rm -q -f scripts/probe.sh
if [ -f "$root/scripts/gate-probe.sh" ]; then
  cp "$root/scripts/gate-probe.sh" "$work/scripts/gate-probe.sh"
else
  git -C "$root" show main:scripts/gate-probe.sh > "$work/scripts/gate-probe.sh"
fi
git -C "$work" add scripts/gate-probe.sh
rc=0
out="$(bash "$work/scripts/lake.sh" --census 2>&1)" || rc=$?
printf 'gate-probe exception: census exit %s; %s\n' "$rc" "$out"
[ "$rc" = 0 ] || { echo "FAIL: the documented host-probe exception was refused"; bad=1; }
exit "$bad"
