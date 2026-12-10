#!/usr/bin/env bash
# Architect's probes P18 to P20 of M5-mutdeep-f2, round 7 (decision "M5-mutdeep-f2, round 7's form"). Not a fixture and not a test: one run,
# in the foreground, in the agent image, on the checkout that holds this file. Its record is probes7.out beside it.
#   P20  every process start and tool call in mutation/RunCatalog.java and MutateCommand, by search (table C is complete by enumeration).
#   P18  every row of table C, once, in exactly its row's environment: `env -i` with the row's variables and nothing else (rows C4 to C11), or
#        from a JVM launched as table L launches RunCatalog (L7.java: rows C1 to C3, C12, C13). Short forms: --version, one fixture, one
#        method, one operation. Where f2's code does not exist yet (the hidden command, --cache-below, evidence's --mutation-rows), the row runs
#        the command that the hidden command starts, or the command without the option, in the same environment.
#   P19  javac's input family I by rule, from the running javac (Keys7.java), in table L's launch.
#   bash docs/notes/m5-mutdeep-f2-r7/probes7.sh <scratch: absent or empty, outside the checkout>
set -u
here=$(cd "$(dirname "$0")" && pwd)
CO=$(cd "$here/../../.." && pwd)
S=${1:?scratch directory}
if [ -e "$S" ] && [ -n "$(ls -A "$S")" ]; then echo "the scratch directory must be absent or empty"; exit 2; fi
mkdir -p "$S" && S=$(cd "$S" && pwd)
case "$S/" in "$CO"/*) echo "the scratch directory must be outside the checkout"; exit 2 ;; esac
bad=0
t0=$(date +%s)

# The sources of table C's values, as MutateCommand and RunCatalog take them.
JH=$(java -XshowSettings:properties -version 2>&1 | sed -n 's/^ *java\.home = //p')      # the CLI's java.home (its start script's JAVA_HOME)
TCS=${ELAN_HOME:-$HOME/.elan}/toolchains                                                 # the toolchains' argument: $ELAN_HOME/toolchains, else ~/.elan/toolchains
TC=$TCS/$(sed 's|/|--|; s|:|---|' "$CO/lean/lean-toolchain")                              # elan's naming of lean/lean-toolchain, without running elan
LOC=(); for v in LANG $(env | sed -n 's/^\(LC_[A-Z_]*\)=.*/\1/p' | sort); do [ -n "${!v+x}" ] && LOC+=("$v=${!v}"); done   # the CLI's locale
EL=(PATH=/usr/local/bin:/usr/bin:/bin "${LOC[@]}")                                        # table L's environment
echo "checkout $CO at $(git -C "$CO" rev-parse --short HEAD); scratch $S; java.home $JH; toolchain $TC; locale ${LOC[*]}"
echo "load $(cut -d' ' -f1-3 /proc/loadavg); $(nproc) cores"

mkown() {   # an owner's directories of MC5 (d): home, caches, config, temporary, and an empty read-only ELAN_HOME
  mkdir -p "$1/env/home" "$1/env/cache" "$1/env/config" "$1/env/tmp" "$1/env/elan" "$1/store" && chmod 555 "$1/env/elan"
}
ED() {      # MC5 (d)'s environment for owner $1 with store $2, and nothing else
  local o=$1 store=$2; shift 2
  env -i PATH="$TC/bin:$JH/bin:/usr/local/bin:/usr/bin:/bin" JAVA_HOME="$JH" ELAN_HOME="$o/env/elan" HOME="$o/env/home" \
    XDG_CACHE_HOME="$o/env/cache" XDG_CONFIG_HOME="$o/env/config" TMPDIR="$o/env/tmp" GIT_CEILING_DIRECTORIES="$o" \
    ACHATES_CACHE="$store" ACHATES_NO_REBUILD=1 "${LOC[@]}" "$@"
}
row() {     # row <id> <expected exit> <cwd> <label of the environment> <words of the environment> <command...>: runs it once, prints the line, the exit, the tail
  local id=$1 want=$2 cwd=$3 envl=$4 skip=$5; shift 5
  local log; log=$S/log/$id.$(date +%s%N); mkdir -p "$S/log"
  local s; s=$(date +%s%N)
  (cd "$cwd" && "$@") > "$log" 2>&1
  local rc=$?
  local ms=$(( ($(date +%s%N) - s) / 1000000 ))
  local verdict=ok; [ "$rc" = "$want" ] || { verdict=BAD; bad=$((bad + 1)); }
  echo "$id $verdict exit $rc (expected $want), ${ms} ms: (cd ${cwd#"$S"/} && $envl ${*:$((skip + 1))})" | sed "s|$S/|<S>/|g; s|$CO|<checkout>|g"
  tail -n 3 "$log" | cut -c1-220 | sed "s|$S/|<S>/|g; s|$CO|<checkout>|g; s|^|     |"
}

