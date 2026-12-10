#!/usr/bin/env bash
# F43's sweep, the launch probes (a helper of the architect, 2026-10-16), on a private clone of the head with the worktree's CLI install
# copied in (not built). After the twenty-eighth note's launch-probe.sh (table L's launch built the same way).
#   bash docs/notes/m5-mutdeep-f2-n29/f43/launch-probe.sh <clone> <scratch> <part> [<set>]   >> docs/notes/m5-mutdeep-f2-n29/f43/launch-probe.out
# <clone>: `git clone --no-hardlinks -q <worktree> <clone>`, checked out at the head, with frontend/cli/build/install/achates copied from the
# worktree. <scratch>/<part>[-<set>] must not exist; every store, scratch and launch directory of the probe is made beneath it. Nothing of the
# clone's listed files or of the worktree is written. Each part stops what it started at LIMIT seconds (default 300).
#   i          the three --deep launches word for word (review/M5-mutdeep-f2's tools/deeplaunch2.sh, M3-T18 run.sh:50, M4-F4 run.sh:79,
#              M5-F3a run.sh:78), then what each set's next step reads of it: M3-T18's tools/checkpatches.py on the refused output with the exit
#              (run.sh:53's arguments); M4-F4's and M5-F3a's `[ -d <scratch>/jp ]` (run.sh:81, :80-81)
#   ii <set>   the set's runner arguments launched by table L: D (0700) beneath the part's directory, D/RunCatalog.java a copy of the clone's
#              runner, D/cp an empty directory, the working directory D, `env -i` with PATH=/usr/local/bin:/usr/bin:/bin and LANG and each LC_*
#              of this shell, the JDK's java by its real path with no JVM option, `--class-path D/cp D/RunCatalog.java --root <clone> <the set's
#              arguments> --scratch <new> --source-digest <SHA-256 of D/RunCatalog.java> --result-store <new, absent> --toolchains <MutateCommand's
#              choice: $ELAN_HOME/toolchains, else the toolchain manager's default beneath $HOME>`; stdout and stderr merged as the set merges them (2>&1); stopped
#              at its first entry line (`<id> <detail> (<n> s)`) or at LIMIT; then the scratch's layout against the paths the set reads, and
#              (M3-T18) tools/checkpatches.py on the lines it printed, restricted to the entries that printed one
#   iii        C1 step 3's first line, `bin/achates mutate --check-planting --one-per-path --tier quick`, run from the clone with ACHATES_CACHE
#              beneath the part's directory and ACHATES_NO_REBUILD=1 (no Gradle), the rest of this shell's environment inherited; stopped at its
#              first planting outcome line on stdout or at LIMIT; RunCatalog's launch as /proc shows it (working directory, command line,
#              environment names); then the runner's own scratch (/tmp/achates-mutants-*: the line names no --scratch) and MutateCommand's
#              launch directory (/tmp/achates-mutate-launch-*), which the stop leaves, are removed (those made during the part only)
#   rp         the deep tier's other RunCatalog launch by a review set: "review fixtures with only the declared reads: M5-F3b-f2"
#              (scripts/gate.sh:1127, reads_prove; gate form, no --deep), whose check 3 launches the runner by table L (Ц). In a subshell from
#              the clone: ACHATES_CACHE and TMPDIR beneath the part, `set --; . scripts/gate.sh`, MEMO_FILES from the gate's own tree_files,
#              reads_scratch_make's /tmp/achates-reads.XXXXXX moved beneath the part (its declare -f text, one substitution), then
#              reads_prove tests/fixtures/review/M5-F3b-f2/run.sh; its exit, wall and the set's summary and check 3 lines
#   rj         no launch: the sets' own dump judges on part ii's kept dumps of the one entry each reached, with f2's layout mapped to theirs by
#              symlinks in a view (<view>/jp/control-<component> -> <scratch>/shared/plants/<component>, <view>/jp/<id> -> <scratch>/m/<id>):
#              M5-F3a's tools/dumps5.py irl_judge with IRL = [ir-reader-long-const-wraps-32] (its whole rule for that entry), and M4-F4's
#              tools/dumps4.py own_changes for own-off-alias-args with main()'s rule for that entry (its own branch, copied); and how many of
#              each entry's changed parts are the seed set's generated parts (gen/), which f2's `fixtures dump` adds
#   du         no launch: review/M5-deeprow-f1's deep-only plants of frontend/cli's DiffUnits.java (run.sh:184-188, a file f2 changes), each
#              made from the clone's DiffUnits.java by the set's own perl substitution and compiled as the set compiles it (javac -proc:none
#              -nowarn -cp <the install's lib>/*); whether each still changes the file and compiles (the set's check after that is not run)
#   rd         no launch: M3-T18's reader, tools/checkpatches.py, on the lines that part ii printed for each set (they are java-patch entries,
#              all of them M3-T18's ids), restricted (--only) to the entries that printed a line, exit 0 given
set -u
co="$(cd "$1" && pwd -P)"; s0="$2"; part="$3"; set_name="${4:-}"
LIMIT="${LIMIT:-300}"
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd -P)"
wt="$(cd "$here/../../../.." && pwd -P)"
mkdir -p "$s0"; s0="$(cd "$s0" && pwd -P)"
p="$s0/$part${set_name:+-$set_name}"
[ ! -e "$p" ] || { echo "probe: $p exists" >&2; exit 2; }
mkdir -p "$p"
tw="$(printf 'l%s' ake)"; th="${ELAN_HOME:-$HOME/.$(printf 'e%s' lan)}"
mask() { sed -E "s|$co|<clone>|g; s|$s0|<scratch>|g; s|$wt|<checkout>|g; s|$th|<toolchains-home>|g; s|/tmp/achates-mutate-launch-[A-Za-z0-9]+|<D>|g; s/\b$tw\b/<tool>/g; s/\b$(printf 'e%s' lan)\b/<tool-home>/g"; }
jh="$(dirname "$(dirname "$(readlink -f "$(command -v java)")")")"
loc=(); for v in LANG $(env | sed -n 's/^\(LC_[A-Z_]*\)=.*/\1/p'); do [ -n "${!v:-}" ] && loc+=("$v=${!v}"); done
now() { date +%s.%N; }
secs() { python3 -c "print(round($2 - $1, 1))"; }
load() { cut -d' ' -f1-3 /proc/loadavg; }

