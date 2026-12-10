#!/usr/bin/env bash
# keys.sh <repo root> <out dir> <ready root> <no-rebuild> plain|deep        (round 4, F5; run.sh's check 9)
# What the prepared checkout's wrapper passes to Gradle, and whether the memo keys of the steps that run it hold it. It sources the
# root's scripts/gate.sh (after `set --`, as tools/route.sh does) for the gate's own words (gradle_build) and key functions
# (tree_files, gradle_tree, memo_key, review_tree), and writes into <out>:
#   rec1, rec2   what Gradle's main class receives from the gate's `gradle build` words, run in the root through main's bounded lock
#                with a Java that records its arguments: rec1 the build's ./gradlew, rec2 the model check's (--check-gradle-reads)
#   row          the row's own words (its command string from ./gradlew to the first &&)
#   inits        the init scripts the wrapper adds before the row's words (-I, --init-script, either attached form)
#   keys         one line per key: `gate <path> changed|same|outside` (the gate's `gradle build` key, memo_key of gradle_tree and the
#                words, in a stand-in checkout with the wrapper's files, before and after a one-line change to <path>), `set <set>
#                <path> changed|same` (review_tree of the set in the root, with the tree's line for <path> given another hash),
#                and the controls `gate-control` (scripts/gradle-reads.init.gradle) and `set-control` (scripts/gradle-env.sh);
#                plain judges the sets by `sel <set> <path> picked|not` (the declaration's selection), deep by `set` (the whole key);
#                round 5's census from the tree (`cen`, `cen-jar`, `cen-whole`; below, before "Deep") in both modes
#   e2e          deep only: `<rc before> <rc after> <same|changed>`: the gate's words in a stand-in checkout prepared as install_step
#                prepares one, before and after a line Gradle cannot compile is added to each file of inits, and whether the key moved
set -uo pipefail
rv_root="$1" rv_out="$2" rv_ready="$3" rv_norebuild="$4" rv_mode="$5"
set --
cd "$rv_root" || exit 2
. scripts/gate.sh || exit 2   # sourced: it defines the functions and returns before its dispatch

mkdir -p "$rv_out/jdk/bin"
cat > "$rv_out/jdk/bin/java" <<'EOF'
#!/bin/sh
{ echo '== java'; printf '%s\n' "$@"; } >> "$RV_JAVA_LOG"
EOF
chmod +x "$rv_out/jdk/bin/java"
: > "$rv_out/java.log"
( env -u ACHATES_GRADLE_LOCKED RV_JAVA_LOG="$rv_out/java.log" JAVA_HOME="$rv_out/jdk" ACHATES_INSTALL_READY_ROOT="$rv_ready" \
    ACHATES_NO_REBUILD="$rv_norebuild" "${gradle_build[@]}" ) > "$rv_out/words.log" 2>&1
rec() { awk -v n="$1" '/^== java$/ { k++; m = 0; next } k == n { if (m) print; else if ($0 == "org.gradle.wrapper.GradleWrapperMain") m = 1 }' "$rv_out/java.log"; }
rec 1 > "$rv_out/rec1"; rec 2 > "$rv_out/rec2"
w=""; for x in "${gradle_build[@]}"; do case "$x" in "./gradlew "*) w="${x#./gradlew }"; w="${w%% && *}" ;; esac; done
read -r -a rw <<<"$w"; printf '%s\n' ${rw[@]+"${rw[@]}"} > "$rv_out/row"
n_row="$(wc -l < "$rv_out/row")"; n_rec="$(wc -l < "$rv_out/rec1")"
if [ "$n_rec" -ge "$n_row" ]; then head -n "$((n_rec - n_row))" "$rv_out/rec1" > "$rv_out/prefix"; else : > "$rv_out/prefix"; fi
awk 'p { print; p = 0; next } $0 == "-I" || $0 == "--init-script" { p = 1; next }
     /^--init-script=./ { print substr($0, 15); next } /^-I./ { print substr($0, 3) }' "$rv_out/prefix" > "$rv_out/inits"

# A stand-in checkout with the wrapper's own files, what gradle_tree reads by name, the init script the gate's words pass (M7-rerun:
# scripts/gradle-gate.init.gradle), and every init script of `inits` at its path.
standin() {
  local co="$1" q rel
  mkdir -p "$co/scripts" "$co/gradle/wrapper" "$co/frontend/cli"
  cp gradlew gradle.properties .gitignore "$co/"
  cp gradle/wrapper/gradle-wrapper.jar gradle/wrapper/gradle-wrapper.properties "$co/gradle/wrapper/"
  cp scripts/gradle-env.sh scripts/gradle-reads.init.gradle scripts/gradle-gate.init.gradle "$co/scripts/"
  while IFS= read -r q; do
    rel="${q#"$rv_root"/}"
    [ "$rel" != "$q" ] && [ -f "$q" ] && mkdir -p "$co/$(dirname "$rel")" && cp "$q" "$co/$rel"
  done < "$rv_out/inits"
  printf 'exit 0\n' > "$co/scripts/gate.sh"   # the row's model check, a stand-in
  printf "rootProject.name = 'co'\ninclude 'frontend:cli'\n" > "$co/settings.gradle"
  printf "tasks.register('build')\n" > "$co/build.gradle"
  printf "def i = tasks.register('installDist') { doLast { throw new GradleException('installDist ran') } }\ntasks.register('build') { dependsOn i }\n" \
    > "$co/frontend/cli/build.gradle"
  grep -m1 '^\*\*Milestone:\*\*' STATUS.md > "$co/STATUS.md"
  ( cd "$co" && git init -q . )
}
gkey() { ( cd "$1" && MEMO_FILES="$(tree_files "$PWD")" && MEMO_VERSIONS=v && memo_key "$(gradle_tree)" "gradle build" "${gradle_build[@]}" ); }
moved() { if [ "$1" != "$2" ]; then echo changed; else echo same; fi; }

