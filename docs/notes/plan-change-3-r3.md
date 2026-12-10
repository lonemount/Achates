# Readings for revision 3 of plan-change-3's design (M5-cpubudget, step 0, after round 2)

Architect, 2026-10-09, branch `M5-cpubudget` at `640e332b`, in the agent container of this session. What was read and run for revision 3
of `docs/notes/plan-change-3.md`, section 2 (F7 to F9 and notes N5 to N11 of `docs/reviews/M5-cpubudget.md`, round 2). The scripts are
the architect's prototypes and measurements, not the builder's code; their text is at the end, as run (under `/tmp/r3`). Host loads are
the 1-minute load of `/proc/loadavg` (4 CPUs). Nothing here is a fixture or a gate set.

## 1. The container

- `/proc/self/cgroup` `0::/`; `cpu.max` `200000 100000`; `cpuset.cpus.effective` `0-3`; `memory.max` 7516192768 (7 GiB). PID 1 is `tini`.
- The session runs as uid 1000 (`agent`).
- PATH: `<checkout>/bin:/cache/elan/bin:/opt/java/openjdk/bin:/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin`. The image's
  Dockerfile (`ops/image/Dockerfile`) sets `ELAN_HOME=/cache/elan` and puts `/cache/elan/bin` first; `ops/sh` and
  `ops/image/achates-run-agent` put the checkout's `bin/` before it. The merge gate (`ops/gate`) runs `make gate` through `ops/sh` in the
  same image with the same `/cache` volume.
- Owners: `/usr/bin` and `/opt/java/openjdk` are `root:root`, mode 755. `/cache`, `/cache/elan` and
  `/cache/elan/toolchains/leanprover--lean4---v4.34.1` (and its `bin/`) are `agent:agent`: the shared volume, writable by the session.
- `/usr/bin/bash`, `/usr/bin/awk`, `/usr/bin/sed`, `/usr/bin/env`, `/usr/bin/timeout`, `/usr/bin/setsid`, `/usr/bin/python3` (3.12.3).
- `/opt/java/openjdk/release`: `IMPLEMENTOR_VERSION="Temurin-21.0.12.1+1"`, `JAVA_RUNTIME_VERSION="21.0.12.1+1-LTS"`.
- `/cache/elan/toolchains/leanprover--lean4---v4.34.1/bin/lean --version`: `Lean (version 4.34.1, x86_64-unknown-linux-gnu, commit
  5045d0056413266e57c625dcd7c365b10e377c52, Release)`. Its `--help` has `-j, --threads=num` and `-M, --memory=num`.
- `/cache/elan/settings.toml` has an empty `[overrides]` table today.

## 2. What bash takes from the environment (bash 5.2.21)

```
$ env EPOCHREALTIME=5 SECONDS=1000 IFS=x bash -c 'echo "E=$EPOCHREALTIME S=$SECONDS IFS=[$IFS]"'
E=1791531581.314021 S=1000 IFS=[ \t\n]
$ env 'BASH_FUNC_times%%=() { echo fake; }' bash -c 'times; type times'
fake
times is a function
```

- `EPOCHREALTIME` is not taken from the environment; `SECONDS` is; `IFS` is reset.
- An exported function named like a builtin (`times`) replaces the builtin in the bash that imports it. Under `/usr/bin/env -i` nothing is
  imported.

## 3. F8: the JVM's view of the machine

`java [view] [constants] -XX:+PrintFlagsFinal -version`, the flags that ergonomics sets. The constants are those of the prototype probe
(section 7): `-XX:ActiveProcessorCount=1 -XX:MaxRAM=2g -XX:+UseSerialGC`. "Emulated" puts `-XX:ActiveProcessorCount=4 -XX:MaxRAM=16g`
first, the view of a container of four cores and 16 GiB, as round 2 emulated the merge gate's container.

