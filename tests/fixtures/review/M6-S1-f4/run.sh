#!/usr/bin/env bash
# Reviewer checks for M6-S1-f4, the install's one writer in the gate (docs/reviews/M6-S1-f4.md; plan/M6-tasks.md, "M6-S1-f4";
# docs/testing.md section 7). Usage:
#   tests/fixtures/review/M6-S1-f4/run.sh [--deep] [<repo root>]     (default: the current directory)
# Exit 0 when all pass. It starts the checkout's ./gradlew (a few clients, no build of the checkout), so the gate orders it after its
# own Gradle build. The prover it runs reads another set's stand-in consumer (M5-T8-f1's consumer/ and r2/, r3/), so this set names
# `tests/fixtures/review` whole: its key keeps every set's directory, and deep's copy of the checkout has them. The property: while the gate's other steps run, the install step is the one writer of the install. The
# exclusion that keeps Gradle's installDist out applies to builds of the prepared checkout only. A build of another project, also
# one run through the checkout's wrapper, is as it was, and so is every later step of the tier that runs the gate first.
#   1. F1, the whole deep tier's route (tools/route.sh: the root's tier_deep, tier_gate, install_step and review_deep, all work
#      stubbed): the step "deep verdict: planted worker failures" (scripts/prove-deep-verdict.sh, which docs/testing.md section 7
#      says runs in the whole deep tier) passes its first passing control, the stand-in project's `run ok pass :a`, in the
#      environment the route gives it. --deep: the whole prover on that route passes.
#   2. control: the same cut prover with ACHATES_INSTALL_READY_ROOT unset passes (the harness works; the variable is what fails 1).
#   3. guard: in the environment the gate's Gradle build starts with, the checkout's own builds still plan no
#      :frontend:cli:installDist: review/M1-T6's explicit request from the root, and a CLI test run through `-p <root>` or
#      `-p=<root>` from another directory; without the variable, the same CLI test plans it (so the dry run shows the task when it
#      is there).
#   4. F2 (round 2), in the same environment: Gradle's attached form `-p<dir>` selects the project as `-p <dir>` does. From the
#      root, `-p<stand-in>` builds the stand-in unchanged; from another directory, `-p<root>` plans no installDist. Control: the
#      spaced `-p <stand-in>` from the root builds the stand-in.
#   5. F3 (round 3), in the same environment: the other ways Gradle 8.10 selects a build select it for the wrapper too. A -p
#      value through a link and "..", as a file: URI, or relative under an exported CDPATH; the deprecated -b and -c.
#      5g (round 4, a guard): from a subproject's directory, which section 7 now names, the checkout's build excludes it too.
#   6. F4 (round 3): a checkout build whose arguments end in `--` runs as on main.
#   9. F5 (round 4; tools/keys.sh): the memo keys of the steps that run the prepared checkout's ./gradlew hold every init script the
#      wrapper passes to Gradle there. 9a: the gate's `gradle build` key (memo_key of gradle_tree and its words, in a stand-in
#      checkout); 9b: the declarations (`reads`) of the six sets that start the checkout's ./gradlew in the gate select it; 9c: the
#      controls (the model check's init script changes the gate's key, each declaration selects scripts/gradle-env.sh); 9d, a guard:
#      through the gate's own words and main's bounded lock, the row's words reach Gradle last and untouched, after the wrapper's.
#      9e (round 5, a guard on F5's repair): the census from the tree: every declaration that selects the wrapper's jar selects each
#      init script, and the sets keyed on the tree keep it.
#   --deep only: 7, control: each form of 5 and 6 with the variable unset builds what the check says Gradle selects.
#                8, a repair planted (tools/ready.gradle: Gradle decides by the root directory it chose): 3a, 3b, 3d, 4a to 4c,
#                5a to 5g and 6 all hold.
#                10a (F5): the whole memo keys of the eight sets of the census (review_tree) change with that init script, and
#                with scripts/gradle-env.sh (control). 10b (F5): in a stand-in checkout prepared as install_step prepares one, the
#                gate's words pass, a line Gradle cannot compile in the init script makes them fail, and the step's key moves.
set -uo pipefail
deep=0 root=.
for arg in "$@"; do case "$arg" in --deep) deep=1;; *) root="$arg";; esac; done
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd -P)"
root="$(cd "$root" && pwd -P)" || exit 2
tmp="$(mktemp -d)"; tmp="$(cd "$tmp" && pwd -P)"
before="$(ls -d "$root"/build/deep-verdict-proof.* 2>/dev/null)"
cleanup() {
  local d
  for d in "$root"/build/deep-verdict-proof.*; do
    [ -d "$d" ] && ! grep -qxF "$d" <<<"$before" && rm -rf "$d"
  done
  rm -rf "$tmp"
}
trap cleanup EXIT
fail=0
judge() { if [[ "$2" == 0 ]]; then printf 'ok   %s\n' "$1"; else printf 'FAIL %s\n' "$1"; fail=1; fi; }
show() { sed 's/^/     | /' "$1" | grep -E "${2:-.}" | head -n "${3:-12}"; }

