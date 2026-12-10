#!/usr/bin/env bash
# M8-T5s, item 7: the reviewer's round-8 probe (docs/reviews/promise-final-r8.md, "Scenario") on every route outside a tier. Its only effect is a build error
# or a marker file in a plant under build/m8-t5s-probe/.
#
#   docs/notes/m8-t5s/probe.sh plant            a full copy of the checkout (tracked and new files, lean/ without .lake, the installed CLI), git init, committed
#   docs/notes/m8-t5s/probe.sh refused ROUTE    the plant with the second opinion's lean/lakefile.lean (#check M8_T5_R8_LAKEFILE_READ) and a stand-in `lake` first
#                                               on PATH that writes a marker: the route is refused by the script's one line, exits non-zero, leaves no marker,
#                                               and the lakefile's identifier is nowhere in its output
#   docs/notes/m8-t5s/probe.sh control ROUTE    the same plant without the lakefile: the stand-in's calls, as the route states them (the marker's lines)
#
# ROUTE: mutation-tool, conformance, diff, mutate, demo, gradle-cli, gradle-conformance, gradle-emit (eval-corpus needs the corpus jars of
# scripts/fetch-corpus-jars.sh, which this host does not have: not run; it is the same LeanBuild route as mutation-tool).
set -uo pipefail
here="$(cd "$(dirname "${BASH_SOURCE[0]}")/../../.." && pwd)"
out="$here/build/m8-t5s-probe"
plant="$out/plant"
bin="$out/bin"
marker="$out/marker"
id=M8_T5_R8_LAKEFILE_READ

make_plant() {
  mkdir -p "$out"
  if [ -e "$plant" ]; then rm -rf "$plant"; fi
  mkdir -p "$plant"
  git -C "$here" ls-files -z -co --exclude-standard | tar -C "$here" --null -T - -cf - | tar -C "$plant" -xf -
  mkdir -p "$plant/frontend/cli/build" && cp -a "$here/frontend/cli/build/install" "$plant/frontend/cli/build/install"
  ( cd "$plant" && git init -q . && git add -A > /dev/null 2>&1 \
      && git -c user.name=probe -c user.email=probe@example.invalid -c commit.gpgsign=false commit -qm plant > /dev/null 2>&1 )
  ACHATES_NO_REBUILD=1 "$here/bin/achates" fixtures build --root "$plant" --out "$plant/build/fixtures" --cache "$out/cache-fixtures" \
      "$plant/tests/fixtures/java/spec/Arith.java" > "$out/fixtures-build.log" 2>&1 || echo "fixtures build of Arith failed: see $out/fixtures-build.log"
  mkdir -p "$bin"
  cat > "$bin/lake" <<SH
#!/usr/bin/env bash
printf 'pwd=%s args=%s\n' "\$PWD" "\$*" >> "$marker"
case "\${1:-}" in --version) echo "Lake version 0.0.0 (stand-in; Lean version 0.0.0)" ;; esac
exit 0
SH
  chmod +x "$bin/lake"
  echo "plant: $plant ($(git -C "$plant" ls-files | wc -l) tracked files)"
}

# route_command ROUTE: the command line of the route, run in the checkout against the plant
route_command() {
  case "$1" in
    mutation-tool)      echo "$here/bin/achates mutation-tool --root $plant build AchatesExec" ;;
    conformance)        echo "$here/bin/achates conformance --root $plant --ops iadd --cache $out/cache-conformance" ;;
    diff)               echo "$here/bin/achates diff --root $plant --built $plant/build/fixtures --method all --cache $out/cache-diff $plant/tests/fixtures/java/spec/Arith.java" ;;
    mutate)             echo "$plant/bin/achates mutate --root $plant --check-patches --targets runtime --scratch $out/scratch-$2" ;;
    demo)               echo "bash $plant/demo/java-to-lean/run.sh --batch" ;;
    gradle-cli)         echo "$plant/gradlew -p $plant :frontend:cli:test --tests *LeanCommandTest* -Pachates.t0=true --console=plain" ;;
    gradle-conformance) echo "$plant/gradlew -p $plant :frontend:conformance:test --tests *HarnessTest*everyOperationPasses* -Pachates.t0=true --console=plain" ;;
    gradle-emit)        echo "$plant/gradlew -p $plant :frontend:emit:test --tests *EmitterTest* -Pachates.t0=true --console=plain" ;;
    *) echo "unknown route $1" >&2; return 1 ;;
  esac
}

run_route() {   # run_route <state: refused|control> <route>
  local state="$1" route="$2" cmd log rc
  cmd="$(route_command "$route" "$state")" || exit 2
  log="$out/$state-$route.log"
  rm -f "$marker"
  if [ "$state" = refused ]; then printf '#check %s\n' "$id" > "$plant/lean/lakefile.lean"; else rm -f "$plant/lean/lakefile.lean"; fi
  ( cd "$here" && ACHATES_NO_REBUILD=1 PATH="$bin:$PATH" timeout 3000 $cmd < /dev/null > "$log" 2>&1 ); rc=$?
  rm -f "$plant/lean/lakefile.lean"
  echo "[$state] $route: exit $rc, log $log ($(wc -c < "$log") bytes)"
  if [ "$state" = refused ]; then
    echo "  refused line: $(grep -m1 'lake: REFUSED, lean/lakefile.lean exists' "$log" | cut -c1-140 || true)"
    echo "  marker: $([ -e "$marker" ] && echo "PRESENT: $(cat "$marker")" || echo absent); identifier in output: $(grep -c "$id" "$log" || true) lines; exit non-zero: $([ "$rc" != 0 ] && echo yes || echo NO)"
  else
    echo "  stand-in calls: $(wc -l < "$marker" 2> /dev/null || echo 0)"
    sed -n '1,12p' "$marker" 2> /dev/null | sed 's/^/    /'
  fi
}

case "${1:-}" in
  plant)   make_plant ;;
  refused) run_route refused "${2:?route}" ;;
  control) run_route control "${2:?route}" ;;
  *) sed -n '2,13p' "${BASH_SOURCE[0]}" | sed 's/^# \{0,1\}//'; exit 2 ;;
esac
