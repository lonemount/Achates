#!/usr/bin/env bash
# A helper of run.sh (not a fixture): check 2, F5's repair (docs/reviews/M5-T10b.md, "F5's repair, the reviewer's round"). L38.4's
# closed list admits one class-loading trace form, exactly `-Xlog:class+load=info:file=` P `:uptime,level,tags:filecount=0` (P: `/`,
# then ASCII letters, digits, `.`, `_`, `-`, `/` or `%p`). Through the real CLI (`extract` on p.K#f()I, which reads two frozen
# statics, so ConstantExtraction checks the JVM's input arguments), on two routes since M12-T2d, when bin/achates began to build
# extract's environment from nothing (LANG, TZ, JAVA_HOME and no other) and so to hand its JVM no JAVA_OPTS:
#   the JVM leg: the install's start script (frontend/cli/build/install/achates/bin/achates), which reads JAVA_OPTS as bin/achates's
#     launch did before M12-T2d and as its other commands' launch still does. Every comparison below that names an argument is made
#     on this route, as it was made through bin/achates before M12-T2d, unchanged;
#   the launcher leg: the root's bin/achates with the same arguments in JAVA_OPTS (the exact form alone; then every near-miss of
#     the run in one JAVA_OPTS, since the variable is one route): exit 0, stdout, stderr and the document the control's byte for
#     byte, and no log file written. The controls are bin/achates's, and the start script's own control must equal them.
# The checks:
#   - the exact form, P under `mktemp -d`: exit 0, the control's stdout, stderr and document byte for byte, and the log names
#     achates.lift.ConstantExtraction (the trace is complete);
#   - each near-miss of plan/M5-tasks.md ("M5-T10b, F5's repair", the form) that the JVM starts with: exit 2, no document and one
#     line, `achates extract: p.K#f()I: ` ... `: <the argument>`. Since M5-T1-f1 the check is G0's measurement (L12), which D4 reads,
#     and the text fixes what the stop says only as the reading method's id and the argument named (L12, L38.4; decision "M5-T1-f1,
#     the tool JVM's arguments", item 1): the words between are the tool's (D4's own were `constant extraction refuses this JVM input
#     argument`, which this check pinned before M5-T1-f1 merged main);
#   - a link alone (since M5-T1-f1: L12, "A failed measurement makes these links the tool's"): p.L#h(Lp/M;)I, a getfield of the
#     class-path class p.M (L32's link) and no constant, is lifted on its own and under the exact form with the same stdout, stderr
#     and document, and under a near-miss (-verbose:class) it is the tool's in the same way (decision "M5-T10b, F5", items 3 and 5);
#   - --deep: the rest of the near-misses, and the two that JDK 21 itself refuses before the CLI runs (`class+load+cause`: no such
#     tag; `stdout` with `filecount`), each named by the JVM's own message.
# Usage: form.sh <repo root> [--deep]. Prints `ok:` / `FAIL` lines; exits 1 on any failure.
set -u
root="$1"; deep=0; [ "${2:-}" = --deep ] && deep=1
fails=0
ok() { echo "   ok: $*"; }
bad() { echo "   FAIL $*"; fails=$((fails + 1)); }
d="$(mktemp -d)"
trap 'rm -rf "$d"' EXIT
mkdir -p "$d/p" "$d/cls" "$d/logs"
printf '%s\n' 'package p;' 'public final class K {' '    static final int N;' '    static final int[] T = {4, 5, 6};' \
  '    static { N = 7; }' '    public static int f() { return N + T[1]; }' '}' > "$d/p/K.java"
