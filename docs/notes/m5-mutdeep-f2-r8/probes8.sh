#!/usr/bin/env bash
# Architect's probes P21 and P22 of M5-mutdeep-f2, round 8 (decision "M5-mutdeep-f2, round 8's form"). Not a fixture and not a test: one run,
# in the foreground, in the agent image, on the checkout that holds this file. Its record is probes8.out beside it.
#   P21  table C against the classes: round 7's search (P20) again, its listing compared with round 7's record; the variable names that
#        RunCatalog's source gives a command today, each against the names of E_L, E_D and E_G (the self-test's rule, item 2 (e));
#        table C's rows each with exactly one class per command, and every class named by a row.
#   P22  row C13 once in its final environment: the self-test's git (init, add, commit) in E_G, exactly, by env -i, each exit, and the
#        config files git reads there; then L7.java (round 7) in table L's launch, which runs C13's git in E_G, its javac and f6's
#        launcher check in E_L (with C1 to C3 and C12).
#   bash docs/notes/m5-mutdeep-f2-r8/probes8.sh <scratch: absent or empty, outside the checkout>
set -u
here=$(cd "$(dirname "$0")" && pwd)
CO=$(cd "$here/../../.." && pwd)
S=${1:?scratch directory}
if [ -e "$S" ] && [ -n "$(ls -A "$S")" ]; then echo "the scratch directory must be absent or empty"; exit 2; fi
mkdir -p "$S" && S=$(cd "$S" && pwd)
case "$S/" in "$CO"/*) echo "the scratch directory must be outside the checkout"; exit 2 ;; esac
bad=0; t0=$(date +%s)
JH=$(java -XshowSettings:properties -version 2>&1 | sed -n 's/^ *java\.home = //p')
LOC=(); for v in LANG $(env | sed -n 's/^\(LC_[A-Z_]*\)=.*/\1/p' | sort); do [ -n "${!v+x}" ] && LOC+=("$v=${!v}"); done
EL=(PATH=/usr/local/bin:/usr/bin:/bin "${LOC[@]}")                                  # E_L, table L's
EG=("${EL[@]}" GIT_CONFIG_NOSYSTEM=1 GIT_CONFIG_GLOBAL=/dev/null)                   # E_G, round 8: E_L and the two git variables
mask() { sed "s|$S/|<S>/|g; s|$CO|<checkout>|g; s|$JH|<jh>|g"; }
echo "checkout <checkout> at $(git -C "$CO" rev-parse --short HEAD); locale ${LOC[*]}; load $(cut -d' ' -f1-3 /proc/loadavg); $(nproc) cores"

echo "== P21: round 7's search (P20) again"
{ grep -n 'ProcessBuilder\|Runtime\.getRuntime\|\.exec(\|ToolProvider\|spi\.ToolProvider\|getSystemJavaCompiler\|getSystemDocumentationTool' \
    "$CO/mutation/RunCatalog.java" "$CO/frontend/cli/src/main/java/achates/cli/MutateCommand.java" | sed "s|$CO/||" | cut -c1-160
  echo "calls of RunCatalog.run:"
  grep -n '[^A-Za-z.]run([a-z][A-Za-z.()"/]*, *\(List\|cmd\|targets\)' "$CO/mutation/RunCatalog.java" | sed 's/^\([0-9]*\):.*run(\([^,]*\), *\(.\{0,90\}\).*/  \1  cwd \2  \3/'
} > "$S/p20.txt"
sed -n '/^== P20/,/^== the probe/p' "$here/../m5-mutdeep-f2-r7/probes7.out" | sed '1d;$d' > "$S/p20-r7.txt"
if cmp -s "$S/p20.txt" "$S/p20-r7.txt"; then echo "   identical to round 7's record: $(grep -c . "$S/p20.txt") lines, $(grep -c '^  [0-9]' "$S/p20.txt") calls of run"
else echo "   BAD: differs from round 7's record"; diff "$S/p20-r7.txt" "$S/p20.txt" | head -20; bad=$((bad + 1)); fi

