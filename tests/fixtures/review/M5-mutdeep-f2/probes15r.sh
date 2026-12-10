#!/usr/bin/env bash
# Reviewer's probes of M5-mutdeep-f2, step 0, round 15 (decision "M5-mutdeep-f2, round 15's form"). Not a fixture and not a gate check.
#   r15       the architect's probes15.sh, sections refs, tmp, rows, costs and before (and deep and gate with R15_LONG=1), each run alone in
#             the foreground and compared with its record (probes15.out) line for line but loads, durations and the closing lines; with
#             R15_OUTS=<dir> set, a section whose output is already there (<dir>/<section>.out, one section per file) is compared, not run
#   brackets  F34: refs15.py's identity of a bracketing method (--bracketing C.m) is the class's simple name and the method's name: a class
#             of that simple name in another package, and an overload of that name, each invoking a target with no bracket, planted in a
#             CLI jar: both allowed; a nest member of that name: refused
#   scan      F35: what scan15.py's "new" (path, device, inode, since the start listing) misses: (a) a store's entry beneath a new directory
#             the scan cannot list (mode 000; mode 311): exit 0, the directory "unlisted (not judged)"; made readable: exit 2; (b) on this
#             container's /tmp (overlayfs) an entry removed and made again at its path gets its inode back: by unlink and create, and by
#             ExtractionMemo's way (the entry deleted, then MemoCache.put's temporary file linked into place): exit 0; replaced while the
#             old one exists (P41's way, write beside and rename): a new inode, exit 2
#   tmp63     N68: Harness.runOperation computing (a miss) makes /tmp/achates-conformance-<op>-<x> (java.io.tmpdir, whatever TMPDIR says);
#             the JVM ended by SIGTERM while it exists, as the gate's `timeout` ends a step: the directory stays; not a store's layout, so
#             scan15.py new says nothing of it (exit 0)
#   bash tests/fixtures/review/M5-mutdeep-f2/probes15r.sh <scratch: absent or empty> [r15 brackets scan tmp63]
# Every JVM runs in the foreground, one at a time. No Gradle, no Lean build, no mutant run. Every store is private (the scratch); what the
# sections make in /tmp under r15r- names or achates-conformance- names they remove, and the end compares /tmp with its start listing.
set -u
here=$(cd "$(dirname "$0")" && pwd); CO=$(cd "$here/../../../.." && pwd)
S=${1:?scratch directory}; shift
if [ -e "$S" ] && [ -n "$(ls -A "$S")" ]; then echo "the scratch directory must be absent or empty"; exit 2; fi
mkdir -p "$S/tmp" && S=$(cd "$S" && pwd)
secs=("$@"); [ ${#secs[@]} -eq 0 ] && secs=(r15 brackets scan tmp63)
R15=$CO/docs/notes/m5-mutdeep-f2-r15
JDK=/opt/java/openjdk; LIB=$CO/frontend/cli/build/install/achates/lib
bad=0
expect() { # expect <what> <wanted> <got>
  if [ "$2" = "$3" ]; then echo "   ok   $1: $3"; else echo "   BAD  $1: wanted $2, got $3"; bad=$((bad + 1)); fi
}
scan() { python3 -B "$R15/scan15.py" "$@"; }
rmtmp() { for d in "$@"; do case $d in /tmp/r15r-*|/tmp/achates-conformance-*) [ -e "$d" ] && [ -O "$d" ] && chmod -R u+rwx "$d" 2>/dev/null; rm -rf "$d" ;; esac; done; }
scan start /tmp "$S/tmp.start"
cd "$CO" || exit 2

for sec in "${secs[@]}"; do case $sec in
r15)
  echo "== r15: probes15.sh against its record (probes15.out), section by section"
  strip() { grep -vE 'host load|^   [0-9]+ s$|^# |^probes15:|perf data files|new entries of other processes|^   ok   left in /tmp' "$1" \
    | sed -E 's#r15-[a-z]*\.[A-Za-z0-9]{6}#r15-<x>#g'; }
  section() { awk -v s="$1" '/^== /{p=($2==s)} p' "$2"; }
  secs15=(refs tmp rows costs before)
  for s15 in deep gate; do if [ "${R15_LONG:-0}" = 1 ] || { [ -n "${R15_OUTS:-}" ] && [ -f "$R15_OUTS/$s15.out" ]; }; then secs15+=("$s15"); fi; done
  for s15 in "${secs15[@]}"; do
    if [ -n "${R15_OUTS:-}" ] && [ -f "$R15_OUTS/$s15.out" ]; then out=$R15_OUTS/$s15.out; how="its output given"; else
      out=$S/r15.$s15.out; how="run now"; bash "$R15/probes15.sh" "$s15" > "$out" 2>&1; fi
    section "$s15" "$R15/probes15.out" > "$S/r15.$s15.rec"; section "$s15" "$out" > "$S/r15.$s15.mine"
    expect "probes15.sh $s15 ($how): its last line; its section against the record but loads, durations and the closing lines" "probes15: 0 BAD same" \
      "$(grep -E '^probes15:' "$out" | tail -n 1) $(diff <(strip "$S/r15.$s15.rec") <(strip "$S/r15.$s15.mine") > "$S/r15.$s15.diff" && echo same || echo differs)"
    [ -s "$S/r15.$s15.diff" ] && head -n 8 "$S/r15.$s15.diff" | sed 's/^/      /'
    echo "      $s15: $(grep -E '^   [0-9]+ s$' "$out" | tail -n 1 | sed 's/^ *//') (the record: $(grep -E '^   [0-9]+ s$' "$S/r15.$s15.rec" | tail -n 1 | sed 's/^ *//')); host load $(grep -oE 'host load [0-9.]+' "$out" | head -n 1 | cut -d' ' -f3)"
  done ;;