printf '%s\n' 'package p;' 'public class M { public int x; }' > "$d/p/M.java"
printf '%s\n' 'package p;' 'public final class L {' '    public static int h(M m) { return m.x; }' '}' > "$d/p/L.java"
javac -J-XX:ActiveProcessorCount=1 -d "$d/cls" "$d/p/K.java" "$d/p/M.java" "$d/p/L.java" || { bad "javac p.K, p.M, p.L"; exit 1; }
base='-XX:TieredStopAtLevel=1 -XX:+UseSerialGC -XX:-UsePerfData -XX:ActiveProcessorCount=1'
script="$root/frontend/cli/build/install/achates/bin/achates"
[ -x "$script" ] || { bad "no install start script $script"; exit 1; }
# cli <name> <JAVA_OPTS extra> [<entry>] [<launch>]: extract (p.K#f()I unless named) into $d/<name>.{json,out,err,rc}, launched by
# the root's bin/achates unless <launch> names the start script (from $d: a relative P is opened in the working directory)
cli() {
  ( cd "$d" && JAVA_OPTS="$base${2:+ $2}" ACHATES_NO_REBUILD=1 "${4:-$root/bin/achates}" extract --compiler=javac --classpath="$d/cls" \
    --entry="${3:-p.K#f()I}" --out="$d/k.json" > "$d/$1.out" 2> "$d/$1.err" ); echo "$?" > "$d/$1.rc"
  [ ! -f "$d/k.json" ] || mv "$d/k.json" "$d/$1.json"
}
want='"constants":[{"class":"p.K","name":"N","type":"I","value":"7"},{"class":"p.K","name":"T","type":"[I","root":0,"arrays":[{"id":0,"type":"[I","elements":["4","5","6"]}]}]}'
cli control ""
if [ "$(cat "$d/control.rc")" = 0 ] && [ "$(tr -d '\n ' < "$d/control.json" | grep -o '"constants":.*')" = "$want" ] && [ ! -s "$d/control.err" ]; then
  ok "control: extract p.K#f()I exits 0 with both constants and nothing on stderr"
else bad "control: exit $(cat "$d/control.rc"), stderr: $(head -c 300 "$d/control.err")"; fi
# same <a> <b>: the runs <a> and <b> exited alike and wrote the same stdout, stderr and document
same() { [ "$(cat "$d/$1.rc")" = "$(cat "$d/$2.rc")" ] && cmp -s "$d/$1.out" "$d/$2.out" && cmp -s "$d/$1.err" "$d/$2.err" && cmp -s "$d/$1.json" "$d/$2.json"; }
cli jcontrol "" "" "$script"
if [ "$(cat "$d/control.rc")" = 0 ] && same control jcontrol; then
  ok "the start script's control: exit 0; stdout, stderr and the document equal bin/achates's"
else bad "the start script's control: exit $(cat "$d/jcontrol.rc"), stderr: $(head -c 300 "$d/jcontrol.err")"; fi
# dropped <label> <JAVA_OPTS words> <control> [<entry>]: the launcher leg. bin/achates with the words in JAVA_OPTS is the control's
# run (exit 0, the same stdout, stderr and document) and writes no log file anywhere under $d: nothing of JAVA_OPTS reached its JVM
dropped() {
  local n="lz$((++z))" before
  before="$(find "$d" -name '*.log' | sort)"
  cli "$n" "$2" "${4:-p.K#f()I}"
  if [ "$(cat "$d/$n.rc")" = 0 ] && same "$3" "$n" && [ "$(find "$d" -name '*.log' | sort)" = "$before" ]; then
    ok "$1, through bin/achates: none of it arrives (exit 0; stdout, stderr and the document equal the control's; no log file)"
  else bad "$1, through bin/achates: exit $(cat "$d/$n.rc"), stderr: $(head -c 300 "$d/$n.err"); new log files: $(comm -13 <(echo "$before") <(find "$d" -name '*.log' | sort) | wc -l)"; fi
}
z=0; np=0; plants=""; lplants=""
F=':uptime,level,tags:filecount=0'
exact="-Xlog:class+load=info:file=$d/logs/classes-%p.log$F"
dropped "the exact form" "-Xlog:class+load=info:file=$d/logs/launcher-%p.log$F" control
cli exact "$exact" "" "$script"
logs=("$d"/logs/classes-*.log)
if [ "$(cat "$d/exact.rc")" = 0 ] && cmp -s "$d/control.out" "$d/exact.out" && cmp -s "$d/control.err" "$d/exact.err" \
    && cmp -s "$d/control.json" "$d/exact.json"; then
  ok "the exact form (P under mktemp -d): exit 0; stdout, stderr and the document equal the control's"
