#!/usr/bin/env bash
# The fourteenth note's probe (architect, M5-mutdeep-f2, 2026-10-14): a handle that names a path without reading its bytes.
#   bash docs/notes/m5-mutdeep-f2-handles/probe.sh [plants|domain|calls|k0|all]   (about 40 s; prints to stdout)
# Reads only: the head's mutation/ sources (compiled into a private scratch beneath build/), the builder's retained K0 trace
# (docs/notes/m5-mutdeep-f2-domain-data/k0-integration/development/trace.tsv.xz, streamed, never written out), and what the
# plants name. Runs no achates command and no Gradle. Writes only beneath build/m5-f2-handles. The domain section denies the
# session store (as K (d) does) to list the grants it makes; it opens nothing beneath it.
# "decided" is the head's TraceKinds.java with the note's one rule (Phi1) inserted beside the directory rule; the builder's
# own commit is what counts, this copy only shows the rule's effect.
set -euo pipefail
section=${1:-all}
R=$(git rev-parse --show-toplevel); cd "$R"
D=docs/notes/m5-mutdeep-f2-handles
S=$R/build/m5-f2-handles
JAVA=/opt/java/openjdk/bin/java; JAVAC=/opt/java/openjdk/bin/javac
J=("$JAVA" --enable-preview --enable-native-access=ALL-UNNAMED -XX:-UsePerfData)
K0TABLE=own-code,directories,jdk,system,toolchain,copy-source-text,copy-scripts,copy-git,copy-other,store,scratch,class-files
CFTABLE=own-code,directories,jdk,system,B-jars
mask() { sed -e "s#${ELAN_HOME:-/nonexistent}#<toolchain-home>#g" -e "s#$S#<probe>#g" -e "s#$R#<checkout>#g" -e 's/\blake\b/<build-tool>/g'; }