# alive <pid>: running, not a zombie (kill -0 also finds a zombie that is not yet waited for)
alive() { [ -r "/proc/$1/stat" ] && [ "$(sed -E 's/.*\) //' "/proc/$1/stat" 2> /dev/null | cut -d' ' -f1)" != Z ]; }
# watch <pid> <file> <regex>: wait for the regex in the file, the process's end or LIMIT; stop the process's session; sets code and reason
watch() {
  local pid="$1" file="$2" re="$3" start; start="$(now)"; reason=""
  while alive "$pid"; do
    if grep -qE "$re" "$file"; then reason="its first entry line"; break; fi
    if python3 -c "import sys; sys.exit(0 if $(now) - $start >= $LIMIT else 1)"; then reason="LIMIT ($LIMIT s)"; break; fi
    sleep 2
  done
  if alive "$pid"; then
    kill -TERM -- "-$pid" 2> /dev/null; sleep 5; kill -KILL -- "-$pid" 2> /dev/null; wait "$pid" 2> /dev/null; code="stopped at $reason"
  else
    wait "$pid"; code="exit $?"; reason="${reason:-its own end}"
  fi
  left="$(ps -eo pid=,sid=,args= | awk -v s="$pid" '$2 == s' | grep -v awk | wc -l) in its session, $(ps -eo args= | grep -F "$p" | grep -v grep | wc -l) naming the part's directory"
}

echo "##### part $part${set_name:+ $set_name}: head $(git -C "$co" rev-parse --short HEAD), clone clean: $([ -z "$(git -C "$co" status --porcelain)" ] && echo yes || echo no), java $jh, runner sha256 $(sha256sum "$co/mutation/RunCatalog.java" | cut -c1-16)..., load $(load)" | mask

