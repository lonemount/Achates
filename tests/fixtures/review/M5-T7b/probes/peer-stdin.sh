#!/usr/bin/env bash
# Why the trial's cross-profile probe threw NoSuchFileException on /proc/<peer>/attr/current (not run by the gate; output in
# expected/peer-stdin.txt). The volunteer (`check.sh --peer`) prints POLICY_PEER and then waits in System.in.read(). The trial
# script started it with `docker run -d` and no `-i`, so its stdin was /dev/null: the read returns at once and the volunteer ends.
#   (a) stdin /dev/null, as `docker run -d` without -i gives it: the volunteer ends right after POLICY_PEER;
#   (b) stdin an open pipe, as `docker run -i` (or the README's terminal) gives it: the volunteer is still there;
#   (c) the check's --run with (a)'s address: the same exception, at the same line, as the trial's output.
# Usage: probes/peer-stdin.sh [<repo root>]   (needs java/javac 21 and Jackson jars: the CLI install, or JACKSON_CP)
set -u
root="$(cd "${1:-.}" && pwd)"
lib="$root/frontend/cli/build/install/achates/lib/*"
cp="${JACKSON_CP:-$lib}"
out="$(mktemp -d "$root/build/peer-stdin.XXXXXX")"
javac --enable-preview --release 21 -cp "$cp" -d "$out" "$root/containers/PolicyProbe.java" 2> /dev/null || { echo "javac failed"; exit 1; }
probe=(java --enable-preview --enable-native-access=ALL-UNNAMED -cp "$out:$cp" PolicyProbe "$root/containers")

echo "(a) stdin /dev/null"
start=$(date +%s%N)
"${probe[@]}" --peer < /dev/null > "$out/a.txt" 2>&1
rc=$?
peer=$(sed -n 's/^POLICY_PEER=//p' "$out/a.txt")
echo "    printed POLICY_PEER: $([ -n "$peer" ] && echo yes || echo no); ended by itself, exit $rc, after $(( ($(date +%s%N) - start) / 1000000 )) ms"
pid=${peer%%:*}
echo "    /proc/$pid exists afterwards: $([ -d "/proc/$pid" ] && echo yes || echo no)"

echo "(b) stdin an open pipe"
mkfifo "$out/in"
"${probe[@]}" --peer < "$out/in" > "$out/b.txt" 2>&1 &
jpid=$!
exec 3> "$out/in"
for _ in $(seq 100); do grep -q '^POLICY_PEER=' "$out/b.txt" 2> /dev/null && break; sleep 0.1; done
sleep 2
bpid=$(sed -n 's/^POLICY_PEER=\([0-9]*\):.*/\1/p' "$out/b.txt")
echo "    printed POLICY_PEER: $([ -n "$bpid" ] && echo yes || echo no); alive 2 s later: $([ -d "/proc/$bpid" ] && echo yes || echo no)"
exec 3>&-
wait "$jpid"; echo "    ended after its stdin closed, exit $?"

echo "(c) the check's --run against (a)'s address"
ACHATES_POLICY_PEER="$peer" "${probe[@]}" --run > "$out/c.txt" 2>&1
echo "    exit $?"
grep -E '^Exception|PolicyProbe\.(peers|main)' "$out/c.txt" | sed -e "s|/proc/$pid/|/proc/<peer>/|" -e 's/^\t/  /' -e 's/^/    /'