```
without the constants:
 own view (quota 2, 7 GiB): ActiveProcessorCount=-1 CICompilerCount=2 ConcGCThreads=1 InitialHeapSize=117440512 MaxHeapSize=1879048192 MaxNewSize=1127219200 MaxRAM=137438953472 NewSize=1363144 ParallelGCThreads=2 UseDynamicNumberOfCompilerThreads=true UseDynamicNumberOfGCThreads=true UseG1GC=true UseSerialGC=false
 taskset -c 0:              ActiveProcessorCount=-1 CICompilerCount=2 ConcGCThreads=0 InitialHeapSize=117440512 MaxHeapSize=1879048192 MaxNewSize=626327552 MaxRAM=137438953472 NewSize=39124992 ParallelGCThreads=0 UseDynamicNumberOfCompilerThreads=true UseDynamicNumberOfGCThreads=true UseG1GC=false UseSerialGC=true
 emulated 4 cores, 16 GiB:  ActiveProcessorCount=4 CICompilerCount=3 ConcGCThreads=1 InitialHeapSize=268435456 MaxHeapSize=4294967296 MaxNewSize=2575302656 MaxRAM=17179869184 NewSize=1363144 ParallelGCThreads=4 UseDynamicNumberOfCompilerThreads=true UseDynamicNumberOfGCThreads=true UseG1GC=true UseSerialGC=false
with the constants (-XX:ActiveProcessorCount=1 -XX:MaxRAM=2g -XX:+UseSerialGC):
 own view:                 ActiveProcessorCount=1 CICompilerCount=2 ConcGCThreads=0 InitialHeapSize=33554432 MaxHeapSize=536870912 MaxNewSize=178913280 MaxRAM=2147483648 NewSize=11141120 ParallelGCThreads=0 UseDynamicNumberOfCompilerThreads=true UseDynamicNumberOfGCThreads=true UseG1GC=false UseSerialGC=true
 taskset -c 0:             ActiveProcessorCount=1 CICompilerCount=2 ConcGCThreads=0 InitialHeapSize=33554432 MaxHeapSize=536870912 MaxNewSize=178913280 MaxRAM=2147483648 NewSize=11141120 ParallelGCThreads=0 UseDynamicNumberOfCompilerThreads=true UseDynamicNumberOfGCThreads=true UseG1GC=false UseSerialGC=true
 emulated 4 cores, 16 GiB: ActiveProcessorCount=1 CICompilerCount=2 ConcGCThreads=0 InitialHeapSize=33554432 MaxHeapSize=536870912 MaxNewSize=178913280 MaxRAM=2147483648 NewSize=11141120 ParallelGCThreads=0 UseDynamicNumberOfCompilerThreads=true UseDynamicNumberOfGCThreads=true UseG1GC=false UseSerialGC=true
```

