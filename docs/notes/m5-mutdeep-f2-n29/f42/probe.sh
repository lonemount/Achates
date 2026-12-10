#!/usr/bin/env bash
# The twenty-ninth note's F42 sweep probe (architect, 2026-10-16): the built tracer (mutation/NativeTrace.java with NativeDomain and
# TraceRecord, compiled as step2.sh's literal section compiles them) on stand.py, one refused open beneath the tracee's own literal per way;
# the last two modes keep X3: a stand-in that is not dumpable, which must stop the trace. Prints the tracer's exit, the refused open's row (call, result, type) and, on a stop, the stop's line with pids masked.
#   bash docs/notes/m5-mutdeep-f2-n29/f42/probe.sh > docs/notes/m5-mutdeep-f2-n29/f42/probe.out     (from the checkout; seconds)
#   SRC=<dir> bash ...: the three classes from <dir> instead of the checkout's mutation/ (proto.sh's prototype)
set -u
co=$PWD; here=$co/docs/notes/m5-mutdeep-f2-n29/f42; JDK=/opt/java/openjdk; src=${SRC:-$co/mutation}
W=$(mktemp -d /var/tmp/n29-f42.XXXXXXXX); mkdir -p "$W/cls" "$W/empty"
"$JDK/bin/javac" --release 21 --enable-preview --class-path "$W/empty" --source-path "$W/empty" -d "$W/cls" "$src"/{NativeDomain,NativeTrace,TraceRecord}.java 2> "$W/javac.err" || { cat "$W/javac.err"; exit 2; }
echo "head $(git rev-parse --short HEAD); NativeTrace.java sha256 $(sha256sum "$src/NativeTrace.java" | cut -c1-16)"
for mode in self-cwd self-fd pid-cwd relative dirfd thread-self-cwd thread-self-fd task-cwd task-fd tid-task-cwd exe-beneath \
            T-self-cwd T-tid-cwd T-relative T-dirfd T-thread-self-cwd T-thread-self-fd T-task-cwd T-task-fd T-leader-task-cwd T-tid-task-cwd \
            nodump-relative nodump-thread-self-cwd; do
  s=$(mktemp -d "$W/$mode.XXXXXXXX")
  "$JDK/bin/java" --enable-preview --enable-native-access=ALL-UNNAMED -XX:-UsePerfData --class-path "$W/cls" NativeTrace --record "$s/r.trace" -- \
    /usr/bin/python3 -B "$here/stand.py" "$s" "$mode" > "$s/out" 2>&1; x=$?
  said=$(grep -m1 -E '^(refused|opened) ' "$s/out")
  row=$(grep -a -E 'denied/x|exe/x' "$s/r.trace" 2>/dev/null | awk -F'\t' '$5 < 0 { print $3, $5, $NF }' | head -n 1)
  printf '%-20s exit %s  stand-in: %-34s row: %s\n' "$mode" "$x" "$said" "${row:-none}"
  [ "$x" = 0 ] || grep -m1 STOP "$s/out" | sed -E 's/.*(read=)/      STOP: native trace: ... \1/; s|/proc/[0-9]+/task/[0-9]+|/proc/<pid>/task/<tid>|g; s|/proc/[0-9]+/|/proc/<pid>/|g; s|/denied/x.*errno|/denied/x errno|'
done
# A stopped trace leaves the stand-in's tree, deeper than PATH_MAX and with a mode-000 directory: remove it by descriptor-relative names.
python3 - "$W" <<'PY'
import os, stat, sys
def rm_at(dfd, name):
    if stat.S_ISDIR(os.stat(name, dir_fd=dfd, follow_symlinks=False).st_mode):
        os.chmod(name, 0o700, dir_fd=dfd)
        fd = os.open(name, os.O_RDONLY | os.O_DIRECTORY | os.O_NOFOLLOW, dir_fd=dfd)
        try:
            for entry in os.listdir(fd): rm_at(fd, entry)
        finally: os.close(fd)
        os.rmdir(name, dir_fd=dfd)
    else: os.unlink(name, dir_fd=dfd)
parent = os.open(os.path.dirname(sys.argv[1]), os.O_RDONLY | os.O_DIRECTORY)
rm_at(parent, os.path.basename(sys.argv[1]))
PY
