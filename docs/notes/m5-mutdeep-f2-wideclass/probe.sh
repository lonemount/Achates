#!/usr/bin/env bash
# The twenty-first note's probe (docs/notes/m5-mutdeep-f2-wideclass.md): a listed line that reads the whole fixture set's
# prepared outputs while K (d) prepares only F. Usage, from the checkout, with the branch's install built (the hook's t0):
#   env -i PATH=/usr/bin:/bin bash docs/notes/m5-mutdeep-f2-wideclass/probe.sh <new scratch directory>
# Writes beneath the scratch only: T_B (git archive HEAD) and T_A (git archive of the merge base), each with a copy of the
# branch's install, and new stores. Every achates command runs through run.py: an environment built from nothing, the
# scratch's own store (never the session's ACHATES_CACHE), a private HOME and TMPDIR, ACHATES_NO_REBUILD=1, the gate's
# JAVA_OPTS (but where a step says otherwise). The install is B's on both trees (the line's code: CoverageCommand and
# frontend/coverage, frontend/fixture are equal at both revisions). No Gradle.
#   a: coverage after F's build (the builder's stop)
#   b: the rejected form: K1's build line made whole (the gate's words, no selection), cold, under the gate's JAVA_OPTS
#   p: Ш1, the tree's preparation (the whole set, --no-cache, the CLI's default JVM), then K1's line 1 (F), then coverage
#   c: the same on T_A, its line 1 over a copy of p's store (as S_AB is S_A's copy)
#   d: the family's other lines on both trees
#   e: fixtures dump on F's build, as listed and with F (Ш4), in E_D's environment (no JAVA_OPTS), as K runs Λ_R's lines
#   f: the plants on Ш2 and Ш3's judging
set -euo pipefail
here=$(cd "$(dirname "$0")" && pwd -P)
repo=$(cd "$here/../../.." && pwd -P)
S=$(realpath -m "${1:?scratch}")
[ -e "$S" ] && { echo "scratch exists: $S"; exit 2; }
mkdir -p "$S/own" "$S/walks"
py() { python3 "$here/run.py" "$@"; }
record=$repo/docs/notes/m5-mutdeep-f2-domain-data/K-d-m5-f2-K-full.D4cIHHgG
mapfile -t F < "$record/F.paths"
head=$(git -C "$repo" rev-parse HEAD)
base=$(git -C "$repo" merge-base main HEAD)
[ "$base" = "$(cat "$record/base")" ] || { echo "merge base moved: $base"; exit 2; }
echo "head $head; base $base; F: ${#F[@]} fixtures (K (d)'s record); $(nproc) cores; load $(cut -d' ' -f1-3 /proc/loadavg)"
echo "line's code equal at both revisions: $(git -C "$repo" diff --quiet "$base" "$head" -- frontend/coverage frontend/fixture \
  frontend/cli/src/main/java/achates/cli/CoverageCommand.java plan/coverage.toml conformance && echo yes || echo NO)"

tree() {  # <name> <revision>
  mkdir -p "$S/$1"
  git -C "$repo" archive "$2" | tar -x -C "$S/$1"
  mkdir -p "$S/$1/frontend/cli/build/install"
  cp -a "$repo/frontend/cli/build/install/achates" "$S/$1/frontend/cli/build/install/achates"
}
tree TB "$head"; tree TA "$base"
TB=$S/TB; TA=$S/TA
cli() { echo "$1/frontend/cli/build/install/achates/bin/achates"; }
run() {  # <label> <tree> <store> <words...>
  local label=$1 t=$2 store=$3; shift 3
  py run "$label" "$t" "$store" "$S/own/$label" -- "$@"
}
walk() { py walk "$1" "$S/walks/$2"; wc -l < "$S/walks/$2"; }
same_walk() {
  if cmp -s "$S/walks/$1" "$S/walks/$2"; then echo "  walks $1 = $2"; return; fi
  diff "$S/walks/$1" "$S/walks/$2" > "$S/walks/$1-$2.diff" || true
  echo "  walks $1 != $2: $(grep -c '^[<>]' "$S/walks/$1-$2.diff") lines differ; the first: $(grep -m1 '^[<>]' "$S/walks/$1-$2.diff")"
}
masked() { py mask "$S/own/$1" "$2" "$3" > "$S/own/$1/masked"; }
judge() { py judge "$S/own/$1" "$2" "$3" "$S/own/$4" "$5" "$6"; }