echo "== P20: every process start and tool call (the search behind table C)"
grep -n 'ProcessBuilder\|Runtime\.getRuntime\|\.exec(\|ToolProvider\|spi\.ToolProvider\|getSystemJavaCompiler\|getSystemDocumentationTool' \
  "$CO/mutation/RunCatalog.java" "$CO/frontend/cli/src/main/java/achates/cli/MutateCommand.java" | sed "s|$CO/||" | cut -c1-160
echo "calls of RunCatalog.run:"
grep -n '[^A-Za-z.]run([a-z][A-Za-z.()"/]*, *\(List\|cmd\|targets\)' "$CO/mutation/RunCatalog.java" | sed 's/^\([0-9]*\):.*run(\([^,]*\), *\(.\{0,90\}\).*/  \1  cwd \2  \3/'

echo "== the probe's snapshot and roots (made by cp and chmod here; in f2 by the copy rule of MC5 (a) and (b))"
mkdir -p "$S/shared/tree" "$S/shared/fixtures"
(cd "$CO" && env -i "${EL[@]}" git ls-files -z -co --exclude-standard > "$S/list") && (cd "$CO" && xargs -0 -a "$S/list" cp -P --parents -t "$S/shared/tree")
cp -a "$CO/frontend/cli/build/install/achates" "$S/shared/cli"
chmod -R a-w "$S/shared/tree" "$S/shared/cli"
C=$S/control; R=$C/root; mkown "$C"; mkdir -p "$R/build"
cp -r "$S/shared/tree/lean" "$R/lean" && chmod -R u+w "$R/lean"
for n in $(ls -A "$S/shared/tree"); do [ "$n" = lean ] || ln -s "$S/shared/tree/$n" "$R/$n"; done
M=$S/m/lift-icmp-operands-swapped; mkown "$M"; mkdir -p "$M/plant/tree/frontend/lift/src/main"
cp -r "$S/shared/tree/frontend/lift/src/main/java" "$M/plant/tree/frontend/lift/src/main/java" && chmod -R u+w "$M/plant/tree"
cp -r "$S/shared/cli" "$M/plant/cli" && chmod -R u+w "$M/plant/cli"
Q=$S/m/equiv-check; mkown "$Q"
printf 'import AchatesExec\ntheorem probe7 : True := trivial\n#print axioms probe7\n' > "$Q/Check.lean"
echo "listed $(tr -cd '\0' < "$S/list" | wc -c) paths; made in $(( $(date +%s) - t0 )) s"
FX=tests/fixtures/java/spec/StaticTableByte.java
METHOD='spec.StaticTableByte#at(I)I'