co="$rv_out/co"; standin "$co"
: > "$rv_out/keys"
while IFS= read -r q; do
  rel="${q#"$rv_root"/}"
  if [ "$rel" = "$q" ]; then echo "gate $q outside" >> "$rv_out/keys"; continue; fi
  k0="$(gkey "$co")"; echo '// a change' >> "$co/$rel"; k1="$(gkey "$co")"
  echo "gate $rel $(moved "$k0" "$k1")" >> "$rv_out/keys"
done < "$rv_out/inits"
k0="$(gkey "$co")"; echo '// a change' >> "$co/scripts/gradle-reads.init.gradle"; k1="$(gkey "$co")"
echo "gate-control scripts/gradle-reads.init.gradle $(moved "$k0" "$k1")" >> "$rv_out/keys"

# The sets that start this checkout's ./gradlew in the gate: the builder's census (docs/notes/m6-s1-f4-round4-repair.md, "Every older
# review set that can reach the change"; M3-T13a and M6-flake6 declare gradlew and run copies only). The first six declare what they
# read (`reads`); M3-T3b and M5-t0warm were keyed on the tree less review_left_out and declare their reads since M12-S3a (P3 of the test
# review), so 9e's census below finds them by their `path gradle` line, and the deep part reads their keys as before. The tree here is the checkout's paths with a stand-in
# hash (`git ls-files`, as tree_files lists them): a key's question is which lines it picks, and a perturbed line changes a hash, not
# a path, so one index of the paths (review-reads.sh's reads_index; READS_TREE names the tree it was built for) stands for every key.
MEMO_FILES="$(git ls-files -z -co --exclude-standard | sort -zu | tr '\0' '\n' | awk '{ printf "%064d  %s\n", 0, $0 }')"
MEMO_VERSIONS=v; base="$MEMO_FILES"; reads_index
perturb() { awk -v p="$1" 'substr($0, 67) == p { $0 = "ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff  " p; f = 1 } { print } END { if (!f) exit 3 }' <<<"$base"; }
line() { grep -m1 -F -x "$(printf '%064d  %s' 0 "$1")" <<<"$base"; }
# Plain: each declaration's own selection (reads_parse, then tree_pick as reads_key picks the key's lines) on the path's line.
for s in M1-T2 M1-T6 M2-T1c M2-T2a M2-T2b M3-T12; do
  r="tests/fixtures/review/$s/run.sh"
  [ -f "$r" ] && reads_file "$r" > /dev/null || { echo "sel $s - missing" >> "$rv_out/keys"; continue; }
  sels="$(reads_sels "$r")" || { echo "sel $s - invalid" >> "$rv_out/keys"; continue; }
  while IFS= read -r q; do
    rel="${q#"$rv_root"/}"; [ "$rel" != "$q" ] || continue
    l="$(line "$rel")" || { echo "sel $s $rel untracked" >> "$rv_out/keys"; continue; }
    if [ -n "$(tree_pick "$sels" <<<"$l")" ]; then echo "sel $s $rel picked"; else echo "sel $s $rel not"; fi >> "$rv_out/keys"
  done < "$rv_out/inits"
  if [ -n "$(tree_pick "$sels" <<<"$(line scripts/gradle-env.sh)")" ]; then echo "sel-control $s scripts/gradle-env.sh picked"
  else echo "sel-control $s scripts/gradle-env.sh not"; fi >> "$rv_out/keys"