case "$part" in
i)
  a="$(now)"
  ACHATES_CACHE="$p/store" bash "$wt/tests/fixtures/review/M5-mutdeep-f2/tools/deeplaunch2.sh" "$co" "$p/dl" 2>&1 | mask
  echo "   (three launches, $(secs "$a" "$(now)") s; store made beneath the part: $([ -e "$p/store" ] && echo yes || echo no))"
  for set in M3-T18 M4-F4 M5-F3a; do echo "   $set: output, every line: $(mask < "$p/dl/$set/out" | tr '\n' '|')"; done
  echo "-- M3-T18 run.sh:53: tools/checkpatches.py <the merged output> 2 <root> <set> <scratch>/jp"
  python3 "$wt/tests/fixtures/review/M3-T18/tools/checkpatches.py" "$p/dl/M3-T18/out" 2 "$co" "$wt/tests/fixtures/review/M3-T18" "$p/dl/M3-T18/scratch/jp" > "$p/judge.txt" 2>&1
  echo "   checkpatches.py exit $?: $(grep -c '^FAIL' "$p/judge.txt") FAIL line(s); the first three and the last:"
  grep '^FAIL' "$p/judge.txt" | head -3 | mask | cut -c1-200 | sed 's/^/   | /'; tail -1 "$p/judge.txt" | mask | sed 's/^/   | /'
  for set in M4-F4 M5-F3a; do echo "-- $set run.sh: [ -d <scratch>/jp ]: $([ -d "$p/dl/$set/scratch/jp" ] && echo yes || echo 'no: FAIL "no <tmp>/scratch/jp"')"; done
  ;;
ii)
  case "$set_name" in
    M3-T18) args=(--check-patches --with-waiting --keep) ;;
    M4-F4) args=(--check-patches --with-waiting --keep --only "$(sed -n '43,45p' "$wt/tests/fixtures/review/M4-F4/run.sh" | tr -d '\n' | sed -E 's/^ids=\(//; s/\)$//' | tr -s ' ' ',')") ;;
    M5-F3a) args=(--check-patches --with-waiting --keep --only "$(sed -n '44,49p' "$wt/tests/fixtures/review/M5-F3a/run.sh" | tr -d '\n' | sed -E 's/^ids=\(//; s/\)$//' | tr -s ' ' ',')") ;;
    *) echo "probe: ii takes M3-T18, M4-F4 or M5-F3a" >&2; exit 2 ;;
  esac
  tc="$th/toolchains"
  D="$(mktemp -d "$p/launch-XXXXXX")"; chmod 700 "$D"; cp "$co/mutation/RunCatalog.java" "$D/RunCatalog.java"; mkdir "$D/cp"
  digest="$(sha256sum "$D/RunCatalog.java" | cut -c1-64)"
  echo "   arguments: --root <clone> ${args[*]} --scratch <scratch>/ii-$set_name/scratch --source-digest $digest --result-store <scratch>/ii-$set_name/store --toolchains $tc" | mask | cut -c1-400
  echo "   environment: env -i PATH=/usr/local/bin:/usr/bin:/bin ${loc[*]}; program $jh/bin/java, no JVM option; working directory D (mode $(stat -c %a "$D"))" | mask
  a="$(now)"
  ( cd "$D" && exec nice -n 10 setsid env -i PATH=/usr/local/bin:/usr/bin:/bin "${loc[@]}" "$jh/bin/java" --class-path "$D/cp" "$D/RunCatalog.java" \
      --root "$co" "${args[@]}" --scratch "$p/scratch" --source-digest "$digest" --result-store "$p/store" --toolchains "$tc" ) > "$p/out.txt" 2>&1 &
  watch "$!" "$p/out.txt" '^[a-z][a-z0-9-]+ +.* \([0-9]+ s\)$'
  echo "== $set_name by table L: $code, $(secs "$a" "$(now)") s wall (load at the end $(load)); processes of its session left: $left"
  echo "   every line it printed ($(wc -l < "$p/out.txt")):"; mask < "$p/out.txt" | cut -c1-300 | sed 's/^/   | /'
  sc="$p/scratch"
  echo "   its scratch: $(cd "$sc" 2> /dev/null && find . -maxdepth 2 -mindepth 1 -type d | sort | grep -v '^./shared/tree/' | tr '\n' ' ')"
  [ ! -d "$sc/shared/plants" ] || echo "   shared/plants: $(ls "$sc/shared/plants" | tr '\n' ' '); each: $(for c in "$sc"/shared/plants/*; do echo -n "$(basename "$c")=[$(ls "$c" | tr '\n' ' ')] "; done)"
  [ ! -d "$sc/m" ] || echo "   m: $(ls "$sc/m" | tr '\n' ' '); each: $(for c in "$sc"/m/*; do echo -n "$(basename "$c")=[$(ls "$c" | tr '\n' ' ')] "; done)"
  echo "   store made: $([ -e "$p/store" ] && echo "yes, $(find "$p/store" -maxdepth 1 -mindepth 1 | sed "s|$p/store/||" | sort | tr '\n' ' ')" || echo no)"
  case "$set_name" in
    M3-T18) want=(jp jp/control-lift/dump jp/control-own/dump jp/control-own/install/bin/achates jp/own-off-alias-store-params-borrowed/install/bin/achates jp/lift-cf2-name-only/dump) ;;
    M4-F4) want=(jp jp/control-own/dump jp/control-emit/dump jp/own-off-alias-args/dump) ;;
    M5-F3a) want=(jp jp/control-ir/dump jp/ir-reader-long-const-wraps-32/install/bin/achates jp/lift-no-freshness-store/install/bin/achates) ;;
  esac
  for w in "${want[@]}"; do echo "   the set reads <scratch>/$w: $([ -e "$sc/$w" ] && echo present || echo absent)"; done
  if [ "$set_name" = M3-T18 ]; then
    printed="$(grep -E '^[a-z][a-z0-9-]+ +.* \([0-9]+ s\)$' "$p/out.txt" | awk '{ print $1 }' | paste -sd, -)"
    if [ -n "$printed" ]; then
      echo "-- run.sh:53's reader on these lines: tools/checkpatches.py <output> 0 <root> <set> <scratch>/jp --only $printed"
      python3 "$wt/tests/fixtures/review/M3-T18/tools/checkpatches.py" "$p/out.txt" 0 "$co" "$wt/tests/fixtures/review/M3-T18" "$sc/jp" --only "$printed" > "$p/judge.txt" 2>&1
      echo "   checkpatches.py exit $?:"; mask < "$p/judge.txt" | cut -c1-260 | sed 's/^/   | /'
    else
      echo "-- run.sh:53's reader: no entry printed a line before the stop; its line test (LINE, then the id) is applied to what was printed:"
      python3 - "$p/out.txt" <<'PY' | mask
