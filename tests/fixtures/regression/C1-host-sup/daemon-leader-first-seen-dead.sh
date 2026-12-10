#!/usr/bin/bash
# source: promoted:C1-host-sup (triage, 2026-10-13; shrunk from tests/fixtures/review/M5-cpubudget/tools/reap.sh check 12)
# class: harness fault of scripts/GateSupervisor.java (untrusted) -> a builder's fix; display-only (the daemon row), no judged CPU.
# Shows: a Gradle-daemon-like orphan (cmdline names the class) whose main thread has already left when the supervisor first
# samples it is a zombie leader with an EMPTY /proc/<pid>/cmdline, so daemonReading never identifies it and its CPU is not in
# the daemon row. In the full check 12 the supervisor's samples stall ~1 s while 1,500 orphans are adopted, so the 0.6 s window
# in which the leader is still readable passes unsampled (fast cores more often than slow).
#   bash daemon-leader-first-seen-dead.sh <repo root> <classes of the supervisor under test>
# Prints `immediate: row-us R own-ticks T` and `delayed: ...`. Exit 0 when both rows hold >= T ticks; 1 when the immediate leader
# is missed (the defect, today); 2 when even the guard (delayed: main thread kept 1 s, sampled alive) is missed.
set -u
root="$1"; classes="$2"
tmp="$(mktemp -d)"; trap 'rm -rf "$tmp"' EXIT
hz="$(/usr/bin/getconf CLK_TCK)"
cat > "$tmp/d.py" <<'P'
import ctypes, os, sys, threading, time
mode, out = sys.argv[1], sys.argv[2]
def burn():
    t = time.thread_time()
    while time.thread_time() - t < 0.3: pass
    with open("/proc/self/stat", "rb") as f: s = f.read()
    x = s[s.rindex(b")") + 2:].split()
    with open(out + ".tmp", "w") as f: f.write("%d\n" % (int(x[11]) + int(x[12])))
    os.rename(out + ".tmp", out)
if os.fork() == 0:
    if os.fork() == 0:
        threading.Thread(target=burn).start()
        time.sleep(0 if mode == "immediate" else 1.0)
        ctypes.CDLL(None).pthread_exit(None)
    os._exit(0)
os.wait()
P
cat > "$tmp/tier.sh" <<'T'
#!/usr/bin/bash
set -u
control="$2"
. "$M5CB_ROOT/scripts/gate-budget.sh"
CONTROL="$control"
/usr/bin/python3 -I -S "$M5CB_DIR/d.py" "$M5CB_MODE" "$M5CB_DIR/own" org.gradle.launcher.daemon.bootstrap.GradleDaemon
until [[ -s "$M5CB_DIR/own" ]]; do /usr/bin/sleep 0.02; done
/usr/bin/sleep 0.6
processes_end
read -r row < "$control/daemon-cpu-us"; read -r own < "$M5CB_DIR/own"
printf '%s %s\n' "$row" "$own" > "$M5CB_DIR/result"
printf 'ok\n' > "$control/verdict"
T
miss=0
for mode in immediate delayed; do
  d="$tmp/$mode"; c="$d/control"; mkdir -p "$c"; rm -f "$d/own"
  printf 'export M5CB_ROOT=%q M5CB_DIR=%q M5CB_MODE=%q\n' "$root" "$d" "$mode" > "$c/environment"
  cp "$tmp/d.py" "$d/"
  /usr/bin/timeout -s KILL 60 /usr/bin/env -i PATH=/usr/bin:/bin LC_ALL=C /opt/java/openjdk/bin/java --enable-preview \
    --enable-native-access=ALL-UNNAMED -XX:ActiveProcessorCount=1 -XX:MaxRAM=2g -XX:+UseSerialGC -cp "$classes" GateSupervisor \
    "$c" "$tmp/tier.sh" --supervisor-test > /dev/null 2>&1
  read -r row own < "$d/result" 2> /dev/null || { row=-; own=-; }
  echo "$mode: row-us $row own-ticks $own"
  if ! [[ "$row" =~ ^[0-9]+$ && "$own" =~ ^[0-9]+$ ]]; then miss=3
  elif (( row * hz < own * 1000000 )); then [ "$mode" = immediate ] && { (( miss )) || miss=1; } || miss=2; fi
done
exit "$miss"