python3 -c 'import shutil,sys; shutil.rmtree(sys.argv[1], ignore_errors=True)' "$S"
mkdir -p "$S"/head "$S"/decided-src "$S"/decided "$S"/own "$S"/traces "$S"/scratch/store/gate/ab "$S"/scratch/shared
cp mutation/{NativeDomain,NativeTrace,TraceRecord,TraceKinds}.java "$S/decided-src/"
python3 - "$S/decided-src/TraceKinds.java" <<'PY'
import sys
p = sys.argv[1]; s = open(p).read()
old = '        if (directory) return "directories";\n'
new = old + '        if (Set.of("open","openat").contains(row.call()) && (row.flags()&2097152)!=0) return "directories";\n'
assert s.count(old) == 1
open(p, "w").write(s.replace(old, new))
PY
"$JAVAC" --release 21 --enable-preview -Xlint:-preview -d "$S/head" mutation/{NativeDomain,NativeTrace,TraceRecord,TraceKinds}.java "$D/Rows.java" 2>&1 | grep -v '^Note:' || true
"$JAVAC" --release 21 --enable-preview -Xlint:-preview -d "$S/decided" "$S"/decided-src/*.java "$D/Rows.java" 2>&1 | grep -v '^Note:' || true
cp "$D/handles.py" "$S/own/"
printf 'x' > "$S/scratch/store/gate/ab/ab$(printf '0%.0s' $(seq 62))"; printf 'x' > "$S/scratch/shared/entry"; printf 'x' > "$S/traces/evidence"
echo "== head $(git rev-parse --short HEAD); decided = head + Phi1 (diff below)"
diff mutation/TraceKinds.java "$S/decided-src/TraceKinds.java" | mask || true

judge() { # judge <classes> <record> <table> <own> [extra TraceKinds options...]
  local classes=$1 record=$2 table=$3 own=$4; shift 4
  "${J[@]}" --class-path "$classes" TraceKinds --record "$record" --co "$R" --scratch "$S/scratch" --traces "$S/traces" \
    --shared "$S/scratch/shared" --jdk "$JAVA_HOME_REAL" --own "$own" --allowed "$table" --reader any "$@" 2>&1 \
    | grep -v '^WARNING' | sed -E 's/\t\[[^]]*\]$/\t<command>/' | mask || true
}
JAVA_HOME_REAL=$(dirname "$(dirname "$(readlink -f "$JAVA")")")

if [[ $section == plants || $section == all ]]; then
  echo "== plants: handles.py under NativeTrace"
  start=$(date +%s.%N)
  "${J[@]}" --class-path "$S/head" NativeTrace --record "$S/traces/plants.tsv" -- \
    /usr/bin/env -i PATH=/usr/bin:/bin /usr/bin/python3 -I -S "$S/own/handles.py" "$R" "$S/scratch" "$S/traces" < /dev/null 2>&1 | grep -v '^WARNING' | mask
  echo "   traced in $(python3 -c "import sys; print('%.2f s' % (float(sys.argv[2]) - float(sys.argv[1])))" "$start" "$(date +%s.%N)")"
  for c in head decided; do
    echo "-- $c: handle rows, and every row beneath the plants' prefixes (count, call, flags, result, real path, type, kind)"
    "${J[@]}" --class-path "$S/$c" Rows "$S/traces/plants.tsv" "$R" "$S/scratch" "$S/traces" "$S/scratch/shared" "$S/own" \
      "$R/docs/testing.md" "$R/mutation/" "$S/scratch/store/" "$S/scratch/shared/" "$S/traces/evidence" /usr/bin/true 2>&1 | grep -v '^WARNING' | mask
    echo "-- $c: TraceKinds, K0's table"; judge "$S/$c" "$S/traces/plants.tsv" "$K0TABLE" "$S/own"
    echo "-- $c: TraceKinds, ClassFiles' table"; judge "$S/$c" "$S/traces/plants.tsv" "$CFTABLE" "$S/own"
  done
fi

if [[ $section == domain || $section == all ]]; then
  for form in kd pass; do
    if [[ $form == kd ]]; then extra=(--deny-read /cache/achates); label="K (d)'s form: the session store denied"; else extra=(--tmp); label="the pass's form: nothing denied, /tmp granted"; fi
    mkdir -p "$S/scratch/d-$form"
    echo "== domain, $label; NativeDomain on /usr/bin/true under NativeTrace"
    "${J[@]}" --class-path "$S/head" NativeTrace --record "$S/traces/domain-$form.tsv" -- \
      "${J[@]}" --class-path "$S/head" NativeDomain --scratch "$S/scratch/d-$form" --store "$S/scratch/store" "${extra[@]}" -- /usr/bin/true \
      < /dev/null 2>&1 | grep -v '^WARNING' | cat | mask
    for c in head decided; do
      echo "-- $c: the grants' handle rows (count, call, flags, result, real path, type, kind)"
      "${J[@]}" --class-path "$S/$c" Rows "$S/traces/domain-$form.tsv" "$R" "$S/scratch" "$S/traces" /cache/achates "$S/head" 2>&1 | grep -v '^WARNING' | mask
      echo "-- $c: TraceKinds, K0's table"; judge "$S/$c" "$S/traces/domain-$form.tsv" "$K0TABLE" "$S/head"
    done
  done
fi

if [[ $section == calls || $section == all ]]; then
  echo "== calls outside the filter's six that would open a file or make a handle (python3, ctypes; nothing traced)"
  python3 -c '
import ctypes, os
libc = ctypes.CDLL(None, use_errno=True)
def show(name, r):
    print("%s: %s" % (name, "returned %d" % r if r >= 0 else os.strerror(ctypes.get_errno())))
    if r >= 0: os.close(r)
show("io_uring_setup (425), the ring that would carry IORING_OP_OPENAT", libc.syscall(425, 4, ctypes.create_string_buffer(120)))
show("open_tree (428) of /etc, no clone: an O_PATH descriptor", libc.syscall(428, -100, b"/etc", 0x80000))
show("open_by_handle_at (304)", libc.syscall(304, -100, None, 0))
fd = os.open("/etc/hostname", os.O_PATH)
print("an O_PATH descriptor: fdinfo %s; read: " % open("/proc/self/fdinfo/%d" % fd).read().splitlines()[1].replace("\t", " "), end="")
try: os.read(fd, 1); print("read a byte")
except OSError as e: print(os.strerror(e.errno))
os.close(fd)
'
fi

if [[ $section == k0 || $section == all ]]; then
  T=docs/notes/m5-mutdeep-f2-domain-data/k0-integration/development/trace.tsv.xz
  K=/var/tmp/m5-f2-k0-integration-20261014b; L=$K/A-t0-none-1700000000
  pin=$(cat lean/lean-toolchain); pin=${pin//\//--}; pin=${pin//:/---}
  TC=$(realpath -e "$ELAN_HOME/toolchains/$pin")
  echo "== k0: the builder's retained A/t0 trace, streamed (xz -dc), judged as K0.judgeTrace configures it"
  for c in head decided; do
    start=$(date +%s.%N)
    echo "-- $c"
    xz -dc "$T" | "${J[@]}" --class-path "$S/$c" TraceKinds --record /dev/stdin --co "$R" --scratch "$K" --traces "$K/traces" \
      --shared /cache/achates --jdk "$JAVA_HOME_REAL" --toolchain "$TC" --a "$K/installs/A" --b "$K/installs/B" --own "$K/classes" --own "$K/own" \
      --copy "$L/copy" --allowed "$K0TABLE" --reader absent 2>&1 | grep -v '^WARNING' | sed -E 's/\t\[[^]]*\]$/\t<command>/' | mask || true
    echo "   judged in $(python3 -c "import sys; print('%.2f s' % (float(sys.argv[2]) - float(sys.argv[1])))" "$start" "$(date +%s.%N)")"
  done
  echo "-- the record's volume (one streaming pass)"
  xz -dc "$T" | python3 -c '
import sys, base64, collections
rows = total = argv = longest = openat2 = 0; handles = collections.Counter(); procs = set()
for line in sys.stdin.buffer:
    total += len(line)
    f = line.rstrip(b"\n").split(b"\t")
    if len(f) != 10 or f[0].startswith(b"trace/"):
        continue
    rows += 1; argv += len(f[7]) + len(f[8]); longest = max(longest, len(line)); procs.add(f[0])
    if f[2] == b"openat2": openat2 += 1
    fl = int(f[3])
    if fl >= 0 and not f[2].startswith(b"getdents") and fl & 0x200000:
        first = base64.b64decode(f[7][:400]).split(b"\0")
        handles[(first[min(6, len(first) - 1)].decode(), f[9].decode())] += 1
print("bytes %d, rows %d, processes %d, mean row %d, longest row %d, the two argv columns %.4f of all bytes" % (total, rows, len(procs), total // rows, longest, argv / total))
print("openat2 rows %d" % openat2)
for (who, typ), n in sorted(handles.items()): print("O_PATH rows: %d, type %s, process word 7: %s" % (n, typ, who))
' | mask
fi