brackets)
  echo "== brackets (F34): refs15.py's identity of a bracketing method, by two plants in a CLI jar"
  B=$S/br; mkdir -p "$B/src/achates/cli/sub" "$B/cls" "$B/lib"
  cat > "$B/src/achates/cli/sub/Bracket15.java" <<'EOF'
package achates.cli.sub;
import achates.conformance.Harness;
import achates.conformance.OpResult;
public final class Bracket15 {   // the bracketing class's simple name, another package: no bracket here
  public static OpResult operation(Harness h, String n) { return h.runOperation(n); }
}
EOF
  cat > "$B/src/achates/cli/Bracket15.java" <<'EOF'
package achates.cli;
import achates.conformance.Harness;
import achates.conformance.OpResult;
final class Bracket15 {
  static OpResult operation(Harness h, String n) { return h.runOperation(n); }   // the bracketing method (the builder's would open the bracket)
  static OpResult operation(Harness h) { return h.runOperation("iadd"); }        // an overload of its name: no bracket here
  static final class Inner { static OpResult operation(Harness h) { return h.runOperation("iadd"); } }   // a nest member of its name
}
EOF
  "$JDK/bin/javac" -nowarn -proc:none -d "$B/cls" -cp "$LIB/*" "$B/src/achates/cli/sub/Bracket15.java" "$B/src/achates/cli/Bracket15.java" \
    && ( cd "$B/cls" && "$JDK/bin/jar" cf "$B/lib/cli-0.1.0.jar" . ); expect "the plants compile into a jar named as the CLI's" 0 "$?"
  python3 -B "$R15/refs15.py" --nests "$CO/frontend/cli/src/main/java" --bracketing Bracket15.operation \
    $(ls "$LIB"/*.jar | grep -v '/cli-0.1.0.jar$') "$B/lib/cli-0.1.0.jar" > "$B/l.out"
  grep -v '^allowed (hashed' "$B/l.out" | grep -E '^(allowed|refused)' | sed 's/^/      /'
  expect "allowed as a bracketing method's invoke: in achates/cli/Bracket15 (operation(Harness,String), the bracketing method, and its overload operation(Harness)); in achates/cli/sub/Bracket15; refused: Bracket15\$Inner" \
    "2 1 1" "$(grep -c '^allowed (a bracketing.*achates/cli/Bracket15[[:space:]]operation' "$B/l.out") $(grep -c '^allowed (a bracketing.*achates/cli/sub/Bracket15[[:space:]]operation' "$B/l.out") $(grep -c '^refused.*Bracket15\$Inner' "$B/l.out")"
  expect "refused: the nest member only; allowed on the caller side, of which unbracketed" "1 3 2" \
    "$(grep -c '^refused' "$B/l.out") $(grep -c '^allowed (a bracketing' "$B/l.out") $(( $(grep -c '^allowed (a bracketing' "$B/l.out") - 1 ))" ;;
scan)
  echo "== scan (F35): what scan15.py's \"new\" misses"
  W=$S/sc; mkdir -p "$W"
  key1=ab$(printf '%062d' 1); key2=cd$(printf '%062d' 2); key3=ee$(printf '%062d' 3)
  echo "   -- (a) a store's entry beneath a new directory the scan cannot list"
  scan start /tmp "$W/a.start"
  U=$(mktemp -d /tmp/r15r-unl.XXXXXX); mkdir -p "$U/ab"; echo "kept by a line of the check" > "$U/ab/$key1"; chmod 000 "$U"
  X=$(mktemp -d /tmp/r15r-wx.XXXXXX); mkdir -p "$X/cd"; echo "kept by a line of the check" > "$X/cd/$key2"; chmod 311 "$X"
  scan new /tmp "$W/a.start" > "$W/a.new"; x=$?
  expect "a new directory mode 000 and one mode 311, a store's entry in each: scan new: exit; new entries named; directories unlisted" "0 0 2" \
    "$x $(grep -c '^new entry' "$W/a.new") $(grep -c '^unlisted' "$W/a.new")"
  sed 's/^/      /' "$W/a.new" | sed -E 's/r15r-[a-z]*\.[A-Za-z0-9]{6}/r15r-<x>/'
  chmod 700 "$U" "$X"; scan new /tmp "$W/a.start" > "$W/a.new2"; x=$?
  expect "the same directories made listable: scan new: exit; new entries named" "2 2" "$x $(grep -c '^new entry' "$W/a.new2")"
  rmtmp "$U" "$X"
  echo "   -- (b) an entry removed and made again at its path: its inode, on this /tmp ($(stat -f -c %T /tmp))"
  L=$(mktemp -d /tmp/r15r-ino.XXXXXX); mkdir -p "$L/ee"; e=$L/ee/$key3; echo "a leftover entry" > "$e"
  scan start /tmp "$W/b.start"      # the leftover is in the start listing
  i0=$(stat -c %i "$e"); rm -f "$e"; echo "made again" > "$e"; i1=$(stat -c %i "$e")
  scan new /tmp "$W/b.start" > /dev/null; x=$?
  expect "unlink, then create at the same path: the inode (reused or new); scan new: exit" "reused 0" "$([ "$i0" = "$i1" ] && echo reused || echo new) $x"
  rm -f "$e"; t=$L/ee/.tmp-r15r.part; echo "put again" > "$t"; ln "$t" "$e"; rm -f "$t"; i2=$(stat -c %i "$e")
  scan new /tmp "$W/b.start" > /dev/null; x=$?
  expect "ExtractionMemo's way (the entry deleted, MemoCache.put's temporary file made and linked into place): the inode; scan new: exit" "reused 0" "$([ "$i0" = "$i2" ] && echo reused || echo new) $x"
  echo "replaced beside" > "$t"; mv -f "$t" "$e"; i3=$(stat -c %i "$e")
  scan new /tmp "$W/b.start" > /dev/null; x=$?
  expect "P41's way (written beside while the old one exists, then renamed over it): the inode; scan new: exit" "new 2" "$([ "$i0" = "$i3" ] && echo reused || echo new) $x"
  rmtmp "$L" ;;
tmp63)
  echo "== tmp63 (N68): a conformance line computing, ended by SIGTERM while its class directory in /tmp exists"
  K=$S/k63; mkdir -p "$K/cls" "$K/store" "$K/stub" "$K/home"; printf '#!/bin/sh\nexec sleep 30\n' > "$K/stub/sleep"; chmod +x "$K/stub/sleep"
  TOOL=$(dirname "$(readlink -f "$(command -v lean 2>/dev/null || echo /nonexistent/x)")")
  "$JDK/bin/javac" -nowarn -d "$K/cls" -cp "$LIB/*" "$here/tools/Kill15.java"; expect "Kill15 compiles" 0 "$?"
  scan start /tmp "$K/start"
  before=$(ls -d /tmp/achates-conformance-* 2>/dev/null | sort)
  ( env -i PATH="$TOOL:$JDK/bin:/usr/bin:/bin" HOME="$K/home" TMPDIR="$K/home" ELAN_HOME="$(dirname "$TOOL")" \
      "$JDK/bin/java" -XX:ActiveProcessorCount=1 -cp "$K/cls:$LIB/*" Kill15 "$CO" "$K/store" "$K/stub/sleep" > "$K/out" 2>&1 & echo $! > "$K/pid" )
  pid=$(cat "$K/pid"); new=""
  for i in $(seq 1 1200); do new=$(comm -13 <(echo "$before") <(ls -d /tmp/achates-conformance-* 2>/dev/null | sort)); [ -n "$new" ] && break; kill -0 "$pid" 2>/dev/null || break; sleep 0.05; done
  kill -TERM "$pid" 2>/dev/null; for i in $(seq 1 300); do kill -0 "$pid" 2>/dev/null || break; sleep 0.1; done
  expect "the class directory seen in /tmp while the line ran, with TMPDIR elsewhere; the JVM ended by SIGTERM: the directory stays" "yes yes" \
    "$([ -n "$new" ] && echo yes || echo no) $([ -n "$new" ] && [ -d "$new" ] && echo yes || echo no)"
  echo "      $(echo "$new" | sed -E 's/achates-conformance-iadd-[0-9]+/achates-conformance-iadd-<x>/') ($([ -n "$new" ] && find "$new" -type f 2>/dev/null | wc -l || echo -) files at that instant); the JVM's output: $(head -c 120 "$K/out" | tr '\n' ' ')"
  scan new /tmp "$K/start" > /dev/null; expect "scan15.py new over it (not a store's layout): exit" 0 "$?"
  pkill -f "$K/stub/sleep" 2>/dev/null; rmtmp $new ;;
*) echo "unknown section $sec"; exit 2 ;;
esac; done
for f in $(scan since /tmp "$S/tmp.start" | awk '$3 ~ /^hsperfdata_[^\/]+\/[0-9]+$/ { print $3 }'); do p=${f##*/}; [ -d "/proc/$p" ] || rm -f "/tmp/$f"; done
expect "left in /tmp by this run (r15r- names, achates-conformance- names, a store's layout, a dead JVM's perf data)" 0 \
  "$(scan since /tmp "$S/tmp.start" | awk '{ print $3 }' | grep -cE '(^|/)r15r|^achates-conformance|(^|/)[0-9a-f]{2}/[0-9a-f]{64}$|^hsperfdata_[^/]+/[0-9]+$')"
echo "probes15r: $bad BAD"
exit $((bad > 0))
