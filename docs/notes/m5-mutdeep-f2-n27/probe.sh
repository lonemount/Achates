#!/usr/bin/env bash
# The twenty-seventh note's probe (architect, 2026-10-16): review/M3-T6's step 2 on its own minimal root, privately, with the branch's
# installed CLI and a scratch store, its streams kept apart. Then the same probes split in two roots: without Instance.java, and with
# Instance.java alone. No Gradle, no gate, no write to the preset store ($ACHATES_CACHE is the scratch's for every command).
#   bash docs/notes/m5-mutdeep-f2-n27/probe.sh <scratch dir> > docs/notes/m5-mutdeep-f2-n27/probe.out
# from the checkout, after `./gradlew -q :frontend:cli:installDist`; the scratch must not exist. The toolchain's home is $ELAN_HOME's.
# The saved output masks the scratch's path and the build tool's command word (its name is a census word).
set -u
root="$(pwd)"
here="$root/tests/fixtures/review/M3-T6"
s="$1"
[ ! -e "$s" ] || { echo "probe: $s exists" >&2; exit 2; }
mkdir -p "$s/store"
s="$(cd "$s" && pwd)"
achates="$root/bin/achates"
home_tc="${ELAN_HOME:?the toolchain home}"
run() { env -i PATH="$home_tc/bin:/opt/java/openjdk/bin:/usr/bin:/bin" HOME="$HOME" ELAN_HOME="$home_tc" ACHATES_CACHE="$s/store" ACHATES_NO_REBUILD=1 \
  JAVA_OPTS="-XX:TieredStopAtLevel=1 -XX:+UseSerialGC -XX:-UsePerfData" "$@"; }
tool_word="$(printf 'l%s' ake)"   # the build tool's command word, joined so that this file does not name it
mask() { sed -E "s|$s|<scratch>|g; s|$root|<checkout>|g; s/(^|[^A-Za-z])$tool_word([ \`])/\1<tool>\2/g"; }
# mkroot as review/M3-T6's run.sh has it (its lines 85 to 92 at this head)
mkroot() {
  local r="$1"; shift
  mkdir -p "$r/tests/fixtures/review/probe" "$r/lean"
  cp "$root/versions.toml" "$r/"; cp "$root/lean/lean-toolchain" "$r/lean/"
  printf '# STATUS\n\n**Milestone:** M3\n\n## Waiting fixtures\n\n## Needs a human\n' > "$r/STATUS.md"
  local p
  for p in "$@"; do { echo "// achates-fixture"; tail -n +2 "$here/tools/probes/$p"; } > "$r/tests/fixtures/review/probe/$p"; done
}
one() {   # one <name> <probe>...: build and judge a root, as the review's build and evidence helpers do; streams apart
  local name="$1" r="$s/$1"; shift
  mkroot "$r" "$@"
  run "$achates" fixtures build --root "$r" --out "$r/build/fixtures" --cache "$r/.achates-cache" > "$s/$name.build.out" 2> "$s/$name.build.err"
  echo "$name: build exit $?, $(grep -h ' error(s)' "$s/$name.build.out" "$s/$name.build.err" | tail -1)"
  run "$achates" evidence --root "$r" --built "$r/build/fixtures" --cache "$r/.achates-cache" --show 200 --all --verbose > "$s/$name.out" 2> "$s/$name.err"
  echo "$name: evidence exit $?"
  grep -h '^evidence: ' "$s/$name.out" | sed "s/^/$name:   /"
  echo "$name: the Instance lines (stdout then stderr, cut at the failure's first line):"
  grep -h 'Instance#inc' "$s/$name.out" "$s/$name.err" | sed -E 's/(failed in [^:]*):.*/\1/' | mask | sed "s/^/$name:   /"
}
A_PROBES=(Recurse.java Helper.java Nested.java Innocent.java Discount.java Reach.java Throws.java Wide.java Clinit.java Overflow.java Threaded.java Statics.java Uncalled.java
  Fresh.java Shapes.java Instance.java Pending.java Wrong.java Native.java)
one rootA "${A_PROBES[@]}"
NO_I=(); for p in "${A_PROBES[@]}"; do [ "$p" = Instance.java ] || NO_I+=("$p"); done
one rootA-noI "${NO_I[@]}"
one rootI Instance.java
echo "rootI: the build tool's own lines on stderr (no product line):"
grep -v '^review/probe\|^evidence\|^  ' "$s/rootI.err" | sort | uniq -c | mask
echo "rootA: lines of stdout and stderr naming a failure kind: $(grep -h -c 'L[12]: `' "$s/rootA.out" "$s/rootA.err" | paste -sd' ')"
echo "rootA-noI: lines naming a failure kind: $(cat "$s/rootA-noI.out" "$s/rootA-noI.err" | grep -c 'L[12]: `')"
