#!/usr/bin/bash
# Run only the existing orphan-reading case, exactly ten times, unchanged checks.
# From the repository root: bash docs/notes/m6-flake2-f1/run-reading-ten.sh
set -uo pipefail
set -- --library
. scripts/gate.sh
case_root="$(mktemp -d "$PWD/build/m6-flake2-f1.XXXXXX")"
trap 'rm -rf "$case_root"' EXIT
TABLE_CLASSES="$case_root/classes"
mkdir -p "$TABLE_CLASSES"
/usr/bin/env -i /opt/java/openjdk/bin/javac --enable-preview --release 21 \
  -d "$TABLE_CLASSES" scripts/GateSupervisor.java || exit 1
# Select reading alone, as triage did. No assertion or worker is rewritten.
sed 's/for mode in reading exit; do/for mode in reading; do/' \
  scripts/gate-budget-test.sh > "$case_root/reading.sh"
. "$case_root/reading.sh"
check() {
  if [[ "$2" == 0 ]]; then
    printf 'self-test ok: %s\n' "$1"
  else
    printf 'self-test FAIL: %s\n' "$1"
    bad=1
  fi
}
printf 'UTC=%s cpuset=%s CLK_TCK=%s\n' "$(date -u +%FT%TZ)" \
  "$(< /sys/fs/cgroup/cpuset.cpus.effective)" "$(getconf CLK_TCK)"
printf 'worker-source-sha256=%s\n' "$(sha256sum scripts/gate-budget-test.sh)"
failures=0
for run in {1..10}; do
  start_us="$(now_us)"
  printf '\n== run %s start=%s load=%s\n' "$run" "$(date -u +%FT%TZ)" "$(< /proc/loadavg)"
  (
    bad=0
    orphan_budget_self_test "$case_root/run-$run"
    exit "$bad"
  )
  rc=$?
  printf 'run %s result=%s wall-us=%s load=%s\n' "$run" "$rc" \
    "$(( $(now_us) - start_us ))" "$(< /proc/loadavg)"
  if ((rc != 0)); then failures=$((failures + 1)); fi
done
printf '\nten runs: %s passed, %s failed\n' "$((10 - failures))" "$failures"
[[ "$failures" == 0 ]]