else bad "the exact form: exit $(cat "$d/exact.rc"); stderr: $(head -c 300 "$d/exact.err"); stdout/document $(cmp "$d/control.out" "$d/exact.out" 2>&1; cmp "$d/control.json" "$d/exact.json" 2>&1)"; fi
if [ "${#logs[@]}" = 1 ] && [ -f "${logs[0]}" ] && grep -q '\[class,load\] achates\.lift\.ConstantExtraction source: ' "${logs[0]}"; then
  ok "the exact form's log names achates.lift.ConstantExtraction ($(grep -c '\[class,load\]' "${logs[0]}") lines)"
else bad "the exact form left ${#logs[@]} log file(s), none naming achates.lift.ConstantExtraction"; fi
# refused <label> <JAVA_OPTS word> <the argument as the JVM got it> [<entry>]: G0's refusal, the reading method's id and the argument
# named, as the only line of stderr but for the JVM's own class-loading lines (the near-miss `stderr` writes them there before it)
refused() {
  local n="nm$((++k))" id="${4:-p.K#f()I}" line
  if [ -n "${4:-}" ]; then lplants="$lplants $2"; else plants="$plants $2"; np=$((np + 1)); fi
  cli "$n" "$2" "$id" "$script"
  line="$(grep -avE '^\[[0-9]+\.[0-9]+s\]\[info\]\[class,load\] ' "$d/$n.err")"
  if [ "$(cat "$d/$n.rc")" = 2 ] && [[ "$line" != *$'\n'* && "$line" == "achates extract: $id: "*": $3" ]] && [ ! -f "$d/$n.json" ]; then
    ok "$1: exit 2, refused with the method's id and the argument named"
  else bad "$1: exit $(cat "$d/$n.rc"), stderr: $(head -c 300 "$d/$n.err")"; fi
}
k=0
P="$d/logs/n-%p.log"
refused "level debug" "-Xlog:class+load=debug:file=$P$F" "-Xlog:class+load=debug:file=$P$F"
refused "tag set class+unload" "-Xlog:class+unload=info:file=$P$F" "-Xlog:class+unload=info:file=$P$F"
refused "-verbose:class" "-verbose:class" "-verbose:class"
refused "output stdout" "-Xlog:class+load=info:stdout:uptime,level,tags" "-Xlog:class+load=info:stdout:uptime,level,tags"
refused "a relative P" "-Xlog:class+load=info:file=n-%p.log$F" "-Xlog:class+load=info:file=n-%p.log$F"
refused "%t in P" "-Xlog:class+load=info:file=$d/logs/n-%t.log$F" "-Xlog:class+load=info:file=$d/logs/n-%t.log$F"
# a link alone (since M5-T1-f1): G0's measurement is read by every link that G6 does not decide, not only by D4
link='p.L#h(Lp/M;)I'
cli lcontrol "" "$link"
if [ "$(cat "$d/lcontrol.rc")" = 0 ] && [ ! -s "$d/lcontrol.err" ] && [ -f "$d/lcontrol.json" ] \
    && tr -d '\n ' < "$d/lcontrol.json" | grep -qF '"methods":[{"id":"p.L#h(Lp/M;)I"' \
    && tr -d '\n ' < "$d/lcontrol.json" | grep -qF '"place":{"k":"field","base":{"k":"local","name":"p0"},"class":"p.M","name":"x"}' \
    && ! grep -qF '"refused"' "$d/lcontrol.json"; then
  ok "control, a link alone: extract $link (getfield p.M.x, no constant) exits 0, lifted, nothing on stderr"