# 1. F1
mode=cut; ((deep)) && mode=whole
mkdir -p "$tmp/route"
bash "$here/tools/route.sh" "$root" "$tmp/route" "$mode"
if [ ! -f "$tmp/route/deep.rc" ] || [ ! -f "$tmp/route/gate.env" ]; then
  judge "1 the whole deep tier's route reaches the gate's Gradle build and the step 'deep verdict: planted worker failures'" 1
  show "$tmp/route/tier.log" . 20
else
  rc="$(cat "$tmp/route/deep.rc")"
  if [ "$mode" = cut ]; then grep -qx 'deep proof prefix: the first passing control passed' "$tmp/route/deep.log"
  else grep -q '^deep verdict proof: [0-9]* checks passed' "$tmp/route/deep.log"; fi
  seen=$?
  [ "$rc" = 0 ] && [ "$seen" = 0 ]
  judge "1 F1: in the whole deep tier, after the gate portion's install step, the step 'deep verdict: planted worker failures' passes ($mode prover; exit $rc)" "$?"
  if [ "$rc" != 0 ]; then
    show "$tmp/route/deep.env" .
    show "$tmp/route/deep.log" 'went wrong|Cannot locate|deep proof|deep verdict:' 8
  fi
fi

# 2. control
if [ -f "$tmp/route/prove-cut.sh" ]; then
  env -u ACHATES_INSTALL_READY_ROOT ACHATES_NO_REBUILD=1 bash "$tmp/route/prove-cut.sh" > "$tmp/control.log" 2>&1; rc=$?
  [ "$rc" = 0 ] && grep -qx 'deep proof prefix: the first passing control passed' "$tmp/control.log"
  judge "2 control: the same cut prover with ACHATES_INSTALL_READY_ROOT unset passes (exit $rc)" "$?"
  [ "$rc" = 0 ] || show "$tmp/control.log" 'went wrong|Cannot locate|deep proof|deep verdict:' 8
else
  judge "2 control: the route wrote the cut prover" 1
fi

# 3. guard
ready="$(sed -n 's/^ACHATES_INSTALL_READY_ROOT=//p' "$tmp/route/gate.env" 2>/dev/null)"
norebuild="$(sed -n 's/^ACHATES_NO_REBUILD=//p' "$tmp/route/gate.env" 2>/dev/null)"
if [ "$ready" = "<unset>" ] || [ -z "$ready" ]; then
  judge "3 the gate's Gradle build starts with ACHATES_INSTALL_READY_ROOT set (got '${ready:-nothing}')" 1