echo; echo "== a. coverage after F's build (K1's lines 1 and 5)"
mkdir "$S/sF"
run a-build-F "$TB" "$S/sF" "$(cli "$TB")" fixtures build --out build/fixtures "${F[@]}"
run a-coverage "$TB" "$S/sF" "$(cli "$TB")" coverage
echo "  stderr lines: $(wc -l < "$S/own/a-coverage/stderr"); of them 'no build output': $(grep -c ': no build output at ' "$S/own/a-coverage/stderr" || true)"
masked a-coverage "$TB" "$S/sF"
echo "  first: $(grep -m1 '^stderr' "$S/own/a-coverage/masked")"
echo "  stdout: $(grep -m3 '^stdout' "$S/own/a-coverage/masked" | tr '\n' '|')"

echo; echo "== b. the rejected form: K1's build line made whole (no selection), cold, the gate's JAVA_OPTS, a new store"
rm -r "$TB/build/fixtures"
mkdir "$S/sW"
py run --java-opts="-XX:TieredStopAtLevel=1 -XX:+UseSerialGC -XX:-UsePerfData -XX:+PrintCodeCache" b-build-whole-c1 "$TB" "$S/sW" \
  "$S/own/b-build-whole-c1" -- "$(cli "$TB")" fixtures build --out build/fixtures
echo "  $(grep -h ' built, ' "$S/own/b-build-whole-c1/stdout" || echo 'no summary line')"
echo "  $(grep -h '^CodeCache: ' "$S/own/b-build-whole-c1/stdout" | tail -1)"
echo "  stderr: $(grep -c . "$S/own/b-build-whole-c1/stderr" || true) lines; $(grep -m1 -h 'Error\|Exception' "$S/own/b-build-whole-c1/stderr" || echo 'no error line')"
rm -r "$TB/build/fixtures"

echo; echo "== p. Ш1 on T_B: the tree's preparation, then K1's line 1 (F) into a new store, then coverage"
mkdir "$S/sP" "$S/sK"
py run --java-opts="-XX:+PrintCodeCache" p-prepare-TB "$TB" "$S/sP" "$S/own/p-prepare-TB" -- \
  "$(cli "$TB")" fixtures build --out build/fixtures --no-cache
echo "  $(grep -h ' built, ' "$S/own/p-prepare-TB/stdout")"
echo "  $(grep -h '^CodeCache: ' "$S/own/p-prepare-TB/stdout" | tail -1)"
echo "  the preparation's store entries: $(walk "$S/sP" p0)"
run p-build-F "$TB" "$S/sK" "$(cli "$TB")" fixtures build --out build/fixtures "${F[@]}"
echo "  $(grep -h ' built, ' "$S/own/p-build-F/stdout")"
echo "  store entries after line 1: $(walk "$S/sK" p1)"
run p-coverage "$TB" "$S/sK" "$(cli "$TB")" coverage
masked p-coverage "$TB" "$S/sK"; sed 's/^/  /' "$S/own/p-coverage/masked" | cut -c1-200
echo "  store entries after coverage: $(walk "$S/sK" p2)"; same_walk p1 p2

echo; echo "== c. Ш1 on T_A: its preparation, then line 1 over a copy of p's store (S_AB), then coverage"
cp -a "$S/sK" "$S/sA"
py run --java-opts= c-prepare-TA "$TA" "$S/sP" "$S/own/c-prepare-TA" -- "$(cli "$TA")" fixtures build --out build/fixtures --no-cache
echo "  $(grep -h ' built, ' "$S/own/c-prepare-TA/stdout")"
echo "  the preparation's store entries: $(walk "$S/sP" c0)"
run c-build-F "$TA" "$S/sA" "$(cli "$TA")" fixtures build --out build/fixtures "${F[@]}"
echo "  store entries: $(walk "$S/sA" c1)"; same_walk p2 c1
for t in TB TA; do (cd "$S/$t/build/fixtures" && find . -type f -exec sha256sum {} + | sort -k2) > "$S/walks/built-$t"; done
cmp -s "$S/walks/built-TB" "$S/walks/built-TA" && echo "  the two trees' build/fixtures: equal ($(wc -l < "$S/walks/built-TA") files)" || echo "  the two trees' build/fixtures: DIFFER"
run c-coverage "$TA" "$S/sA" "$(cli "$TA")" coverage
printf '  (ш0) T_B against T_A, coverage: '; judge c-coverage "$TA" "$S/sA" p-coverage "$TB" "$S/sK"

echo; echo "== d. the family's other lines on both trees (each tree's whole build in place)"
for t in TB TA; do
  T=$S/$t; st=$S/sK; [ $t = TA ] && st=$S/sA
  run "d-$t-lint" "$T" "$st" "$(cli "$T")" fixtures lint "${F[@]}"
  run "d-$t-list" "$T" "$st" bash -c '"$0" fixtures list --json > /dev/null' "$(cli "$T")"
  run "d-$t-licenses" "$T" "$st" "$(cli "$T")" licenses check
  run "d-$t-closure" "$T" "$st" "$(cli "$T")" jdk-closure --check