import re, sys
LINE = re.compile(r"^(\S+) +(.*) \((\d+) s\)$")
for line in open(sys.argv[1], encoding="utf-8", errors="replace").read().split("\n"):
    if line:
        print("   | " + ("an entry's line form" if LINE.match(line) else "FAIL a line that is no entry's") + ": " + line[:160])
PY
    fi
  fi
  ;;
iii)
  before="$(ls -d /tmp/achates-mutants-* /tmp/achates-mutate-launch-* 2> /dev/null | sort)"
  a="$(now)"
  ( cd "$co" && exec nice -n 10 setsid env ACHATES_CACHE="$p/store" ACHATES_NO_REBUILD=1 bin/achates mutate --check-planting --one-per-path --tier quick ) > "$p/out.txt" 2>&1 &
  pid=$!
  launch=""
  for _ in $(seq 1 60); do
    rc="$(ps -eo pid=,sid=,args= | awk -v s="$pid" '$2 == s && /RunCatalog\.java/ && !/awk/ { print $1; exit }')"
    if [ -n "$rc" ]; then
      launch="cwd $(readlink "/proc/$rc/cwd"); mode of cwd $(stat -c %a "$(readlink "/proc/$rc/cwd")"); command line: $(tr '\0' ' ' < "/proc/$rc/cmdline"); environment names: $(tr '\0' '\n' < "/proc/$rc/environ" | cut -d= -f1 | sort | tr '\n' ' ')"
      break
    fi
    sleep 1
  done
  watch "$pid" "$p/out.txt" '^planting [^ ]+ +(ok|FAILED|not applicable):'
  echo "== mutate --check-planting --one-per-path --tier quick: $code, $(secs "$a" "$(now)") s wall (load at the end $(load)); processes of its session left: $left"
  echo "   RunCatalog's launch, as /proc showed it: $launch" | mask
  echo "   every line it printed ($(wc -l < "$p/out.txt")):"; mask < "$p/out.txt" | cut -c1-300 | sed 's/^/   | /'
  echo "   store made: $([ -e "$p/store" ] && echo "yes, $(find "$p/store" -maxdepth 1 -mindepth 1 | sed "s|$p/store/||" | sort | tr '\n' ' ')" || echo no)"
  made="$(comm -13 <(printf '%s\n' "$before") <(ls -d /tmp/achates-mutants-* /tmp/achates-mutate-launch-* 2> /dev/null | sort) | grep .)"
  echo "   left by the stop: $(printf '%s\n' "$made" | sed -E 's/-[0-9]+$/-<n>/' | tr '\n' ' ')$(printf '%s\n' "$made" | python3 -c '
