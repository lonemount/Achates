#!/usr/bin/env bash
# Read-only policy inventory; actual probes run only in this container or disposable namespaces.
set -uo pipefail
root=$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)
cd "$root"
case "${1:-}" in ''|--list|--peer) ;; *) echo 'usage: bash containers/check.sh [--list|--peer]' >&2; exit 2 ;; esac
for tool in java javac unshare sha256sum; do
  command -v "$tool" >/dev/null || { echo "UNAVAILABLE: $tool" >&2; exit 2; }
done
[ "$(uname -m)" = x86_64 ] || { echo 'UNSUPPORTED_ARCH: native x86-64 only' >&2; exit 2; }
[ -f frontend/cli/build/install/achates/lib/jackson-databind-2.20.1.jar ] || {
  # Resolve the pinned installed Jackson without baking its version into this check.
  compgen -G 'frontend/cli/build/install/achates/lib/jackson-databind-*.jar' >/dev/null || {
    echo 'UNAVAILABLE: build the pinned CLI install first (:frontend:cli:installDist)' >&2; exit 2;
  }
}
(cd containers/baseline && sha256sum -c SHA256SUMS) >/dev/null || exit 2
scratch=$(mktemp -d)
trap 'rm -rf "$scratch"' EXIT
javac --enable-preview --release 21 -cp 'frontend/cli/build/install/achates/lib/*' \
  -d "$scratch" containers/PolicyProbe.java || exit 2
probe=(java --enable-preview --enable-native-access=ALL-UNNAMED -Djava.io.tmpdir="$scratch" -cp "$scratch:$root/frontend/cli/build/install/achates/lib/*" PolicyProbe "$root/containers")
if [ "${1:-}" = --list ]; then
  echo 'PERIMETER <- M4-T10d amendment item 7: unshare --user --map-root-user --mount --pid --fork --mount-proc --net --uts --ipc --cgroup --time true'
  echo 'ADDED FORMS: private mount propagation, tmpfs, bind, read-only remount, fresh proc, pivot_root, umount2'
  echo 'Inventory: amd64/i386/x32, actual CapBnd and kernel; baseline syscalls indexes are zero-based.'
  "${probe[@]}" --list
  exit "$?"
fi
if [ "${1:-}" = --peer ]; then
  "${probe[@]}" --peer
  exit "$?"
fi
failed=0
echo "AppArmor label: $(cat /proc/self/attr/current)"
echo "Kernel: $(uname -r); $(rg '^Cap(Eff|Prm|Bnd|Amb):|^Seccomp:' /proc/self/status | tr '\n' ';')"
if [ "$(cat /proc/self/attr/current)" != 'achates-perimeter (enforce)' ]; then
  echo 'INCONCLUSIVE: expected enforced achates-perimeter; this is an observation run only'
  failed=1
fi
"${probe[@]}" --run || failed=1
if unshare --user --map-root-user --mount --pid --fork --mount-proc --net --uts --ipc --cgroup --time true; then
  echo 'ALLOWED: exact amendment-item-7 namespace/fresh-proc check'
else
  echo 'UNAVAILABLE: exact namespace/fresh-proc check; no perimeter, no key'
  failed=1
fi
# No --mount-proc here: the helper measures that mount separately and reports the failing form.
if unshare --user --map-root-user --mount --pid --fork --net --uts --ipc --cgroup --time "${probe[@]}" --apparmor; then
  echo 'ALLOWED: root switch and retained AppArmor file/mount probes'
else
  echo 'UNAVAILABLE: isolated AppArmor/mount probes did not all pass'
  failed=1
fi
[ "$failed" -eq 0 ]
