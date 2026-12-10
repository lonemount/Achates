#!/usr/bin/env bash
# Reviewer's probes of M5-mutdeep-f2, step 0, round 13 (decision "M5-mutdeep-f2, round 13's form"). Not a fixture and not a gate check.
#   domain  item 4 (the domain), with the architect's confine13.py as P31 runs it: a write grant of /dev reaches /dev/shm (a tmpfs that
#           every process can write, outside the scratch, not walked) and /dev/mqueue; and Landlock (ABI 6, the rights confine13.py
#           handles) has no right for a file's mode or times, so chmod and touch pass on a file outside every write grant and on a file
#           beneath the path whose reads are denied (S2's stand-in: a decoy directory here; S2 itself is never touched). A hard link out
#           of the denied path and a read beneath it are refused, as the form says
#   counts  item 2 (d) (the served counts per result sub-store) against conformance/'s two kinds of entry: one operation at smoke kept
#           into a private lower store keeps the operation's result (conformance-result/1) and its JVM side (ground-truth/1), both in
#           conformance/. An inotify watcher counts the files of the lower's conformance/ that a run opens (what the layered store
#           serves from below): as is, above that lower, one (the operation's result: read, "(memoized)"); with the runtime's key not
#           computable (round 12's F24 case: an unreadable empty directory under lean/AchatesExec), one again (the JVM side: the
#           operation computed, no "(memoized)", the upper empty, exit 0). So the served count is 1 whether the operation was read or
#           computed. And the same no-key run into an empty store keeps one entry, the JVM side (round 12's K5 counts, item 6 (d))
#   memo    row 8 ("the store, walked empty at the start, so every lookup under it misses"): gate.sh sourced (MEMO_TREE fixed, so no
#           hash of the checkout), `step` replaced by a stand-in that prints its line and passes, as K0's does; memo_step twice with the
#           same name and command into one empty store: the stand-in is called once, and the second call is a memo hit on the record
#           that the first wrote
#   layout  item 3's layout scan of "the whole scratch outside [the store]" against K0's own copy, which item 5 (d) makes a git work tree
#           (git init, every file added and committed): a git archive of HEAD, committed as K0's copy is, then walk13.py layout over
#           it. A loose object .git/objects/<aa>/<38 hex> whose name begins with <aa> again is in the scan's layout; how many there are
#           just after the commit, and after the background gc that the commit starts, if any, has ended
#   handles item 2 (f)'s two listings (rows 46, 47), as P33 makes them: javap -c's invoke instructions. A plant class in the CLI's package
#           (compiled into a scratch jar, never installed) sets the hit flag twice, through a lambda and through a method reference
#           (OpResult::asCached): P33's awk program, word for word, sees the lambda's call and not the reference, which is a method
#           handle in the class file (javap -v). The install today has no handle to either setter, either constructor or run
#   r11     P27 to P30 as round 11's README gives them, through probes11r.sh (p27, p28, p29 line for line); P30 as given now stops at
#           its pair (1), since main's CLI no longer compiles against this branch's install (main's PipelineFailures calls internal() of
#           four failure types this branch lacks); with main read as the merge base, P30 is its record line for line
#   bash tests/fixtures/review/M5-mutdeep-f2/probes13r.sh <scratch: absent or empty> [r11 domain counts memo layout handles]
# Every JVM runs in the foreground, one at a time. No Gradle, no Lean build (the conformance runner is the checkout's, built). Every store is
# a new private directory under the scratch; nothing is written to ACHATES_CACHE or the checkout. /dev/shm and /dev/mqueue get one file
# each, removed at once.
set -u
here=$(cd "$(dirname "$0")" && pwd); CO=$(cd "$here/../../../.." && pwd)
S=${1:?scratch directory}; shift
if [ -e "$S" ] && [ -n "$(ls -A "$S")" ]; then echo "the scratch directory must be absent or empty"; exit 2; fi
mkdir -p "$S/tmp" && S=$(cd "$S" && pwd)
secs=("$@"); [ ${#secs[@]} -eq 0 ] && secs=(r11 domain counts memo layout handles)
R13=$CO/docs/notes/m5-mutdeep-f2-r13
CLEAN=(env -u ACHATES_CACHE -u ACHATES_CACHE_BELOW -u JAVA_OPTS -u ACHATES_OPTS -u JAVA_TOOL_OPTIONS -u JDK_JAVA_OPTIONS -u _JAVA_OPTIONS
       ACHATES_NO_REBUILD=1 JAVA_OPTS=-XX:ActiveProcessorCount=1 TMPDIR="$S/tmp")
bad=0
expect() { # expect <what> <wanted> <got>
  if [ "$2" = "$3" ]; then echo "   ok   $1: $3"; else echo "   BAD  $1: wanted $2, got $3"; bad=$((bad + 1)); fi
}
count() { find "$1" -type f 2>/dev/null | wc -l | tr -d ' '; }
# kinds <dir>: the kind of each regular file under <dir>, by its first line (a conformance result, or the JVM side: a number of ms)
kinds() {
  find "$1" -type f 2>/dev/null | while read -r f; do
    case "$(head -n 1 "$f")" in achates-conformance-result/*) echo conformance-result ;; [0-9]*) echo ground-truth ;; *) echo other ;; esac
  done | sort | uniq -c | awk '{ printf "%s%s=%s", sep, $2, $1; sep = " " } END { print "" }'
}
# opened <dir> <list>: the kind of each file of <list> (paths relative to <dir>), in order
opened() {
  while read -r f; do
    case "$(head -n 1 "$1/$f")" in achates-conformance-result/*) echo conformance-result ;; [0-9]*) echo ground-truth ;; *) echo other ;; esac
  done < "$2" | paste -sd ' '
}
# root <dir> [skip...]: a scratch root, every top-level entry of the checkout linked but build, .git, the stores and the skipped ones
root() {
  local r=$1; shift; mkdir -p "$r/build"
  for p in "$CO"/* "$CO"/.[!.]*; do
    local n; n=$(basename "$p")
    case " build .git .achates-cache .gradle .gradle-user $* " in *" $n "*) continue ;; esac
    ln -s "$p" "$r/$n"
  done
}
# opens <dir> <out> <command...>: run the command while an inotify watcher records every regular file under <dir> that is opened
opens() {
  local dir=$1 out=$2; shift 2
  python3 - "$dir" "$out" "$out.stop" <<'PY' &
import ctypes, os, select, struct, sys
root, out, stop = sys.argv[1], sys.argv[2], sys.argv[3]
libc = ctypes.CDLL(None, use_errno=True)
fd = libc.inotify_init1(0o4000 | 0o2000000)          # IN_NONBLOCK | IN_CLOEXEC
IN_OPEN, IN_ISDIR = 0x20, 0x40000000
wds = {}
for d, dirs, files in os.walk(root):
    wd = libc.inotify_add_watch(fd, d.encode(), IN_OPEN)
    if wd < 0:
        sys.exit("watch failed: " + d)
    wds[wd] = d
open(out + ".ready", "w").close()
seen = []
while True:
    r, _, _ = select.select([fd], [], [], 0.05)
    if r:
        data = os.read(fd, 65536)
        i = 0
        while i < len(data):
            wd, mask, cookie, n = struct.unpack_from("iIII", data, i)
            name = data[i + 16:i + 16 + n].rstrip(b"\0").decode()
            i += 16 + n
            if not mask & IN_ISDIR and name:
                seen.append(os.path.relpath(os.path.join(wds[wd], name), root))
    elif os.path.exists(stop):
        break
with open(out, "w") as f:
    f.write("".join(s + "\n" for s in seen))
PY
  local w=$!
  while [ ! -e "$out.ready" ]; do sleep 0.05; done
  "$@"; local x=$?
  sleep 0.3; : > "$out.stop"; wait "$w"
  return $x
}
cd "$CO" || exit 2

for sec in "${secs[@]}"; do case $sec in
domain)
  echo "== domain (item 4): what the write grants and Landlock's rights let through"
  D=$S/dom; mkdir -p "$D/w" "$D/decoy" "$D/denied/ab"
  echo x > "$D/decoy/f"; echo y > "$D/denied/ab/abcdef"; chmod 644 "$D/decoy/f" "$D/denied/ab/abcdef"
  touch -d 2020-01-01 "$D/decoy/f" "$D/denied/ab/abcdef"
  shm=/dev/shm/r13-review-$$; mq=/dev/mqueue/r13-review-$$
  out=$(env -i PATH=/usr/bin:/bin HOME="$D/w" TMPDIR="$D/w" python3 "$R13/confine13.py" --write "$D/w" --deny-read "$D/denied" -- bash -c '
    (echo s > "$1") 2>/dev/null && echo "shm-write ok" || echo "shm-write refused"
    (: > "$2") 2>/dev/null; [ -e "$2" ] && echo "mqueue-entry made" || echo "mqueue-entry refused"
    (echo d > "$0/decoy/f") 2>/dev/null && echo "decoy-content ok" || echo "decoy-content refused"
    chmod 600 "$0/decoy/f" 2>/dev/null && echo "decoy-chmod ok" || echo "decoy-chmod refused"
    touch "$0/decoy/f" 2>/dev/null && echo "decoy-touch ok" || echo "decoy-touch refused"
    cat "$0/denied/ab/abcdef" > /dev/null 2>&1 && echo "denied-read ok" || echo "denied-read refused"
    chmod 000 "$0/denied/ab/abcdef" 2>/dev/null && echo "denied-chmod ok" || echo "denied-chmod refused"
    touch -c "$0/denied/ab/abcdef" 2>/dev/null && echo "denied-touch ok" || echo "denied-touch refused"
    ln "$0/denied/ab/abcdef" "$0/w/link" 2>/dev/null && echo "denied-link ok" || echo "denied-link refused"
  ' "$D" "$shm" "$mq" 2>&1)
  printf '%s\n' "$out" | sed 's/^/   /'
  expect "a file in /dev/shm, beneath the /dev grant, outside the scratch" "shm-write ok" "$(printf '%s\n' "$out" | grep -o 'shm-write [a-z]*')"
  expect "it stays after the domain's process has ended (bytes)" "2" "$(stat -c %s "$shm" 2>/dev/null || echo none)"
  expect "an entry in /dev/mqueue" "mqueue-entry made" "$(printf '%s\n' "$out" | grep -o 'mqueue-entry [a-z]*')"
  rm -f "$shm" "$mq"
  expect "a decoy's bytes outside the write grants" "decoy-content refused" "$(printf '%s\n' "$out" | grep -o 'decoy-content [a-z]*')"
  expect "its mode and its times" "decoy-chmod ok decoy-touch ok" "$(printf '%s\n' "$out" | grep -oE 'decoy-(chmod|touch) [a-z]*' | paste -sd ' ')"
  expect "the decoy after: mode, year of its mtime, bytes" "600 2026 x" "$(stat -c '%a %y' "$D/decoy/f" | cut -c1-8) $(cat "$D/decoy/f")"
  expect "beneath the denied path: read, chmod, touch, a hard link out" "denied-read refused denied-chmod ok denied-touch ok denied-link refused" \
    "$(printf '%s\n' "$out" | grep -oE 'denied-(read|chmod|touch|link) [a-z]*' | paste -sd ' ')"
  expect "the denied file after: mode, year of its mtime" "0 2026" "$(stat -c '%a %y' "$D/denied/ab/abcdef" | cut -c1-6)"
  chmod 644 "$D/denied/ab/abcdef" ;;
counts)
  echo "== counts (item 2 (d)): reads served from below in conformance/, read against computed"
  R=$S/root-cf; root "$R" lean; mkdir -p "$R/lean/AchatesExec"
  for p in "$CO"/lean/* "$CO"/lean/.[!.]*; do
    n=$(basename "$p"); case $n in .lake|AchatesExec) continue ;; esac; ln -s "$p" "$R/lean/$n"
  done
  for p in "$CO"/lean/AchatesExec/*; do ln -s "$p" "$R/lean/AchatesExec/$(basename "$p")"; done
  cp -a "$CO/lean/.lake" "$R/lean/.lake"
  conf() { # conf <store> <below or -> <out>
    local below=(); [ "$2" = - ] || below=(ACHATES_CACHE_BELOW="$2")
    ( cd "$S" && "${CLEAN[@]}" ACHATES_CACHE="$1" "${below[@]}" "$CO/bin/achates" conformance --root "$R" --ops iadd --profile smoke ) > "$3" 2>&1
  }
  low=$S/cf-lower; mkdir -p "$low"; conf "$low" - "$S/cf-low.out"; x=$?
  expect "one operation kept into the lower: exit; its entries in conformance/, by kind" "0 conformance-result=1 ground-truth=1" "$x $(kinds "$low/conformance")"
  expect "the lower's entries outside conformance/" "0" "$(find "$low" -type f -not -path "$low/conformance/*" | wc -l | tr -d ' ')"
  up=$S/cf-upper-a; mkdir -p "$up"; opens "$low/conformance" "$S/opens-a" conf "$up" "$low" "$S/cf-a.out"; x=$?
  expect "read: exit, (memoized), entries in the upper" "0 yes 0" "$x $(grep -q memoized "$S/cf-a.out" && echo yes || echo no) $(count "$up")"
  expect "read: files of the lower's conformance/ opened (served from below), by kind" "1 conformance-result" \
    "$(wc -l < "$S/opens-a" | tr -d ' ') $(opened "$low/conformance" "$S/opens-a")"
  mkdir -p "$R/lean/AchatesExec/zz-unreadable"; chmod 000 "$R/lean/AchatesExec/zz-unreadable"
  up=$S/cf-upper-b; mkdir -p "$up"; opens "$low/conformance" "$S/opens-b" conf "$up" "$low" "$S/cf-b.out"; x=$?
  expect "no key: exit, (memoized), entries in the upper" "0 no 0" "$x $(grep -q memoized "$S/cf-b.out" && echo yes || echo no) $(count "$up")"
  expect "no key: files of the lower's conformance/ opened (served from below), by kind" "1 ground-truth" \
    "$(wc -l < "$S/opens-b" | tr -d ' ') $(opened "$low/conformance" "$S/opens-b")"
  expect "no key: its counts (no failure, limit, crash or row not run)" \
    "1 operation(s) run, 0 failed|0 JVM timeout(s), 0 model timeout(s), 0 crash(es); 0 JVM row(s) not run, 0 model row(s) not run; 0 JVM failure(s), 0 model failure(s) stopped batches" \
    "$(tail -n 2 "$S/cf-b.out" | paste -sd '|')"
  fresh=$S/cf-fresh; mkdir -p "$fresh"; conf "$fresh" - "$S/cf-fresh.out"; x=$?
  chmod 755 "$R/lean/AchatesExec/zz-unreadable"
  expect "no key, into an empty store: exit; what it keeps, by kind (the operation not kept, its JVM side kept)" "0 ground-truth=1" "$x $(kinds "$fresh/conformance")"
  echo "   the code: the JVM side's key and keep, before the model side runs; the operation's keep after it"
  grep -nE 'Optional<byte\[\]> truth = config.cache.get\(truthKey\)|config.cache.put\(truthKey|config.cache.put\(key, result.serialize|// the model side' \
    frontend/conformance/src/main/java/achates/conformance/Harness.java | sed 's/^/      Harness.java:/' | cut -c1-150
  grep -nE 'new MemoCache\(\(CommandStore.create' frontend/cli/src/main/java/achates/cli/ConformanceCommand.java | sed 's/^ */      ConformanceCommand.java:/' | cut -c1-150
  grep -nE 'cache.put\(key, \(out.isEmpty' frontend/jvmrun/src/main/java/achates/jvmrun/JvmRunner.java | sed 's/^ */      JvmRunner.java:/' | cut -c1-150 ;;
memo)
  echo "== memo (row 8): a memo record that K0's own stand-in leaves is hit by the next lookup of the same step"
  m=$S/memo-store; mkdir -p "$m"
  out=$(ACHATES_CACHE="$m" ACHATES_GRADLE_SHARED=1 bash -c '
    . scripts/gate.sh > /dev/null 2>&1
    MEMO_TREE=probe-tree; FAILED=0
    step() { echo "stand-in: $*"; return 0; }
    memo_step "achates fixtures lint (probe)" bin/achates fixtures lint
    memo_step "achates fixtures lint (probe)" bin/achates fixtures lint
  ' 2>&1)
  printf '%s\n' "$out" | sed 's/^/   /'
  expect "the stand-in's calls for two memo_step calls of the same step on one empty store" "1" "$(printf '%s\n' "$out" | grep -c '^stand-in: ')"
  expect "the second call's line" "== achates fixtures lint (probe) (memoized: passed before on this tree)" "$(printf '%s\n' "$out" | grep -m1 'memoized')"
  expect "the store after: the record (gate/<aa>/<key>, the step's name)" "1 achates fixtures lint (probe)" "$(count "$m") $(cat "$m"/gate/*/* 2>/dev/null)" ;;
layout)
  echo "== layout (item 3): the layout scan over K0's copy, a git work tree"
  C=$S/k0copy; mkdir -p "$C" "$S/k0home"
  git -C "$CO" archive HEAD | tar -x -C "$C"
  G=(env -i PATH=/usr/bin:/bin HOME="$S/k0home" GIT_CONFIG_NOSYSTEM=1 GIT_CONFIG_GLOBAL=/dev/null git -C "$C" -c core.hooksPath=/dev/null
     -c user.name=k0 -c user.email=k0@invalid)
  t0=$(date +%s)
  "${G[@]}" init -q && "${G[@]}" add -A && "${G[@]}" commit -q -m copy > "$S/commit.out" 2>&1
  expect "git init, add, commit: exit" 0 "$?"
  python3 "$R13/walk13.py" layout "$C" > "$S/layout1.out"; x=$?
  n1=$(grep -c . "$S/layout1.out"); g1=$(grep -c '\.git/objects/' "$S/layout1.out")
  expect "the scan, just after the commit: exit (0 = nothing in a store's layout)" 1 "$x"
  echo "   entries in a store's layout just after the commit: $n1, of which in .git/objects: $g1; the commit said: $(tr '\n' ' ' < "$S/commit.out" | cut -c1-100)"
  sed -E 's/[0-9a-f]{30,}/<hex>/' "$S/layout1.out" | sort | uniq -c | head -3
  loose=$(find "$C/.git/objects" -path '*/objects/[0-9a-f][0-9a-f]/*' -type f | wc -l)
  echo "   loose objects then: $loose ($(( $(date +%s) - t0 )) s after git init)"
  for i in $(seq 1 120); do [ -e "$C/.git/gc.pid" ] || [ -e "$C/.git/gc.log.lock" ] || break; sleep 1; done
  sleep 2
  python3 "$R13/walk13.py" layout "$C" > "$S/layout2.out"; x=$?
  echo "   after the gc, if any (gc.pid gone): exit $x, entries $(grep -c . "$S/layout2.out"), loose objects $(find "$C/.git/objects" -path '*/objects/[0-9a-f][0-9a-f]/*' -type f | wc -l), packs $(ls "$C/.git/objects/pack" 2>/dev/null | grep -c '\.pack$')" ;;
handles)
  echo "== handles (item 2 (f), rows 46 and 47): P33's listing reads invoke instructions; a method reference is a handle"
  H=$S/handles; mkdir -p "$H/src/achates/cli" "$H/cls" "$H/lib"; L=$CO/frontend/cli/build/install/achates/lib
  cat > "$H/src/achates/cli/Handles13.java" <<'JAVA'
package achates.cli;

import achates.conformance.OpResult;
import java.util.List;

/** A plant, never installed: the hit flag set twice outside the store-hit branches, by a lambda and by a method reference. */
final class Handles13 {
    static List<OpResult> byLambda(List<OpResult> results) { return results.stream().map(r -> r.asCached()).toList(); }
    static List<OpResult> byReference(List<OpResult> results) { return results.stream().map(OpResult::asCached).toList(); }
}
JAVA
  javac -nowarn -d "$H/cls" -cp "$L/conformance-0.1.0.jar" "$H/src/achates/cli/Handles13.java" && (cd "$H/cls" && jar cf "$H/lib/cli-0.1.0.jar" .)
  expect "the plant compiles" 0 "$?"
  # P33's own awk program (docs/notes/m5-mutdeep-f2-r13/probes13.sh, section bytecode), word for word, over the plant's jar
  j=$H/lib/cli-0.1.0.jar; classes=$(unzip -Z1 "$j" | grep '^achates/.*\.class$' | sed 's/\.class$//; s#/#.#g')
  javap -c -p -cp "$j" $classes 2>/dev/null | awk -v jar="$(basename "$j")" '
      /^[a-z].* class |^class |^public .*class |^final class |^abstract class / { for (i = 1; i <= NF; i++) if ($i == "class" || $i == "interface") { cls = $(i + 1); break } }
      /^  [a-zA-Z].*\(.*\)( throws [^;]*)?;$/ { m = $0; sub(/ throws .*/, "", m) }
      /invoke[a-z]+ .*Method achates\/(conformance\/OpResult|diff\/MethodResult)\.(asCached|withCached|"<init>")/ { sub(/.*Method /, ""); print jar "\t" cls "\t" $0 }
      /invoke[a-z]+ .*Method achates\/cli\/EvidenceJudge\.run:/ || (cls == "achates.cli.EvidenceJudge" && /invoke[a-z]+ .*\/\/ Method run:\(/) { print jar "\t" cls "\trun-call in " m }
    ' > "$H/calls"
  cat "$H/calls" | sed 's/^/      P33 sees: /'
  expect "the plant's places that set the flag: by P33's listing" 1 "$(grep -c asCached "$H/calls")"
  expect "the same, by the class file's method handles (javap -v)" "REF_invokeVirtual achates/conformance/OpResult.asCached" \
    "$(javap -v -p -cp "$j" achates.cli.Handles13 | grep -oE 'REF_invokeVirtual achates/conformance/OpResult\.asCached' | sort -u)"
  echo "   the install today: method handles to asCached, withCached, either constructor or EvidenceJudge.run, over the 20 jars:"
  n=0; for jj in "$L"/*.jar; do unzip -l "$jj" 2>/dev/null | grep -q ' achates/' || continue
    cl=$(unzip -Z1 "$jj" | grep '^achates/.*\.class$' | sed 's/\.class$//; s#/#.#g')
    n=$((n + $(javap -v -p -cp "$jj" $cl 2>/dev/null | grep -cE 'REF_[a-zA-Z]+ achates/(conformance/OpResult|diff/MethodResult)\.(asCached|withCached|"<init>")|REF_[a-zA-Z]+ achates/cli/EvidenceJudge\.run:')))
  done
  expect "      none" 0 "$n" ;;
r11)
  echo "== r11: P27 to P30 as docs/notes/m5-mutdeep-f2-r11/README.md gives them (probes11r.sh), and P30 again at the merge base"
  bash "$here/probes11r.sh" "$S/r11" p27 p28 p29 > "$S/r11.out" 2>&1; x=$?
  sed 's/^/   /' "$S/r11.out" | grep -vE '^   # '
  expect "probes11r.sh p27 p28 p29 exit" 0 "$x"
  N=$CO/docs/notes/m5-mutdeep-f2-r11; mkdir -p "$S/p30"
  TMPDIR=$S/p30 bash "$N/p30.sh" > "$S/p30-main.out" 2>&1; x=$?
  expect "P30 as the README gives it (main's CLI sources against this branch's install): exit, javac errors" "1 4" \
    "$x $(grep -m1 -oE '^[0-9]+ errors' "$S/p30-main.out" | cut -d' ' -f1)"
  echo "   the first: $(grep -m1 -oE 'PipelineFailures.java:[0-9]+: error: [a-z ]+' "$S/p30-main.out") ($(grep -m1 -oE 'symbol: +method [a-z]+\(\)' "$S/p30-main.out" | tr -s ' '))"
  mb=$(git merge-base main HEAD)
  sed "s/for w in main HEAD; do/for w in $mb HEAD; do/; s#\"\$t/main/lib\"#\"\$t/$mb/lib\"#" "$N/p30.sh" > "$S/p30mb.sh"
  TMPDIR=$S/p30 bash "$S/p30mb.sh" > "$S/p30-mb.out" 2>&1; x=$?; echo "p30 exit $x" >> "$S/p30-mb.out"   # as probes11r.sh records it
  expect "P30 with main read as the merge base ($(git log -1 --format=%h "$mb")): exit; its record, line for line" "0 same" \
    "$x $(cmp -s "$N/p30.out" "$S/p30-mb.out" && echo same || echo differs)" ;;
*) echo "unknown section $sec"; exit 2 ;;
esac; done
echo "probes13r: $bad BAD"
exit $((bad > 0))