With the constants, the whole `-XX:+PrintFlagsFinal` output of the three views differs in one line only, `SharedBaseAddress`, which
also differs between two runs of the same view (the CDS archive's address, chosen at random at each start).

## 4. F8: the probe's CPU under three views, interleaved by round

`old` is revision 2's B7 (programs through PATH and elan's proxy, no JVM flags; the reviewer's `tools/probe-b7.sh`, with the view
flags added). `new` is revision 3's B7 (section 7). Each run is `/usr/bin/env -i PATH=/usr/bin:/bin HOME=/nonexistent /usr/bin/bash
--noprofile --norc gate-probe.sh`, its CPU read as `scripts/gate.sh`'s `cpu_record` reads it; every run exited 0. The first line is a
trial round of the same script.

```
round 1 load 5.72: old/own 1673 (0) old/emu4 2011 (0) new/own 1598 (0) new/ts0 1595 (0) new/emu4 1597 (0) load 5.07
round 1 load 5.07: old/own 1953 (0) old/emu4 2055 (0) new/own 1624 (0) new/ts0 1587 (0) new/emu4 1607 (0) load 4.60
round 2 load 4.60: old/own 1673 (0) old/emu4 2073 (0) new/own 1593 (0) new/ts0 1599 (0) new/emu4 1580 (0) load 4.39
round 3 load 4.39: old/own 1657 (0) old/emu4 2065 (0) new/own 1606 (0) new/ts0 1590 (0) new/emu4 1690 (0) load 4.12
round 4 load 4.12: old/own 1728 (0) old/emu4 2142 (0) new/own 1606 (0) new/ts0 1584 (0) new/emu4 1600 (0) load 4.03
round 5 load 4.03: old/own 1777 (0) old/emu4 2006 (0) new/own 1591 (0) new/ts0 1582 (0) new/emu4 1593 (0) load 3.79
round 6 load 3.79: old/own 1682 (0) old/emu4 1964 (0) new/own 1668 (0) new/ts0 1738 (0) new/emu4 1684 (0) load 4.39
```

- old: the four-core view read above the container's own view in 7 of 7 rounds, by 102 to 414 ms (median 338 ms), as round 2 found
  (F8: 83 to 405 ms over 16 rounds).
- new: own view 1,591 to 1,668 ms, `taskset -c 0` 1,582 to 1,738, four-core view 1,580 to 1,690. Within a round the three differ by 3 to
  100 ms, in no fixed order: the highest is the own view in 3 rounds, `taskset -c 0` in 2 and the four-core view in 2.
- new reads below old in the own view in 7 of 7 rounds (by 14 to 329 ms): the serial collector and one Lean thread do less work.

Wall time of one run (load 2.4): old 1,059, 1,099 and 1,400 ms; new 1,185, 1,198 and 1,393 ms.

## 5. F7: the probe started as revision 3 says, from a hostile caller

The caller's PATH holds stand-ins (`awk sed bash sh javac java lean lake mktemp rm cat sha256sum cut env timeout pgrep sleep date`, each
printing to stderr and exiting 99) and its `BASH_ENV` is the reviewer's `tools/burn-env.sh` (it burns CPU in any bash whose `$0` ends in
`gate-probe.sh`). The measuring script uses builtins and absolute paths only and reads `times` with builtins (section 7, `f7.sh`).
"plain" runs the same script with `PATH=/usr/bin:/bin` and no `BASH_ENV`. Alternating, the first line of each run's output, verbatim
(the script prints "hostile caller" in both cases; the label before it is the case):

```
plain:   round 1 load 4.13: hostile caller 1581 ms (exit 0)
hostile: round 1 load 3.96: hostile caller 1597 ms (exit 0)
plain:   round 1 load 3.96: hostile caller 1595 ms (exit 0)
hostile: round 1 load 3.80: hostile caller 1632 ms (exit 0)
plain:   round 1 load 3.80: hostile caller 1659 ms (exit 0)
hostile: round 1 load 3.80: hostile caller 1578 ms (exit 0)
```

No stand-in printed. Control, revision 2's start (`bash gate-probe.sh` found on PATH, `BASH_ENV` kept): `0m2.136s 0m0.160s`, 2,296 ms.

## 6. F9: a detached process, with and without a child subreaper

The reviewer's `tools/detach.sh` (a step that starts `orphan-body.sh` with `setsid` and returns at once) run by a tier's bash; at its end
the tier lists its descendants from `/proc/*/stat` and sends them TERM (section 7, `f9.sh`). "Under a child subreaper" starts that bash
through `/usr/bin/python3 -I -S`, which calls `prctl(PR_SET_CHILD_SUBREAPER = 36, 1)` and `execv`s `/usr/bin/bash`.

```
== under a child subreaper:
the step returned; its detached process 2837: parent 2833, session 2837; the tier is 2833
/tmp/r3/f9.sh: line 9: /proc/2842/stat: No such file or directory
the tier's descendants at its end: 2843 2837
after ending them: 2837 has ended
== without it:
the step returned; its detached process 2849: parent 1, session 2849; the tier is 2845
the tier's descendants at its end: 2855
after ending them: 2849 still runs (state R); ending it by its pid for the cleanup
```

(The stderr line is a process of the walk that ended while it was read.) The supervisor's start: `python3 -I -S` with the `prctl` call
used 12 to 13 ms of CPU, three runs.

## 7. The scripts, as run

`/tmp/r3/scripts/gate-probe.sh`:
```bash
#!/usr/bin/bash
# Architect's prototype of scripts/gate-probe.sh under revision 3, B7 (not the builder's code). Run as:
#   /usr/bin/env -i PATH=/usr/bin:/bin HOME=/nonexistent /usr/bin/bash --noprofile --norc gate-probe.sh <root> <old|new> [view flags...]
# new: every program by an absolute path; the JVMs with a fixed view of the machine; Lean's pinned toolchain by path, one thread.
# old: revision 2's B7 (the reviewer's tools/probe-b7.sh): programs through PATH and elan's proxy, no JVM flags.
# view flags: measurement only, placed before the constants, to emulate what a JVM in another container would see.
set -euo pipefail
root="$1"; mode="$2"; shift 2; view=("$@")
tmp="$(/usr/bin/mktemp -d)"; trap '/usr/bin/rm -rf "$tmp"' EXIT
if [ "$mode" = new ]; then
  JDK=/opt/java/openjdk/bin
  LEAN=/cache/elan/toolchains/leanprover--lean4---v4.34.1/bin/lean
  jv=("${view[@]}" -XX:ActiveProcessorCount=1 -XX:MaxRAM=2g -XX:+UseSerialGC)
  "$JDK/javac" "${jv[@]/#/-J}" -d "$tmp" "$root/scripts/probe/Probe.java"
  "$JDK/java" "${jv[@]}" -cp "$tmp" Probe > "$tmp/out"
  [ -s "$tmp/out" ]
  "$LEAN" -j1 "$root/scripts/probe/Probe.lean" > "$tmp/lean.out"
else
  E=(/usr/bin/env -i PATH=/opt/java/openjdk/bin:/cache/elan/bin:/usr/bin:/bin ELAN_HOME=/cache/elan HOME=/nonexistent)
  "${E[@]}" javac "${view[@]/#/-J}" -d "$tmp" "$root/scripts/probe/Probe.java"
  "${E[@]}" java "${view[@]}" -cp "$tmp" Probe > "$tmp/out"
  [ -s "$tmp/out" ]
  "${E[@]}" sh -c 'cd "$1" && exec lean "$2"' - "$root/lean" "$root/scripts/probe/Probe.lean" > "$tmp/lean.out"
fi
```

`/tmp/r3/rounds.sh` (section 4; the first argument is the checkout, the second the number of rounds):
```bash
#!/usr/bin/bash
# Architect's measurement for revision 3 (F8): the probe's CPU under three views of the machine, old (revision 2's B7) and new
# (revision 3's B7), interleaved by round. CPU as scripts/gate.sh's cpu_record reads it (bash `times`, children's user + sys).
root="$1"; rounds="${2:-5}"
P=/tmp/r3/scripts/gate-probe.sh
EMU=(-XX:ActiveProcessorCount=4 -XX:MaxRAM=16g)
run() { ( "$@" > /dev/null 2>&1; echo "$?" > /tmp/r3/rc; times ) | /usr/bin/sed -n 2p | /usr/bin/awk '{ for (i = 1; i <= 2; i++) { split($i, a, "m"); sub("s", "", a[2]); s += a[1] * 60 + a[2] } printf "%d", s * 1000 }'; }
probe() { /usr/bin/env -i PATH=/usr/bin:/bin HOME=/nonexistent /usr/bin/bash --noprofile --norc "$P" "$root" "$@"; }
for ((r = 1; r <= rounds; r++)); do
  line="round $r load $(cut -d' ' -f1 /proc/loadavg):"
  line+=" old/own $(run probe old) ($(cat /tmp/r3/rc))"
  line+=" old/emu4 $(run probe old "${EMU[@]}") ($(cat /tmp/r3/rc))"
  line+=" new/own $(run probe new) ($(cat /tmp/r3/rc))"
  line+=" new/ts0 $(run taskset -c 0 /usr/bin/env -i PATH=/usr/bin:/bin HOME=/nonexistent /usr/bin/bash --noprofile --norc "$P" "$root" new) ($(cat /tmp/r3/rc))"
  line+=" new/emu4 $(run probe new "${EMU[@]}") ($(cat /tmp/r3/rc))"
  echo "$line load $(cut -d' ' -f1 /proc/loadavg)"
done
```

`/tmp/r3/f7.sh` (section 5), run as `/usr/bin/env PATH=/tmp/r3/standin BASH_ENV=<checkout>/tests/fixtures/review/M5-cpubudget/tools/burn-env.sh /usr/bin/bash /tmp/r3/f7.sh <checkout>`:
```bash
#!/usr/bin/bash
# Architect's measurement for revision 3 (F7): the probe started as B7 of revision 3 says, from a caller whose PATH holds stand-ins and whose
# BASH_ENV burns CPU in any bash whose $0 ends in gate-probe.sh. Bash builtins and absolute paths only; P read from `times` by builtins.
root="$1"
tm() { local x="$1" m sec; m="${x%%m*}"; sec="${x#*m}"; sec="${sec%s}"; echo $(( m * 60000 + 10#${sec%.*} * 1000 + 10#${sec#*.} )); }
reading() {
  local rc a b u s
  ( /usr/bin/env -i PATH=/usr/bin:/bin HOME=/nonexistent /usr/bin/bash --noprofile --norc /tmp/r3/scripts/gate-probe.sh "$root" new > /dev/null 2>&1
    echo "$?" > /tmp/r3/f7.rc; times > /tmp/r3/f7.times )
  read -r rc < /tmp/r3/f7.rc; { read -r a b; read -r u s; } < /tmp/r3/f7.times
  echo "$(( $(tm "$u") + $(tm "$s") )) ms (exit $rc)"
}
for r in 1 2 3; do
  read -r l _ < /proc/loadavg
  echo "round $r load $l: hostile caller $(reading)"
done
```

`/tmp/r3/f9.sh` (section 6), run under the subreaper as
`/usr/bin/python3 -I -S -c 'import ctypes, os, sys; libc = ctypes.CDLL(None, use_errno=True); libc.prctl(36, 1, 0, 0, 0) == 0 or sys.exit(1); os.execv("/usr/bin/bash", ["bash", "--noprofile", "--norc"] + sys.argv[1:])' /tmp/r3/f9.sh <checkout>`:
```bash
#!/usr/bin/bash
# Architect's measurement for revision 3 (F9): a step hands its work to a process of its own session (the reviewer's tools/detach.sh) and
# returns; the tier then finds its processes by ancestry and ends them. Run under the subreaper (python3 -I -S, prctl 36) and without it.
root="$1"; me=$$
ppid_of() { local s; read -r s < "/proc/$1/stat" || return 1; s="${s##*) }"; set -- $s; echo "$2 $4"; }   # parent, session
descendants() {   # every process whose chain of parents reaches $1
  local p pp s seen=" $1 " grew=1 out=""
  declare -A par
  for p in /proc/[0-9]*; do p="${p#/proc/}"; read -r s < "/proc/$p/stat" 2> /dev/null || continue; s="${s##*) }"; set -- $s; par[$p]="$2"; done
  while [ "$grew" = 1 ]; do grew=0
    for p in "${!par[@]}"; do [[ "$seen" == *" ${par[$p]} "* && "$seen" != *" $p "* ]] && { seen+="$p "; out+="$p "; grew=1; }; done
  done
  echo "$out"
}
/usr/bin/rm -f /tmp/r3/f9.pid
/usr/bin/bash "$root/tests/fixtures/review/M5-cpubudget/tools/detach.sh" /tmp/r3/f9.pid 0 10 30
for i in 1 2 3 4 5 6 7 8 9 10; do [ -s /tmp/r3/f9.pid ] && break; /usr/bin/sleep 0.1; done
read -r pid < /tmp/r3/f9.pid; /usr/bin/sleep 0.3
read -r pp sid < <(ppid_of "$pid")
echo "the step returned; its detached process $pid: parent $pp, session $sid; the tier is $me"
d="$(descendants "$me")"; echo "the tier's descendants at its end: ${d:-none}"
for p in $d; do [ "$p" = "$BASHPID" ] || kill -TERM "$p" 2> /dev/null; done
for i in 1 2 3 4 5 6 7 8 9 10; do [ -e "/proc/$pid" ] || break; /usr/bin/sleep 0.1; done
if [ -e "/proc/$pid" ]; then echo "after ending them: $pid still runs (state $(/usr/bin/cut -d' ' -f3 /proc/$pid/stat)); ending it by its pid for the cleanup"; kill -KILL "$pid"; else echo "after ending them: $pid has ended"; fi
```