else bad "control, a link alone: exit $(cat "$d/lcontrol.rc"), stderr: $(head -c 300 "$d/lcontrol.err")"; fi
cli lexact "-Xlog:class+load=info:file=$d/logs/link-%p.log$F" "$link" "$script"
if [ "$(cat "$d/lexact.rc")" = 0 ] && cmp -s "$d/lcontrol.out" "$d/lexact.out" && cmp -s "$d/lcontrol.err" "$d/lexact.err" \
    && cmp -s "$d/lcontrol.json" "$d/lexact.json"; then
  ok "the exact form, a link alone: exit 0; stdout, stderr and the document equal the link control's"
else bad "the exact form, a link alone: exit $(cat "$d/lexact.rc"); stderr: $(head -c 300 "$d/lexact.err")"; fi
refused "-verbose:class, a link alone" "-verbose:class" "-verbose:class" "$link"
dropped "the exact form and -verbose:class, a link alone" "-Xlog:class+load=info:file=$d/logs/launcher-link-%p.log$F$lplants" lcontrol "$link"
if (( deep )); then
  refused "wildcard class+load*" "-Xlog:class+load*=info:file=$P$F" "-Xlog:class+load*=info:file=$P$F"
  refused "tag set all" "-Xlog:all=info:file=$P$F" "-Xlog:all=info:file=$P$F"
  refused "no level" "-Xlog:class+load:file=$P$F" "-Xlog:class+load:file=$P$F"
  refused "a second selection" "-Xlog:class+load=info,class+unload=info:file=$P$F" "-Xlog:class+load=info,class+unload=info:file=$P$F"
  refused "-Xlog:disable" "-Xlog:disable" "-Xlog:disable"
  refused "-Xlog:async" "-Xlog:async" "-Xlog:async"
  refused "output stderr" "-Xlog:class+load=info:stderr:uptime,level,tags" "-Xlog:class+load=info:stderr:uptime,level,tags"
  refused "decorator time" "-Xlog:class+load=info:file=$P:time,level,tags:filecount=0" "-Xlog:class+load=info:file=$P:time,level,tags:filecount=0"
  refused "filecount=1" "-Xlog:class+load=info:file=$P:uptime,level,tags:filecount=1" "-Xlog:class+load=info:file=$P:uptime,level,tags:filecount=1"
  refused "filesize" "-Xlog:class+load=info:file=$P:uptime,level,tags:filecount=0,filesize=1M" "-Xlog:class+load=info:file=$P:uptime,level,tags:filecount=0,filesize=1M"
  refused "no output options" "-Xlog:class+load=info:file=$P:uptime,level,tags" "-Xlog:class+load=info:file=$P:uptime,level,tags"
  refused "',' in P" "-Xlog:class+load=info:file=$d/logs/a,b.log$F" "-Xlog:class+load=info:file=$d/logs/a,b.log$F"
  refused "'=' in P" "-Xlog:class+load=info:file=$d/logs/a=b.log$F" "-Xlog:class+load=info:file=$d/logs/a=b.log$F"
  refused "a blank in P" "\"-Xlog:class+load=info:file=$d/logs/a b.log$F\"" "-Xlog:class+load=info:file=$d/logs/a b.log$F"
  # the JVM's own refusals: these never reach the list on JDK 21
  for a in "-Xlog:class+load+cause=info:file=$P$F" "-Xlog:class+load=info:stdout:uptime,level,tags:filecount=0"; do
    n="nm$((++k))"; plants="$plants $a"; np=$((np + 1)); cli "$n" "$a" "" "$script"
    if [ "$(cat "$d/$n.rc")" = 1 ] && [ "$(head -1 "$d/$n.err")" = "Invalid -Xlog option '$a', see error log for details." ]; then
      ok "the JVM refuses '$a' itself (exit 1, named)"
    else bad "'$a': exit $(cat "$d/$n.rc"), stderr: $(head -c 300 "$d/$n.err")"; fi
  done
else echo "   (14 more near-misses and the two the JVM refuses itself: with --deep)"; fi
# the launcher leg of every near-miss above (with --deep: all twenty-two), in one JAVA_OPTS
dropped "the $np near-misses together in one JAVA_OPTS" "$plants" control
exit $(( fails > 0 ))