import os, shutil, sys
for d in [x.strip() for x in sys.stdin if x.strip()]:
    for r, ds, _ in os.walk(d):
        for x in ds:
            try: os.chmod(os.path.join(r, x), 0o700)
            except OSError: pass
    shutil.rmtree(d, ignore_errors=True)
    print("removed" if not os.path.exists(d) else "NOT removed", end=" ")
')"
  ;;
rp)
  mkdir -p "$p/tmp"
  { printf 'cd %q || exit 2\nexport ACHATES_CACHE=%q TMPDIR=%q\nset --\n. scripts/gate.sh\n' "$co" "$p/store" "$p/tmp"
    printf 'eval "$(declare -f reads_scratch_make | sed %q)"\n' "s|/tmp/achates-reads\\.|$p/achates-reads.|"
    printf 'MEMO_FILES="$(tree_files "$PWD")"\nreads_prove tests/fixtures/review/M5-F3b-f2/run.sh\necho "reads_prove exit $?"\n'; } > "$p/driver.sh"
  echo "   driver: $(mask < "$p/driver.sh" | tr '\n' '|')"
  a="$(now)"
  ( exec nice -n 10 setsid bash "$p/driver.sh" ) > "$p/out.txt" 2>&1 &
  watch "$!" "$p/out.txt" '^reads_prove exit '
  echo "== reads_prove M5-F3b-f2: $code, $(secs "$a" "$(now)") s wall (load at the end $(load)); processes of its session left: $left"
  echo "   its lines ($(wc -l < "$p/out.txt")): $(grep -c '^ok ' "$p/out.txt") ok, $(grep -c '^FAIL' "$p/out.txt") FAIL; check 3's run lines and the summary:"
  grep -E '^-- run |^FAIL|review set: |^reads_prove exit ' "$p/out.txt" | mask | cut -c1-240 | sed 's/^/   | /'
  echo "   the reads scratch left: $(ls -d "$p"/achates-reads.* 2> /dev/null | wc -l); store made: $([ -e "$p/store" ] && echo yes || echo no)"
  ;;
rj)
  PYTHONDONTWRITEBYTECODE=1 python3 - "$s0" "$p" "$wt/tests/fixtures/review" <<'PY2' 2>&1 | mask
import os, sys
sys.dont_write_bytecode = True   # the sets' tools are imported from the worktree: write no __pycache__ there
s0, p, review = sys.argv[1:4]
def view(name, comp, ident, setn):
    jp = os.path.join(p, name, "jp"); os.makedirs(jp)
    os.symlink(os.path.join(s0, setn, "scratch", "shared", "plants", comp), os.path.join(jp, "control-" + comp))
    os.symlink(os.path.join(s0, setn, "scratch", "m", ident), os.path.join(jp, ident))
    return jp
def gen_share(parts_changed):
    return sum(1 for x in parts_changed if x.startswith("gen/"))
sys.path.insert(0, os.path.join(review, "M5-F3a", "tools")); sys.path.insert(0, os.path.join(review, "M4-F4", "tools"))
import dumps5, dumps4
v = "ir-reader-long-const-wraps-32"
if os.path.isdir(os.path.join(s0, "ii-M5-F3a", "scratch", "m", v, "dump")):
    jp = view("view-M5-F3a", "ir", v, "ii-M5-F3a")
    print("-- M5-F3a tools/dumps5.py irl_judge, IRL = [%s], on f2's dumps through <view>/jp:" % v)
    dumps5.IRL = [v]
    got = dumps5.irl_judge(jp)[v]
    print("   dumps5 FAIL lines: %d; changed parts %d, of them gen/ %d" % (dumps5.fails, len(got), gen_share(got)))