done
for line in lint list licenses closure; do
  printf '  %s, T_B against T_A: ' "$line"; judge "d-TA-$line" "$TA" "$S/sA" "d-TB-$line" "$TB" "$S/sK"
done

echo; echo "== e. fixtures dump on F's build: Λ_R's shared build with F, then its dump as listed and with F, each over its own copy of that store"
# Λ_R's lines run in E_D (environmentForOwner), which gives no JAVA_OPTS.
ed() { local label=$1 t=$2 store=$3; shift 3; py run --java-opts= "$label" "$t" "$store" "$S/own/$label" -- "$@"; }
ed e-build-F "$TB" "$S/sK" "$(cli "$TB")" fixtures build --root "$TB" --out "$TB/build/K-data/built" "${F[@]}"
walk "$S/sK" e0 > /dev/null
for form in listed F; do cp -a "$S/sK" "$S/sE-$form"; done
ed e-dump-listed "$TB" "$S/sE-listed" "$(cli "$TB")" fixtures dump --root "$TB" --built "$TB/build/K-data/built" --out "$S/dump-listed"
ed e-dump-F "$TB" "$S/sE-F" "$(cli "$TB")" fixtures dump --root "$TB" --built "$TB/build/K-data/built" --out "$S/dump-F" "${F[@]}"
for form in listed F; do
  d=$S/dump-$form
  echo "  dump $form: $(grep -h '^mutation-close' "$S/own/e-dump-$form/stdout" | tr '\t' ' ')"
  echo "    $(grep -h ' document(s), ' "$S/own/e-dump-$form/stdout" | sed "s|$S|<scratch>|")"
  echo "    .error files: $(find "$d" -name '*.error' | wc -l); of them not-built: $(grep -rl --include='*.error' '^not-built: ' "$d" | wc -l)"
  echo "    store entries: $(walk "$S/sE-$form" "e-$form")"
done
same_walk e0 e-listed; same_walk e-listed e-F
for form in listed F; do (cd "$S/dump-$form" && find . -type f ! -name '*.error' -exec sha256sum {} + | sort -k2) > "$S/walks/dump-$form.files"; done
cmp -s "$S/walks/dump-listed.files" "$S/walks/dump-F.files" && echo "  the dumps' files but the .error ones: equal ($(wc -l < "$S/walks/dump-F.files"))" || echo "  the dumps' files but the .error ones: DIFFER"

echo; echo "== f. plants on the judging (Ш2, Ш3), each against T_A's coverage of c, on T_B as p left it"
printf '  (ш1) the stop'"'"'s reading, coverage after F'"'"'s build: '; judge c-coverage "$TA" "$S/sA" a-coverage "$TB" "$S/sF"
run f-usage-TA "$TA" "$S/sA" "$(cli "$TA")" coverage --no-such-option
run f-usage-TB "$TB" "$S/sK" "$(cli "$TB")" coverage --no-such-option
echo "  usage stderr: $(head -1 "$S/own/f-usage-TB/stderr")"
printf '  (ш2) a usage error under both: '; judge f-usage-TA "$TA" "$S/sA" f-usage-TB "$TB" "$S/sK"
cp "$TB/plan/coverage.toml" "$S/coverage.toml.orig"
sed -i 's/^  "i2l", "l2i", "iinc", "ofBool", "toBool",$/&\n  "zz_no_case",/' "$TB/plan/coverage.toml"
run f-earlier "$TB" "$S/sK" "$(cli "$TB")" coverage
cp "$S/coverage.toml.orig" "$TB/plan/coverage.toml"
printf '  (ш3) an earlier table'"'"'s operation with no case (exit moves): '; judge c-coverage "$TA" "$S/sA" f-earlier "$TB" "$S/sK"
sed -i 's/^  "jdk_arrays_copyof_i",.*$/&\n  "zz_no_case",/' "$TB/plan/coverage.toml"
run f-current "$TB" "$S/sK" "$(cli "$TB")" coverage
cp "$S/coverage.toml.orig" "$TB/plan/coverage.toml"
printf '  (ш4) the current table'"'"'s operation with no case (the output moves, the exit does not): '; judge c-coverage "$TA" "$S/sA" f-current "$TB" "$S/sK"
rm -r "$TB/build/fixtures"
run f-none "$TB" "$S/sK" "$(cli "$TB")" coverage
printf '  (ш5) no build at all: '; judge c-coverage "$TA" "$S/sA" f-none "$TB" "$S/sK"
echo; echo "probe done"