done
# Round 5, the census from the tree, not from a list (9e). A set can start a checkout's ./gradlew only with the wrapper's jar: deep's
# reads_prove runs a declared set in a copy that holds what it declares, and the wrapper fails there without
# gradle/wrapper/gradle-wrapper.jar. A `path` takes no `*` (reads_parse), so only `path gradle`, `path gradle/wrapper` or the jar's own
# path selects it: those declarations are found by that line, then judged by the gate's own reads_sels and tree_pick. `cen <set>
# <path> picked|not` for each such set and init script; `cen-jar <set> picked|not`, the gate's own selection of the jar (a control
# of the line search). A set without a declaration is keyed on the tree less review_left_out, whose lines are always REVIEW_LEFT_OUT's
# entries or other sets' directories: `cen-whole <path> kept|dropped` judges the path against all of them at once.
jar=gradle/wrapper/gradle-wrapper.jar
for f in tests/fixtures/review/*/reads; do
  grep -qE '^[[:space:]]*path[[:space:]]+gradle(/wrapper(/gradle-wrapper\.jar)?)?/?[[:space:]]*(#.*)?$' "$f" || continue
  r="$(dirname "$f")/run.sh"; s="$(review_set "$r")"
  [ -f "$r" ] || continue
  sels="$(reads_sels "$r")" || { echo "cen $s - invalid" >> "$rv_out/keys"; continue; }
  if [ -n "$(tree_pick "$sels" <<<"$(line "$jar")")" ]; then echo "cen-jar $s picked"; else echo "cen-jar $s not"; fi >> "$rv_out/keys"
  while IFS= read -r q; do
    rel="${q#"$rv_root"/}"; [ "$rel" != "$q" ] || continue
    l="$(line "$rel")" || { echo "cen $s $rel untracked" >> "$rv_out/keys"; continue; }
    if [ -n "$(tree_pick "$sels" <<<"$l")" ]; then echo "cen $s $rel picked"; else echo "cen $s $rel not"; fi >> "$rv_out/keys"
  done < "$rv_out/inits"
done
lo_all="$(printf '%s\n' "${REVIEW_LEFT_OUT[@]}" tests/fixtures/review/)"
while IFS= read -r q; do
  rel="${q#"$rv_root"/}"; [ "$rel" != "$q" ] || continue
  l="$(line "$rel")" || { echo "cen-whole $rel untracked" >> "$rv_out/keys"; continue; }
  if [ -n "$(MEMO_FILES="$l" tree_without "$lo_all")" ]; then echo "cen-whole $rel kept"; else echo "cen-whole $rel dropped"; fi >> "$rv_out/keys"
done < "$rv_out/inits"
# Deep: the sets' whole memo keys (review_tree, as the gate computes them), before and after the path's line changes.
if [ "$rv_mode" = deep ]; then
  for s in M1-T2 M1-T6 M2-T1c M2-T2a M2-T2b M3-T12 M3-T3b M5-t0warm; do
    r="tests/fixtures/review/$s/run.sh"
    [ -f "$r" ] || { echo "set $s - missing" >> "$rv_out/keys"; continue; }
    MEMO_FILES="$base"; READS_TREE="$MEMO_FILES"; INSTALL_KEY=""; k0="$(review_tree "$r")"
    while IFS= read -r q; do
      rel="${q#"$rv_root"/}"; [ "$rel" != "$q" ] || continue
      MEMO_FILES="$(perturb "$rel")" || { echo "set $s $rel untracked" >> "$rv_out/keys"; continue; }
      READS_TREE="$MEMO_FILES"; INSTALL_KEY=""; k1="$(review_tree "$r")"
      echo "set $s $rel $(moved "$k0" "$k1")" >> "$rv_out/keys"
    done < "$rv_out/inits"
    MEMO_FILES="$(perturb scripts/gradle-env.sh)"; READS_TREE="$MEMO_FILES"; INSTALL_KEY=""; k1="$(review_tree "$r")"
    echo "set-control $s scripts/gradle-env.sh $(moved "$k0" "$k1")" >> "$rv_out/keys"
  done
  MEMO_FILES="$base"; READS_TREE="$MEMO_FILES"
fi

if [ "$rv_mode" = deep ]; then
  # The gate's own words in a stand-in checkout that install_step has prepared (the variable is its physical path), with the root's
  # Gradle home (ACHATES_GRADLE_SHARED=1 keeps it: the stand-in's wrapper would otherwise make and seed a home of its own).
  e="$rv_out/co-run"; standin "$e"
  home="$( . scripts/gradle-env.sh && achates_gradle_env "$PWD" && printf '%s' "${GRADLE_USER_HOME:-}" )"
  run_e() {
    ( cd "$e" && env -u ACHATES_GRADLE_LOCKED ${home:+GRADLE_USER_HOME="$home"} ACHATES_GRADLE_SHARED=1 \
        ACHATES_INSTALL_READY_ROOT="$(pwd -P)" ACHATES_NO_REBUILD=1 "${gradle_build[@]}" ) > "$1" 2>&1
  }
  k0="$(gkey "$e")"; run_e "$rv_out/e2e-before.log"; r0=$?
  while IFS= read -r q; do
    rel="${q#"$rv_root"/}"; [ "$rel" != "$q" ] && [ -f "$e/$rel" ] && printf 'planted(\n' >> "$e/$rel"
  done < "$rv_out/inits"
  k1="$(gkey "$e")"; run_e "$rv_out/e2e-after.log"; r1=$?
  echo "$r0 $r1 $(moved "$k0" "$k1")" > "$rv_out/e2e"
fi
exit 0
