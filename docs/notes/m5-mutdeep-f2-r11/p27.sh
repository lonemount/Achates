#!/usr/bin/env bash
# P27 (architect, 2026-10-12; decision "M5-mutdeep-f2, round 11's form", item 1 (a)): the tier's own lines, read from the gate's own functions.
# scripts/gate.sh is sourced, as scripts/measure-changes.sh sources it ("the functions are all it wants"), in a subshell. The functions that the
# tier functions call are found by rule (the words of `declare -f` of the composers that `declare -F` lists); each must have a stand-in below, or
# the listing stops (exit 2), so a new kind of step is never run for real nor left out unseen. The composers (tier_t0, tier_gate, tier_deep,
# fixture_steps) run unchanged, as the gate's self-test's route probe (st_deep_route) runs tier_deep. Every stand-in that starts, memoizes or
# queues a step prints its line; one that skips prints its row; the rest return a constant. The working directory is a scratch directory whose
# bin/achates refuses every call but the two `affected` questions of the affected route (as st_deep_route's does), so nothing of the tree runs.
# Each route is listed twice with two values of `date`: a line that differs between them takes a fresh seed each run and is marked "fresh".
#   bash docs/notes/m5-mutdeep-f2-r11/p27.sh [tree]      (default: the current directory)
# Prints "<route> <kind> <name> | <argv>" for the CLI's lines and the scripts' lines, and a count of the others (their words are not printed).
set -u
tree=$(cd "${1:-.}" && pwd)
probe=$(mktemp -d)
trap 'rm -rf "$probe"' EXIT
mkdir -p "$probe/bin"
cat > "$probe/bin/achates" <<'SH'
#!/usr/bin/env bash
case "$*" in
  'affected --since probe-revision --list files') echo scripts/gate.sh ;;
  *) echo "listing: the CLI was called: $*" >&2; exit 2 ;;
esac
SH
chmod +x "$probe/bin/achates"

p27_route() { # p27_route <route: t0|gate|deep|deep-affected> <date value>
  ( route_name=$1 date_value=$2; set --
    . "$tree/scripts/gate.sh" || exit 2
    composers="tier_t0 tier_gate tier_deep fixture_steps"
    called=$(for f in $composers; do declare -f "$f"; done | grep -oE '[A-Za-z_][A-Za-z_0-9]*' | sort -u | while read -r w; do
      case " $composers " in *" $w "*) continue ;; esac
      declare -F "$w" > /dev/null && echo "$w"; done)
    stubs="step memo_step bg_begin bg_begin_always bg_begin_after q_add install_step skip bg_end q_run add_row memo_prepare install_prepare
           review_begin review_end review_deep review_runs gate_jobs gradle_tree jdk_closure_tree roles_tree deep_generated_affected
           deep_modules deep_all_modules"
    for w in $called; do
      case " $(echo $stubs) " in *" $w "*) ;; *) echo "listing: no stand-in for the gate's function $w" >&2; exit 2 ;; esac
    done
    cd "$probe" || exit 2
    out() { local kind=$1 name=$2; shift 2; printf '%s\t%s\t%s\t%s\n' "$ROUTE" "$kind" "$name" "$*"; }
    step() { local n=$1; shift; out step "$n" "$@"; }
    memo_step() { local n=$1; shift; out memo "$n" "$@"; }
    bg_begin() { local n=$1; shift; out background "$n" "$@"; }
    bg_begin_always() { local n=$1; shift; out background "$n" "$@"; }
    bg_begin_after() { local n=$1 d=$2; shift 2; out background "$n" "$@"; }
    q_add() { local n=$1 d=$2; shift 2; out queued "$n" "$@"; }
    install_step() { out step "install the achates command" "(the install step)"; export ACHATES_NO_REBUILD=1; }
    skip() { printf '%s\tskip\t%s\t(%s)\n' "$ROUTE" "$1" "$2"; }
    bg_end() { :; }; q_run() { :; }; add_row() { :; }; memo_prepare() { :; }; install_prepare() { :; }
    review_begin() { :; }; review_end() { :; }; review_deep() { :; }; review_runs() { :; }
    gate_jobs() { echo 4; }; gradle_tree() { echo tree; }; jdk_closure_tree() { echo tree; }; roles_tree() { echo tree; }
    deep_generated_affected() { return 0; }
    # named only as the command of a step (the step runs it); called directly, the listing stops
    deep_modules() { echo "listing: deep_modules called" >&2; exit 2; }; deep_all_modules() { echo "listing: deep_all_modules called" >&2; exit 2; }
    date() { echo "$DATE_VALUE"; }
    export DATE_VALUE="$date_value" ROUTE="$route_name"
    unset DEEP_MUTATION AFFECTED AFFECTED_SINCE GATE_FRESH
    case $route_name in
      t0) tier_t0 ;;
      gate) tier_gate ;;
      deep) tier_deep ;;
      deep-affected) AFFECTED=1 AFFECTED_SINCE=probe-revision tier_deep ;;
    esac )
}

rc=0
for route in t0 gate deep deep-affected; do
  one=$(p27_route "$route" 1111111111) || rc=2
  two=$(p27_route "$route" 2222222222) || rc=2
  paste <(printf '%s\n' "$one") <(printf '%s\n' "$two") | while IFS=$'\t' read -r r k n a r2 k2 n2 a2; do
    fresh=""; [ "$a" = "$a2" ] || fresh="  [fresh: differs with the date]"
    if [ -z "$n" ]; then printf '%-14s said:      %s\n' "$route" "$r"; continue; fi
    case "$a" in
      bin/achates\ *) printf '%-14s %-10s %s | %s%s\n' "$r" "$k" "$n" "$a" "$fresh" ;;
      *scripts/*) printf '%-14s %-10s %s | %s%s\n' "$r" "$k" "$n" "$a" "$fresh" ;;
      *) echo "$r OTHER" ;;
    esac
  done | awk '/ OTHER$/ { other[$1]++; next } { print } END { for (r in other) printf "%-14s %d other line(s): Gradle, the toolchain, make, the deep modules, the install (not printed)\n", r, other[r] }'
done
echo "listing exit: $rc"
exit $rc
