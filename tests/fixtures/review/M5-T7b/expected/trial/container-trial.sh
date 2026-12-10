#!/usr/bin/env bash
# container-trial.sh: the person's trial of M5-T7a's container profiles (containers/README.md, "Check and its limits").
#   1. loads the perimeter AppArmor profile (asks for sudo);
#   2. starts a trial container under achates-perimeter + the perimeter seccomp profile;
#   3. starts the volunteer peer under the existing docker-default profile, in the trial's PID namespace;
#   4. runs containers/check.sh in the trial with the peer's address, saving the output;
#   5. stops both containers and unloads the profile again (pass --keep-profile to leave it loaded).
# The repository is mounted read-only in both containers; the check writes only to /tmp inside them.
set -uo pipefail
repo=/home/wenye/projects/codetrans/achates
image=achates-agent
out=/tmp/achates-trial.txt
keep=0; [ "${1:-}" = --keep-profile ] && keep=1

cleanup() {
  docker rm -f achates-trial-peer achates-trial >/dev/null 2>&1
  if [ "$keep" = 0 ]; then sudo apparmor_parser -R "$repo/containers/apparmor-perimeter" 2>/dev/null && echo "profile unloaded"; fi
}
trap cleanup EXIT

echo "== 1. load the perimeter AppArmor profile (sudo)"
sudo apparmor_parser -r -W "$repo/containers/apparmor-perimeter" || { echo "could not load the profile"; exit 1; }
sudo grep -q '^achates-perimeter ' /sys/kernel/security/apparmor/profiles && echo "achates-perimeter loaded"

echo "== 2. start the trial container"
docker rm -f achates-trial-peer achates-trial >/dev/null 2>&1
docker run -d --name achates-trial --hostname achates-trial \
  -v "$repo:$repo:ro" -w "$repo" \
  --security-opt apparmor=achates-perimeter \
  --security-opt seccomp="$repo/containers/seccomp-perimeter.json" \
  "$image" sleep infinity >/dev/null || { echo "trial container did not start"; exit 1; }
echo "trial label: $(docker exec achates-trial cat /proc/self/attr/current)"

echo "== 3. start the volunteer peer (docker-default, same UID, trial's PID namespace)"
docker run -d --name achates-trial-peer --network none --pid=container:achates-trial \
  --cap-drop=ALL --security-opt=no-new-privileges --user 1000:1000 \
  --mount type=bind,src="$repo",dst=/work,readonly --workdir /work \
  "$image" bash containers/check.sh --peer >/dev/null || { echo "peer did not start"; exit 1; }
peer=""
for _ in $(seq 120); do
  peer=$(docker logs achates-trial-peer 2>&1 | sed -n 's/.*POLICY_PEER=\([^[:space:]]*\).*/\1/p' | tail -1)
  [ -n "$peer" ] && break
  docker ps -q -f name=achates-trial-peer | grep -q . || break
  sleep 1
done
if [ -z "$peer" ]; then echo "the peer did not publish POLICY_PEER; its log:"; docker logs achates-trial-peer 2>&1 | tail -20; exit 1; fi
echo "peer: $peer"

echo "== 4. run the check in the trial container (output: $out)"
docker exec -e ACHATES_POLICY_PEER="$peer" achates-trial bash containers/check.sh 2>&1 | tee "$out"
rc=${PIPESTATUS[0]}
echo "== check exit code: $rc (0 = every probe passed); output saved to $out"
exit "$rc"