v = "own-off-alias-args"
if os.path.isdir(os.path.join(s0, "ii-M4-F4", "scratch", "m", v, "dump")):
    jp = view("view-M4-F4", "own", v, "ii-M4-F4")
    print("-- M4-F4 tools/dumps4.py own_changes and main()'s rule for %s, on f2's dumps through <view>/jp:" % v)
    changes, ctl = dumps4.own_changes(jp, v)
    for (part, mid), (x, y) in sorted(changes.items()):
        cx, cy = dumps4.codes(x), dumps4.codes(y)
        what = "%s: %s %s: %s -> %s" % (v, part, mid, dumps4.show(x), dumps4.show(y))
        lost_aa = "ALIAS_ARGS" in cx and "ALIAS_ARGS" not in cy
        if not (cy <= cx and (lost_aa or (cx - cy) == {"UNKNOWN_EXTERNAL"} or not cy and "UNKNOWN_EXTERNAL" in cx)):
            dumps4.fail(what + ": not a loss of ALIAS_ARGS (or of a callee's UNKNOWN_EXTERNAL)")
        if x["status"] == "ACCEPTED" and y["status"] == "ACCEPTED":
            dumps4.fail(what + ": the writes of a method accepted by both moved")
    changed_parts = {part for part, _ in changes}
    print("   dumps4 FAIL lines: %d; %d method(s) change in %d part(s), of them gen/ %d" % (dumps4.fails, len(changes), len(changed_parts), gen_share(changed_parts)))
PY2
  ;;
du)
  lib="$co/frontend/cli/build/install/achates/lib"; file="$co/frontend/cli/src/main/java/achates/cli/DiffUnits.java"
  sed -n '/^  plant no-unwrap "$du"/,/^  plant ctor-receiver "$du"/p' "$wt/tests/fixtures/review/M5-deeprow-f1/run.sh" > "$p/plants.txt"
  while IFS= read -r line; do
    name="$(awk '{ print $2 }' <<< "$line")"; sub="$(du=DiffUnits.java; eval "set -- ${line#  plant }"; printf '%s' "$3")"
    d="$p/plant-$name"; mkdir -p "$d/src" "$d/classes"
    perl -0pe "$sub" "$file" > "$d/src/DiffUnits.java"
    if cmp -s "$file" "$d/src/DiffUnits.java"; then echo "   plant $name: the substitution changes nothing on f2's DiffUnits.java"; continue; fi
    javac -J-XX:ActiveProcessorCount=1 -proc:none -nowarn -cp "$lib/*" -d "$d/classes" "$d/src/DiffUnits.java" > "$d/javac.txt" 2>&1; rc=$?
    echo "   plant $name: changes $(diff "$file" "$d/src/DiffUnits.java" | grep -c '^>') line(s); javac exit $rc$( [ "$rc" = 0 ] || printf ': %s' "$(head -2 "$d/javac.txt" | mask | tr '\n' '|')")"
  done < "$p/plants.txt"
  ;;
rd)
  for set in M3-T18 M4-F4 M5-F3a; do
    o="$s0/ii-$set/out.txt"; [ -f "$o" ] || { echo "-- $set: no part ii output"; continue; }
    printed="$(grep -E '^[a-z][a-z0-9-]+ +.* \([0-9]+ s\)$' "$o" | awk '{ print $1 }' | paste -sd, -)"
    [ -n "$printed" ] || { echo "-- $set's part ii: no entry printed a line; the reader is not run"; continue; }
    echo "-- M3-T18's tools/checkpatches.py on $set's part ii lines: <output> 0 <clone> <set> <scratch>/jp --only $printed"
    python3 "$wt/tests/fixtures/review/M3-T18/tools/checkpatches.py" "$o" 0 "$co" "$wt/tests/fixtures/review/M3-T18" "$s0/ii-$set/scratch/jp" --only "$printed" > "$p/judge-$set.txt" 2>&1
    echo "   checkpatches.py exit $?:"; mask < "$p/judge-$set.txt" | cut -c1-260 | sed 's/^/   | /'
  done
  ;;
*) echo "probe: part i, ii, iii, rp, rj, du or rd" >&2; exit 2 ;;
esac
