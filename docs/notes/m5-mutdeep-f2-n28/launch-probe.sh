#!/usr/bin/env bash
# The twenty-eighth note's launch probe (architect, 2026-10-16): review/M5-F3b-f2's stand-in checkout, made by the set's own
# tools/standin.py, then launched and read by the set's own tools/judge7.py, in five forms; from the second on, each adds to the one before:
#   f6     the stand-in as the set makes it, launched as the set's run.sh:86-88 launches it (M5-mutdeep-f6's rule: the root as working
#          directory, a new empty sibling class-path directory, the set's short JVM flags, the inherited environment with the stand-in's
#          PATH and ACHATES_CACHE, no digest, store or toolchains): the gate's form on f28b26c6, here with its stderr kept
#   asis   the stand-in as the set makes it, launched by table L (no other change)
#   git    and its root as phase A reads it: one git commit of everything, mutation/RunCatalog.java the launched runner's bytes,
#          lean/'s pin (the stand-in build tool's own Lean version) and a package manifest with no packages, both written here (no
#          other file of the checkout is read), the stand-in build tool in <toolchains>/<pin>/bin
#   cli    and the stand-in CLI's two answers phase A and phase B read first in f2's forms: `--version` as `achates 0.1.0`, and
#          `fixtures dump` ending with its `mutation-close` record
#   jars   and the stand-in install's two module jars compiled with plant's javac list (Delta 2), so the unpatched rebuild is the install's
# For each form but f6, the set's three runs (all; --one-per-path --tier deep; --only rd-ok,rd-no-definition) with table L's launch: a private
# directory D (0700), D/RunCatalog.java the runner's copy, D/cp empty, D the working directory, `env -i` with table L's PATH and the
# locale, the JDK's java with no option, --source-digest, --result-store (absent) and --toolchains. Nothing of the set or the checkout
# is changed; everything is made beneath <scratch>.
#   bash docs/notes/m5-mutdeep-f2-n28/launch-probe.sh <scratch dir> > docs/notes/m5-mutdeep-f2-n28/launch-probe.out
# from the checkout; the scratch must not exist.
set -u
co="$PWD"; s="$1"
[ ! -e "$s" ] || { echo "probe: $s exists" >&2; exit 2; }
mkdir -p "$s"; s="$(cd "$s" && pwd)"
set_dir="$co/tests/fixtures/review/M5-F3b-f2"
tw="$(printf 'l%s' ake)"
mask() { sed -E "s|$s|<scratch>|g; s|$co|<checkout>|g; s/$tw/<tool>/g"; }
jh="$(dirname "$(dirname "$(readlink -f "$(command -v java)")")")"
loc=(); for v in LANG $(env | sed -n 's/^\(LC_[A-Z_]*\)=.*/\1/p'); do [ -n "${!v:-}" ] && loc+=("$v=${!v}"); done
g() { env -i PATH=/usr/bin:/bin GIT_CONFIG_NOSYSTEM=1 GIT_CONFIG_GLOBAL=/dev/null git -c user.name=standin -c user.email=standin@invalid -c commit.gpgsign=false "$@"; }
echo "head $(git rev-parse HEAD); java $jh; runner sha256 $(sha256sum mutation/RunCatalog.java | cut -c1-64)"
level=0
for form in f6 asis git cli jars; do
  [ "$form" = f6 ] || level=$((level + 1))
  p="$s/$form"; mkdir -p "$p"
  python3 "$set_dir/tools/standin.py" "$p/s" > "$p/standin.txt" 2>&1 || { echo "$form: standin.py failed"; cat "$p/standin.txt"; continue; }
  sroot="$p/s/root"; inst="$sroot/frontend/cli/build/install/achates"
  if [ "$level" -ge 4 ]; then
    javac --release 21 -encoding UTF-8 -Xlint:all -Werror -proc:none -g -d "$p/s/classes-plant" \
      "$sroot/frontend/own/src/main/java/achates/own/A.java" "$sroot/frontend/lift/src/main/java/achates/lift/B.java" || { echo "$form: javac failed"; continue; }
    rm -f "$inst/lib/own-0.1.0.jar" "$inst/lib/lift-0.1.0.jar"
    jar cf "$inst/lib/own-0.1.0.jar" -C "$p/s/classes-plant" achates/own -C "$p/s/resources" standin.txt
    jar cf "$inst/lib/lift-0.1.0.jar" -C "$p/s/classes-plant" achates/lift
  fi
  if [ "$level" -ge 3 ]; then
    sed -i -e 's/echo "achates stand-in 0.1.0"/echo "achates 0.1.0"/' \
      -e 's/echo "2 document(s) written to $out"; exit 0 ;;/echo "2 document(s) written to $out"; printf "mutation-close\\tfixtures dump\\tdumped\\t0\\t2\\t2\\t0\\t0\\t\\n"; exit 0 ;;/' "$inst/bin/achates"
  fi
  if [ "$level" -ge 2 ]; then
    mkdir -p "$sroot/mutation" "$sroot/lean"
    cp "$co/mutation/RunCatalog.java" "$sroot/mutation/RunCatalog.java"
    v="$("$p/s/fakebin/$tw" --version | sed -n 's/.*(Lean version \([0-9.]*\)).*/\1/p')"; pin="leanprover/lean4:v$v"
    printf '%s\n' "$pin" > "$sroot/lean/lean-toolchain"
    printf '{"version": "1.2.0",\n "packagesDir": ".%s/packages",\n "packages": [],\n "name": "Standin",\n "%sDir": ".%s",\n "fixedToolchain": false}\n' "$tw" "$tw" "$tw" > "$sroot/lean/$tw-manifest.json"
    dir="$(printf '%s' "$pin" | sed 's|/|--|g; s|:|---|g')"
    mkdir -p "$p/s/toolchains/$dir/bin"; cp "$p/s/fakebin/$tw" "$p/s/toolchains/$dir/bin/$tw"
    ( cd "$sroot" && g init -q && g add -A && g commit -qm standin ) || { echo "$form: git failed"; continue; }
  fi
  for run in all one throws; do
    case "$run" in
      all) args=(--check-planting); want=2; ids=() ;;
      one) args=(--check-planting --one-per-path --tier deep); want=0; ids=(rd-ok rd-jdk ir-caught ir-lift lean-caught jp-change jp-lift) ;;
      throws) args=(--check-planting --only rd-ok,rd-no-definition); want=2; ids=(rd-ok rd-no-definition) ;;
    esac
    D="$(mktemp -d "$p/launch-XXXXXX")"; chmod 700 "$D"; cp "$co/mutation/RunCatalog.java" "$D/RunCatalog.java"; mkdir "$D/cp"
    digest="$(sha256sum "$D/RunCatalog.java" | cut -c1-64)"
    a=$(python3 -c 'import time; print(time.monotonic())')
    if [ "$form" = f6 ]; then
      ( cd "$sroot" && env PATH="$p/s/fakebin:$PATH" ACHATES_CACHE="$p/s/store" java -XX:TieredStopAtLevel=1 -XX:+UseSerialGC -XX:-UsePerfData -XX:ActiveProcessorCount=1 \
          --class-path "$D/cp" "$co/mutation/RunCatalog.java" --root "$sroot" "${args[@]}" --scratch "$p/scratch-$run" > "$p/out-$run.txt" 2> "$p/err-$run.txt" )
    else
      ( cd "$D" && env -i PATH=/usr/local/bin:/usr/bin:/bin "${loc[@]}" "$jh/bin/java" --class-path "$D/cp" "$D/RunCatalog.java" --root "$sroot" "${args[@]}" \
          --scratch "$p/scratch-$run" --source-digest "$digest" --result-store "$p/s/store" --toolchains "$p/s/toolchains" > "$p/out-$run.txt" 2> "$p/err-$run.txt" )
    fi
    code=$?; b=$(python3 -c 'import time; print(time.monotonic())')
    judge="$(python3 "$set_dir/tools/judge7.py" standin "$set_dir/expected/standin.tsv" "$p/out-$run.txt" "$p/err-$run.txt" "$code" "$want" "${ids[@]}" 2>&1)"
    echo "== $form, run $run (${args[*]}): exit $code (want $want), $(python3 -c "print(round($b-$a,1))") s; planting lines $(grep -c '^planting ' "$p/out-$run.txt"); judge7: $(grep -c '^ok ' <<<"$judge") ok, $(grep -c '^FAIL' <<<"$judge") FAIL; scratch left: $([ -e "$p/scratch-$run" ] && echo yes || echo no); store made: $([ -e "$p/s/store" ] && echo yes || echo no)"
    if [ "$(grep -c '^planting ' "$p/out-$run.txt")" = 0 ]; then grep -v '^mutation-snapshot' "$p/err-$run.txt" | head -3 | mask | cut -c1-240 | sed 's/^/   stderr: /'; fi
    [ "$form" != jars ] || [ "$run" != all ] || grep "^FAIL" <<<"$judge" | mask | cut -c1-240 | sed 's/^/   /'
  done
done