else
  planned() { grep -c '^:frontend:cli:installDist SKIPPED' "$1"; }
  ( cd "$root" && ACHATES_INSTALL_READY_ROOT="$ready" ACHATES_NO_REBUILD="$norebuild" ./gradlew --dry-run --console=plain \
      :frontend:emit:jar :frontend:cli:installDist ) > "$tmp/g-m1t6.log" 2>&1; rc=$?
  [ "$rc" = 0 ] && [ "$(planned "$tmp/g-m1t6.log")" = 0 ] && grep -q '^:frontend:emit:jar SKIPPED' "$tmp/g-m1t6.log"
  judge "3a review/M1-T6's explicit ':frontend:emit:jar :frontend:cli:installDist' from the root plans no installDist (exit $rc)" "$?"
  [ "$rc" = 0 ] || show "$tmp/g-m1t6.log" 'went wrong|Cannot' 4
  ( cd "$tmp" && ACHATES_INSTALL_READY_ROOT="$ready" ACHATES_NO_REBUILD="$norebuild" "$root/gradlew" -p "$root" --dry-run --console=plain \
      :frontend:cli:test ) > "$tmp/g-p.log" 2>&1; rc=$?
  [ "$rc" = 0 ] && [ "$(planned "$tmp/g-p.log")" = 0 ] && grep -q '^:frontend:cli:test SKIPPED' "$tmp/g-p.log"
  judge "3b a CLI test run through '-p <root>' from another directory plans no installDist (exit $rc)" "$?"
  [ "$rc" = 0 ] || show "$tmp/g-p.log" 'went wrong|Cannot' 4
  ( cd "$root" && env -u ACHATES_INSTALL_READY_ROOT ./gradlew --dry-run --console=plain :frontend:cli:test ) > "$tmp/g-plain.log" 2>&1; rc=$?
  [ "$rc" = 0 ] && [ "$(planned "$tmp/g-plain.log")" = 1 ]
  judge "3c control: without the variable the same CLI test plans :frontend:cli:installDist (exit $rc)" "$?"
  ( cd "$tmp" && ACHATES_INSTALL_READY_ROOT="$ready" ACHATES_NO_REBUILD="$norebuild" "$root/gradlew" -p="$root" --dry-run --console=plain \
      :frontend:cli:test ) > "$tmp/g-peq.log" 2>&1; rc=$?
  [ "$rc" = 0 ] && [ "$(planned "$tmp/g-peq.log")" = 0 ] && grep -q '^:frontend:cli:test SKIPPED' "$tmp/g-peq.log"
  judge "3d a CLI test run through '-p=<root>' from another directory plans no installDist (exit $rc)" "$?"
  [ "$rc" = 0 ] || show "$tmp/g-peq.log" 'went wrong|Cannot' 4

  # 4. F2: Gradle's attached form of -p, `-p<dir>` (its parser takes the rest of the word as the value, as for `-p <dir>` and
  #    `-p=<dir>`), selects the project like the other forms. A stand-in project with its own settings, outside the checkout.
  so="$tmp/standin"; mkdir -p "$so"
  printf "rootProject.name = 'standin'\n" > "$so/settings.gradle"
  printf "tasks.register('a')\n" > "$so/build.gradle"
  ( cd "$root" && ACHATES_INSTALL_READY_ROOT="$ready" ACHATES_NO_REBUILD="$norebuild" ./gradlew -p"$so" --dry-run --console=plain a ) \
      > "$tmp/g-pa-other.log" 2>&1; rc=$?
  [ "$rc" = 0 ] && grep -qx ':a SKIPPED' "$tmp/g-pa-other.log"
  judge "4a F2: from the root, '-p<stand-in>' builds the stand-in as on main, with no exclusion of the checkout's task (exit $rc)" "$?"
  [ "$rc" = 0 ] || show "$tmp/g-pa-other.log" 'went wrong|Cannot' 4
  ( cd "$so" && ACHATES_INSTALL_READY_ROOT="$ready" ACHATES_NO_REBUILD="$norebuild" "$root/gradlew" -p"$root" --dry-run --console=plain \
      :frontend:cli:test ) > "$tmp/g-pa-root.log" 2>&1; rc=$?
  n="$(planned "$tmp/g-pa-root.log")"
  [ "$rc" = 0 ] && [ "$n" = 0 ] && grep -q '^:frontend:cli:test SKIPPED' "$tmp/g-pa-root.log"
  judge "4b F2: from another directory, a CLI test run through '-p<root>' plans no installDist (exit $rc, :frontend:cli:installDist planned $n time(s))" "$?"
  [ "$rc" = 0 ] || show "$tmp/g-pa-root.log" 'went wrong|Cannot' 4
  ( cd "$root" && ACHATES_INSTALL_READY_ROOT="$ready" ACHATES_NO_REBUILD="$norebuild" ./gradlew -p "$so" --dry-run --console=plain a ) \
      > "$tmp/g-ps-other.log" 2>&1; rc=$?
  [ "$rc" = 0 ] && grep -qx ':a SKIPPED' "$tmp/g-ps-other.log"
  judge "4c control: from the root, the spaced '-p <stand-in>' builds the stand-in (exit $rc)" "$?"
  [ "$rc" = 0 ] || show "$tmp/g-ps-other.log" 'went wrong|Cannot' 4

  # 5. F3 (round 3): the wrapper finds the project with the shell's `cd -P`, not as Gradle 8.10 selects the build. Gradle's file
  #    resolver turns a -p value into a file: a file: URI is converted, a relative value is joined to the working directory, and
  #    "." and ".." are removed by name before links count. -b and -c (deprecated, still read) select a build too. Each form is
  #    one Gradle accepts; what Gradle chose shows in the planned tasks or the message (--deep's check 7 runs each unset).
  # 6. F4 (round 3): the wrapper appends its options after the arguments, so after a `--` Gradle reads them as task options.
  B="$(basename "$root")"
  ln -s "$root/frontend" "$so/lnk"                              # <stand-in>/lnk/.. : the stand-in to Gradle, the root to cd -P
  mkdir -p "$tmp/d1/d2/d3" && ln -s "$tmp/d1/d2/d3" "$tmp/deep"     # deep/../<rel> : the root to Gradle, not to cd -P
  rel="$(realpath -m -s --relative-to="$tmp" "$root")"
  mkdir -p "$so/$B"                                             # <stand-in>/<root's name>: another build, found by CDPATH's twin
  printf "rootProject.name = 'inner'\n" > "$so/$B/settings.gradle"
  printf "tasks.register('a')\n" > "$so/$B/build.gradle"
  form() { # <id>: f_cwd, f_kind (standin, root, m1t6 or help) and f_args of one way to select the build
    case $1 in
      3a) f_cwd=$root f_kind=m1t6 f_args=(:frontend:emit:jar :frontend:cli:installDist) ;;
      3b) f_cwd=$tmp f_kind=root f_args=(-p "$root" :frontend:cli:test) ;;
      3d) f_cwd=$tmp f_kind=root f_args=(-p="$root" :frontend:cli:test) ;;
      4a) f_cwd=$root f_kind=standin f_args=(-p"$so" a) ;;
      4b) f_cwd=$so f_kind=root f_args=(-p"$root" :frontend:cli:test) ;;
      4c) f_cwd=$root f_kind=standin f_args=(-p "$so" a) ;;
      5a) f_cwd=$root f_kind=standin f_args=(-p "$so/lnk/.." a) ;;
      5b) f_cwd=$tmp f_kind=root f_args=(-p "deep/../$rel" :frontend:cli:test) ;;
      5c) f_cwd=$so f_kind=root f_args=(-p "file:$root" :frontend:cli:test) ;;
      5d) f_cwd=$so f_kind=standin f_args=(-p "$B" a) ;;
      5e) f_cwd=$root f_kind=standin f_args=(-b "$so/build.gradle" a) ;;
      5f) f_cwd=$root f_kind=standin f_args=(-c "$so/settings.gradle" a) ;;
      5g) f_cwd=$root/frontend/cli f_kind=root f_args=(test) ;;
      6) f_cwd=$root f_kind=help f_args=(help --) ;;
    esac
  }
  run_form() { # <id> <log> gate|unset|repair; 5d runs with CDPATH set to the root's parent directory
    form "$1"
    local envs=() pre=()
    [ "$1" = 5d ] && envs+=(CDPATH="$(dirname "$root")")
    case $3 in
      gate) envs+=(ACHATES_INSTALL_READY_ROOT="$ready") ;;
      repair) envs+=(RV_READY="$ready"); pre=(--no-configuration-cache -I "$here/tools/ready.gradle") ;;
    esac
    ( cd "$f_cwd" && env -u ACHATES_INSTALL_READY_ROOT -u CDPATH "${envs[@]}" ACHATES_NO_REBUILD="$norebuild" \
        "$root/gradlew" "${pre[@]}" --dry-run --console=plain "${f_args[@]}" ) > "$2" 2>&1
  }
  held() { # <id> <log> <rc>: what the texts ask under the variable: another build as it is, the checkout without installDist
    form "$1"
    case $f_kind in
      standin) [ "$3" = 0 ] && grep -qx ':a SKIPPED' "$2" ;;
      root) [ "$3" = 0 ] && [ "$(planned "$2")" = 0 ] && grep -q '^:frontend:cli:test SKIPPED' "$2" ;;
      m1t6) [ "$3" = 0 ] && [ "$(planned "$2")" = 0 ] && grep -q '^:frontend:emit:jar SKIPPED' "$2" ;;
      help) [ "$3" = 0 ] && grep -qx ':help SKIPPED' "$2" ;;
    esac
  }
  chosen() { # <id> <log> <rc>: with the variable unset, Gradle built what the form names (the checkout plans installDist)
    form "$1"
    case $f_kind in
      standin) [ "$3" = 0 ] && grep -qx ':a SKIPPED' "$2" ;;
      root) [ "$3" = 0 ] && [ "$(planned "$2")" = 1 ] && grep -q '^:frontend:cli:test SKIPPED' "$2" ;;
      help) [ "$3" = 0 ] && grep -qx ':help SKIPPED' "$2" ;;
    esac
  }
  declare -A what=(
    [5a]="from the root, '-p <stand-in>/<link to the root's frontend>/..' builds the stand-in (Gradle removes '..' by name)"
    [5b]="from another directory, '-p <link>/../<path to the root>' (the root by name, elsewhere through the link) plans no installDist"
    [5c]="from another directory, '-p file:<root>' (a file: URI, which Gradle's resolver converts) plans no installDist"
    [5d]="with CDPATH holding the root's parent, '-p <name of the root>' from a directory with a build of that name builds that build"
    [5e]="from the root, the deprecated '-b <stand-in>/build.gradle' builds the stand-in"
    [5f]="from the root, the deprecated '-c <stand-in>/settings.gradle' builds the stand-in"
    [5g]="from the subproject directory frontend/cli, '<root>/gradlew test' builds the checkout and plans no installDist (round 2's O3)"
    [6]="from the root, 'help --' builds the checkout as on main (the added options do not land after '--')"
  )
  physical="$(cd -P "$tmp/deep/../$rel" 2>/dev/null && pwd -P)"
  [ "$(realpath -m -s "$tmp/deep/../$rel")" = "$root" ] && [ "$physical" != "$root" ] ||
    judge "5 the harness: '$tmp/deep/../$rel' is the root by name and not through the link (cd -P: '${physical:-none}')" 1
  for id in 5a 5b 5c 5d 5e 5f 5g 6; do
    run_form "$id" "$tmp/g-$id.log" gate; rc=$?
    held "$id" "$tmp/g-$id.log" "$rc"; ok=$?                  # captured first: a substitution in judge's label resets $?
    n="$(planned "$tmp/g-$id.log")"; tag=F3; [ "$id" = 6 ] && tag=F4
    judge "$id $tag: ${what[$id]} (exit $rc, installDist planned $n time(s))" "$ok"
    [ "$rc" = 0 ] || show "$tmp/g-$id.log" 'went wrong|Cannot|Unknown|Problem' 3
  done

  # 9. F5 (round 4): the repair of F3 adds an init script to every ./gradlew of the prepared checkout, the gate's own `gradle build`
  #    and the review sets that start ./gradlew in the gate among them. A memo key of such a step must hold it: gradle_tree leaves out
  #    scripts/ (GRADLE_LEFT_OUT, "what is known not to be read") and keeps only scripts/gradle-reads.init.gradle and the named .sh
  #    scripts; a declared set is "keyed on exactly what it names" (docs/testing.md), and each names gradlew and scripts/gradle-env.sh.
  k="$tmp/keys"; mkdir -p "$k"; kmode=plain; ((deep)) && kmode=deep
  bash "$here/tools/keys.sh" "$root" "$k" "$ready" "$norebuild" "$kmode" > "$tmp/keys.log" 2>&1
  touch "$k/keys" "$k/inits" "$k/rec1" "$k/rec2" "$k/row" "$k/prefix"
  inits="$(sed "s|^$root/||" "$k/inits" | tr '\n' ' ')"
  if [ ! -s "$k/inits" ]; then
    judge "9a the gate's Gradle step gets no init script from the wrapper, so no key has one to hold" 0
  else
    while read -r tag path state; do
      [ "$tag" = gate ] || continue
      [ "$state" = changed ]
      judge "9a F5: the gate's 'gradle build' memo key (memo_key of gradle_tree and its words) changes when $path changes, the init script the wrapper passes to that step's Gradle ($state)" "$?"
    done < "$k/keys"
    while IFS= read -r q; do
      ip="${q#"$root"/}"
      not="$(awk -v p="$ip" '$1 == "sel" && $3 == p && $4 != "picked" { printf " %s%s", $2, ($4 == "not" ? "" : "(" $4 ")") }' "$k/keys")"
      n="$(awk -v p="$ip" '$1 == "sel" && $3 == p' "$k/keys" | wc -l)"
      [ "$n" = 6 ] && [ -z "$not" ]
      judge "9b F5: the declarations of M1-T2, M1-T6, M2-T1c, M2-T2a, M2-T2b and M3-T12, which start the checkout's ./gradlew in the gate, select $ip (not selected by:${not:- none}; $n of 6 read)" "$?"
    done < "$k/inits"
  fi
  bad="$(awk '($1 == "gate-control" && $3 != "changed") || ($1 == "sel-control" && $4 != "picked") { printf " %s", $0 }' "$k/keys")"
  [ -z "$bad" ] && grep -q '^gate-control .* changed$' "$k/keys" && [ "$(grep -c '^sel-control .* picked$' "$k/keys")" = 6 ]
  judge "9c control: a change to scripts/gradle-reads.init.gradle changes the gate's key, and each of the six declarations selects scripts/gradle-env.sh${bad:+ (not:$bad)}" "$?"
  n_row="$(wc -l < "$k/row")"
  [ -s "$k/rec1" ] && [ -s "$k/row" ] && [ -s "$k/prefix" ] && [ "$(tail -n "$n_row" "$k/rec1")" = "$(cat "$k/row")" ] \
    && ! grep -qxF -f "$k/inits" "$k/rec2"
  judge "9d guard: through the gate's own 'gradle build' words and main's bounded lock, Gradle gets the wrapper's words ($(tr '\n' ' ' < "$k/prefix" | sed "s|$root/||g"| sed 's/ $//')) and then the row's, untouched; the model check's call gets no init script of the wrapper" "$?"
  [ -s "$k/rec1" ] || show "$tmp/keys.log" . 6
  # 9e (round 5, a guard on F5's repair): the census from the tree, not from the builder's list. Every set whose declaration selects
  #    the wrapper's jar (it can start a checkout's ./gradlew; tools/keys.sh says why only those can) selects each init script, and
  #    no set without a declaration leaves it out. Controls: the gate's own selection agrees with the line search, and the six of 9b
  #    are among the sets found.
  while IFS= read -r q; do
    ip="${q#"$root"/}"
    not="$(awk -v p="$ip" '$1 == "cen" && $3 == p && $4 != "picked" { printf " %s%s", $2, ($4 == "not" ? "" : "(" $4 ")") }' "$k/keys")"
    n="$(awk -v p="$ip" '$1 == "cen" && $3 == p' "$k/keys" | wc -l)"
    nojar="$(awk '($1 == "cen-jar" && $3 != "picked") || ($1 == "cen" && $3 == "-") { printf " %s", $2 }' "$k/keys")"
    six=0; for s in M1-T2 M1-T6 M2-T1c M2-T2a M2-T2b M3-T12; do grep -qx "cen-jar $s picked" "$k/keys" && six=$((six + 1)); done
    whole="$(awk -v p="$ip" '$1 == "cen-whole" && $2 == p { print $3 }' "$k/keys")"
    [ -z "$not" ] && [ -z "$nojar" ] && [ "$six" = 6 ] && [ "$n" -ge 6 ] && [ "$whole" = kept ]
    judge "9e guard: every declared set that selects gradle/wrapper/gradle-wrapper.jar ($n found, the six of 9b among them: $six) selects $ip (not selected by:${not:- none}${nojar:+; jar search disagrees:$nojar}), and the sets keyed on the tree keep it (${whole:-no line})" "$?"
  done < "$k/inits"

  if ((deep)); then
    # 7. control: with the variable unset, each form selects the build as the checks say (Gradle's own choice).
    for id in 5a 5b 5c 5d 5e 5f 5g 6; do
      run_form "$id" "$tmp/u-$id.log" unset; rc=$?
      chosen "$id" "$tmp/u-$id.log" "$rc"; ok=$?
      form "$id"; built='what the form names'; [ "$f_kind" = root ] && built='the checkout (installDist planned)'
      judge "7 control, $id unset: Gradle builds $built (exit $rc)" "$ok"
    done
    # 8. repair planted: Gradle decides (tools/ready.gradle, its options first); the guards and every form hold.
    for id in 3a 3b 3d 4a 4b 4c 5a 5b 5c 5d 5e 5f 5g 6; do
      run_form "$id" "$tmp/r-$id.log" repair; rc=$?
      held "$id" "$tmp/r-$id.log" "$rc"; ok=$?
      n="$(planned "$tmp/r-$id.log")"
      judge "8 repair planted, $id holds (exit $rc, installDist planned $n time(s))" "$ok"
      [ "$rc" = 0 ] || show "$tmp/r-$id.log" 'went wrong|Cannot|Unknown|Problem' 3
    done
    # 10. F5, the whole keys and the scenario.
    while IFS= read -r q; do
      ip="${q#"$root"/}"
      same="$(awk -v p="$ip" '$1 == "set" && $3 == p && $4 != "changed" { printf " %s(%s)", $2, $4 }' "$k/keys")"
      n="$(awk -v p="$ip" '$1 == "set" && $3 == p' "$k/keys" | wc -l)"
      ctl="$(awk '$1 == "set-control" && $4 != "changed" { printf " %s", $2 }' "$k/keys")"
      [ "$n" = 8 ] && [ -z "$same" ] && [ -z "$ctl" ] && [ "$(grep -c '^set-control .* changed$' "$k/keys")" = 8 ]
      judge "10a F5: the memo keys of the eight sets that start the checkout's ./gradlew in the gate (review_tree) change with $ip (unchanged:${same:- none}); each changes with scripts/gradle-env.sh${ctl:+ (but:$ctl)}" "$?"
    done < "$k/inits"
    if [ -s "$k/e2e" ]; then
      read -r r0 r1 moved < "$k/e2e"
      [ "$r0" = 0 ] && { [ "$r1" = "$r0" ] || [ "$moved" = changed ]; }
      judge "10b F5: in a stand-in checkout prepared as install_step prepares one, the gate's 'gradle build' words pass (exit $r0); a line Gradle cannot compile added to $inits makes them exit $r1, and the step's memo key is $moved" "$?"
      [ "$r0" = 0 ] || show "$k/e2e-before.log" 'went wrong|Cannot|rror' 4
    elif [ -s "$k/inits" ]; then
      judge "10b F5: the stand-in checkout's run of the gate's words wrote its result" 1
    fi
  fi
fi

if ((fail)); then echo "M6-S1-f4 review fixtures: FAILED"; exit 1; fi
echo "M6-S1-f4 review fixtures: all ok"