echo "== P18: table C, rows C1 to C3, C12 and C13, from a JVM launched as table L launches RunCatalog (L7.java)"
D=$S/D; mkdir -m 700 "$D" "$D/cp" && cp "$here/L7.java" "$here/Keys7.java" "$D/"
row C1 0 "$D" "env -i ${EL[*]}" $((2 + ${#EL[@]})) env -i "${EL[@]}" "$JH/bin/java" --class-path "$D/cp" "$D/L7.java" "$CO"
sed -n '/^C[0-9]* \|^   /p' "$S"/log/C1.* | sed "s|$S/|<S>/|g; s|$CO|<checkout>|g; s|^|  |"

echo "== P18: table C, rows C4 to C11, each with env -i and its row's variables (E_D(o, store) is MC5 (d)'s for owner o)"
echo "-- before round 7, phase A's first command ran the checkout's launcher in table L's environment (F15); that row is gone:"
row C4-r6 1 "$CO" "env -i ${EL[*]}" $((2 + ${#EL[@]})) env -i "${EL[@]}" "$CO/bin/achates" --version
row C4 0 "$R" "E_D(control, store)" 3 ED "$C" "$C/store" "$S/shared/cli/bin/achates" --version
row C5 0 "$S/shared/tree/lean" "E_D(control, store)" 3 ED "$C" "$C/store" "$TC/bin/lake" --version
row C6 0 "$R" "E_D(control, store)" 3 ED "$C" "$C/store" "$S/shared/cli/bin/achates" fixtures build --out "$S/shared/fixtures" "$FX"
chmod -R a-w "$S/shared/fixtures"
row C7 0 "$R/lean" "E_D(control, store)" 3 ED "$C" "$C/store" lake build AchatesExec conformance
row C7 0 "$R/lean" "E_D(control, store)" 3 ED "$C" "$C/store" lake build AchatesProof.Array
row C8 0 "$R/lean" "E_D(m/equiv-check, store)" 3 ED "$Q" "$Q/store" lake env lean "$Q/Check.lean"
row C9 0 "$R" "E_D(control, store)" 3 ED "$C" "$C/store" "$S/shared/cli/bin/achates" conformance --cases "$S/shared/tree/conformance/cases" --ops ishl --profile smoke --jobs 1 --mutation-rows
row C9 0 "$R" "E_D(control, store)" 3 ED "$C" "$C/store" "$S/shared/cli/bin/achates" diff --method "$METHOD" --profile smoke --built "$S/shared/fixtures" --jobs 1 --mutation-rows "$FX"
row C9 0 "$R" "E_D(control, store)" 3 ED "$C" "$C/store" "$S/shared/cli/bin/achates" evidence --profile smoke --built "$S/shared/fixtures" "$FX"
row C10 0 "$R" "E_D(control, store)" 3 ED "$C" "$C/store" "$S/shared/cli/bin/achates" fixtures dump --built "$S/shared/fixtures" --out "$C/dump" "$FX"
row C11 0 "$M/plant/tree" "E_D(m/<id>, store)" 3 ED "$M" "$M/store" git apply -p1 --whitespace=nowarn "$S/shared/tree/mutation/patches/lift-icmp-operands-swapped.patch"
changed=$(cd "$S/shared/tree" && diff -rq frontend/lift/src/main/java "$M/plant/tree/frontend/lift/src/main/java" | sed "s|$M/plant/tree/||; s|^Files \([^ ]*\) and .*|\1|")
named=$(sed -n 's|^diff --git a/\([^ ]*\) b/.*|\1|p' "$S/shared/tree/mutation/patches/lift-icmp-operands-swapped.patch")
echo "     the plant differs in: $changed; the patch names: $named"; [ "$changed" = "$named" ] || { echo "C11 BAD: the effect is not the patch's"; bad=$((bad + 1)); }
row C9 0 "$R" "E_D(m/<id>, store)" 3 ED "$M" "$M/store" "$M/plant/cli/bin/achates" --version
row C9 0 "$R" "E_D(m/<id>, store)" 3 ED "$M" "$M/store" "$M/plant/cli/bin/achates" diff --method "$METHOD" --profile smoke --built "$S/shared/fixtures" --jobs 1 --mutation-rows --stop-at-first-mismatch "$FX"
for o in "$C" "$M" "$Q"; do
  echo "     after the rows, $(basename "$o")'s private home, caches, config, temporary and ELAN_HOME hold: $(find "$o/env" -mindepth 2 -maxdepth 3 | sed "s|$o/env/||" | head -8 | tr '\n' ' ')"
done

echo "== P19: javac's input family I by rule, in table L's launch (Keys7.java)"
row P19 0 "$D" "env -i ${EL[*]}" $((2 + ${#EL[@]})) env -i "${EL[@]}" "$JH/bin/java" --class-path "$D/cp" "$D/Keys7.java"
sed -n '1,4p' "$S"/log/P19.* | sed 's/^/  /'
sed -n '5,$p' "$S"/log/P19.* | sed 's/^  //' | tr '\n' ' ' | fold -w 200 | sed 's/^/  I: /'
echo

echo "== $bad row(s) BAD; $(( $(date +%s) - t0 )) s; load $(cut -d' ' -f1-3 /proc/loadavg)"
[ "$bad" = 0 ]