echo "== P21: the variable names RunCatalog's source gives a command today, against the classes' names"
N_L=" PATH LANG "
N_D=" PATH JAVA_HOME ELAN_HOME HOME XDG_CACHE_HOME XDG_CONFIG_HOME TMPDIR GIT_CEILING_DIRECTORIES ACHATES_CACHE ACHATES_NO_REBUILD LANG "
N_G=" PATH LANG GIT_CONFIG_NOSYSTEM GIT_CONFIG_GLOBAL "
grep -o 'Map\.of("[A-Z_][A-Z0-9_]*", "[^"]*"\(, "[A-Z_][A-Z0-9_]*", "[^"]*"\)*)' "$CO/mutation/RunCatalog.java" | grep -o '"[A-Z_][A-Z0-9_]*"' | tr -d '"' | sort -u > "$S/names.txt"
while read -r v; do
  in=""; for c in L D G; do eval "n=\$N_$c"; case "$n" in *" $v "*) in="$in E_$c" ;; esac; case "$v" in LC_*) in="$in E_$c" ;; esac; done
  if [ -n "$in" ]; then echo "   $v: listed by$in"; else echo "   BAD $v: listed by no class"; bad=$((bad + 1)); fi
done < "$S/names.txt"

echo "== P21: table C's rows, each command with exactly one class, and every class named by a row"
cat > "$S/tableC.txt" <<'ROWS'
C1 the launch E_L
C2 git ls-files E_L
C3 git rev-parse E_L
C4 shared/cli --version E_D
C5 the toolchain's --version E_D
C6 fixtures build E_D
C7 the hidden build E_D
C8 the hidden check E_D
C9 conformance/diff/evidence E_D
C10 fixtures dump E_D
C11 git apply E_D
C12 plant's javac in-JVM:E_L
C13 git init/add/commit E_G
C13 the self-test's javac in-JVM:E_L
C13 f6's launcher check E_L
C13 f2's stand-ins row's
ROWS
awk '{print $NF}' "$S/tableC.txt" | sort | uniq -c | sed 's/^/   /'
for c in E_L E_D E_G; do grep -q " \(in-JVM:\)\?$c\$" "$S/tableC.txt" || { echo "   BAD: $c named by no row"; bad=$((bad + 1)); }; done
bogus=$(awk '{print $NF}' "$S/tableC.txt" | grep -v '^\(in-JVM:\)\?E_[LDG]$\|^row'"'"'s$' || true)
[ -z "$bogus" ] && echo "   every command's environment is E_L, E_D or E_G (a stand-in runs in its row's); each class is named" || { echo "   BAD: $bogus"; bad=$((bad + 1)); }

echo "== P22: row C13's git in E_G exactly (env -i), in a temporary directory of its own"
T=$S/selftest-git; mkdir -p "$T"; printf '**Milestone:** M5\n' > "$T/STATUS.md"
for c in "init -q --template=" "add -- STATUS.md" "-c user.name=Key -c user.email=key@example.invalid -c commit.gpgsign=false commit -qm inputs"; do
  # shellcheck disable=SC2086
  (cd "$T" && env -i "${EG[@]}" git $c > "$S/git.out" 2>&1); rc=$?
  echo "   (cd <S>/selftest-git && env -i ${EG[*]} git $c): exit $rc $(head -c 160 "$S/git.out" | tr '\n' ' ')"
  [ "$rc" = 0 ] || bad=$((bad + 1))
done
echo "   the config files git reads in E_G: [$(cd "$T" && env -i "${EG[@]}" git config --list --show-origin 2>&1 | cut -f1 | sort -u | mask | tr '\n' ' ')]"
echo "   /etc/gitconfig in this image: $([ -e /etc/gitconfig ] && echo present || echo absent); E_G reads no system or global file whether or not it is"

echo "== P22: L7.java (round 7) in table L's launch: C13's git in E_G (its gitEnv is E_L and the two variables), its javac, f6's launcher check"
D=$S/D; mkdir -m 700 "$D" "$D/cp" && cp "$here/../m5-mutdeep-f2-r7/L7.java" "$D/"
(cd "$D" && env -i "${EL[@]}" "$JH/bin/java" --class-path "$D/cp" "$D/L7.java" "$CO") > "$S/L7.out" 2>&1; rc=$?
grep '^C1[23] \|^C1 \|^C2 \|^C3 ' "$S/L7.out" | mask | cut -c1-200 | sed 's/^/   /'
echo "   L7.java: exit $rc (expected 0)"; [ "$rc" = 0 ] || bad=$((bad + 1))

echo "== $bad BAD; $(( $(date +%s) - t0 )) s; load $(cut -d' ' -f1-3 /proc/loadavg)"
[ "$bad" = 0 ]
