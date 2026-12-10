#!/usr/bin/bash
# A helper of run.sh (not a fixture): `run.sh --deep` and `--power`. Each plant weakens one thing checks 1 to 4 guard; the check that guards
# it must fail, with its message, where the unplanted copy passes. Usage:
#   tools/plants.sh <repo root> <out dir>
# Checks 1 and 2 run on a planted root: copies of the two baselines with their READMEs, the three route tests and one planted test source
# (B1-B9, S1-S6; check 2 with its walk). Checks 3 (fixed and walk) and 4 take the plant's name and weaken scripts/gate.sh's functions after sourcing them (K1-K5, M1-M5).
set -u
root="$(cd "$1" && pwd)"; out="$(mkdir -p "$2" && cd "$2" && pwd)" || exit 1
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"; pins="$here/../expected/baselines.tsv"
fails=0; n=0
J=frontend/jvmrun/src/test/resources/achates/jvmrun/baselines/cdf3e972.tar.gz
C=frontend/cli/src/test/resources/achates/cli/baselines/4927fbcd.tar.gz
IR=frontend/jvmrun/src/test/java/achates/jvmrun/ImmutableRoutesTest.java
CR=frontend/cli/src/test/java/achates/cli/ImageRoutesTest.java
TR=frontend/cli/src/test/java/achates/cli/ToolImageRoutesTest.java
fresh() {   # fresh <name>: a planted root with the unplanted copies
  local d="$out/$1"; mkdir -p "$d"
  ( cd "$root" && cp -a --parents "$(dirname "$J")" "$(dirname "$C")" "$IR" "$CR" "$TR" "$d/" )
  echo "$d"
}
checks12() { python3 "$here/baselines.py" check "$1" "$pins" && python3 "$here/sources.py" "$1" "$pins" --walk; }
# expect <id> <what must be in the output> <command...>: the command fails and says it
expect() {
  local id="$1" msg="$2"; shift 2; n=$((n + 1))
  local o; o="$("$@" 2>&1)"; local rc=$?
  if [ "$rc" != 0 ] && grep -qF -- "$msg" <<<"$o"; then echo "   ok: $id caught: $(grep -F -m1 -- "$msg" <<<"$o" | sed 's/^ *FAIL //' | cut -c1-150)"
  else echo "   FAIL $id not caught (exit $rc; wanted '$msg'):"; sed 's/^/      /' <<<"$o" | head -8; fails=$((fails + 1)); fi
}

d="$(fresh control)"
if checks12 "$d" > "$out/control.log" 2>&1; then echo "   ok: the unplanted copy passes checks 1 and 2"
else echo "   FAIL the unplanted copy does not pass:"; sed 's/^/      /' "$out/control.log"; fails=$((fails + 1)); fi

# ---- check 1: the baselines
for p in "B1 gz-byte $C|gz sha256" "B2 regzip $C|gz sha256" "B4 member $J|tar sha256" "B7 extra $J|outside the pinned paths" \
         "B8 symlink $J|neither a file nor a directory" "B9 comment $J|pax comment" "B3 current $J|tar sha256"; do
  spec="${p%%|*}"; msg="${p#*|}"; read -r id mode file <<<"$spec"
  d="$(fresh "$id")"
  python3 "$here/plant_archive.py" "$mode" "$root/$file" "$d/$file" "$root" || { echo "   FAIL $id: no plant"; fails=$((fails + 1)); continue; }
  expect "$id ($mode)" "$msg" python3 "$here/baselines.py" check "$d" "$pins"
done
d="$(fresh B5)"; sed -i 's/^SHA-256: `62b3/SHA-256: `62b4/' "$d/$(dirname "$C")/README.md"
expect "B5 (README's SHA-256 edited)" "README.md: SHA-256" python3 "$here/baselines.py" check "$d" "$pins"
d="$(fresh B6)"; sed -i 's/^git archive --format=tar.gz cdf3e9726b378d53c4e7c3481abaea8fa99c3681 /git archive --format=tar.gz 4927fbcd1ea8c77e1fcd9a5d201abb47f2f2014a /' "$d/$(dirname "$J")/README.md"
expect "B6 (README's revision edited)" "README.md: commands" python3 "$here/baselines.py" check "$d" "$pins"

# ---- check 2: the readers
d="$(fresh S1)"   # main's setup (e63f2d49): the archive of a fixed revision during setup
python3 - "$d/$IR" <<'PY'
import re, sys
p = sys.argv[1]; s = open(p).read()
old = '''    Path archive = scratch.resolve("part2.tar");
    // Git interprets archive pathspecs from its working directory. This location is not a tree read:
    // the command reads only the three named source trees at the immutable baseline revision.
    Path checkout = Path.of(System.getProperty("achates.launch.jvmrun.sources")).resolve("../../../../..").normalize();
    shell(List.of("git", "archive", "cdf3e972", "-o", archive.toString(), "frontend/verify/src/main/java", "frontend/jvmrun/src/main/java", "frontend/conformance/src/main/java"), "archive", checkout);
'''
s2 = re.sub(r'    Path archive = scratch\.resolve\("part2\.tar\.gz"\);\n.*?\n    \}\n', lambda m: old, s, count=1, flags=re.S)
assert s2 != s; open(p, "w").write(s2)
PY
expect "S1 (main's git archive setup in ImmutableRoutesTest)" "a git archive command in a test" python3 "$here/sources.py" "$d" "$pins" --walk
expect "S1 (the reader)" "getResourceAsStream arguments []" python3 "$here/sources.py" "$d" "$pins" --walk
d="$(fresh S2)"; sed -i 's|"baselines/4927fbcd.tar.gz"|"baselines/4927fbcd.tar"|' "$d/$CR"
expect "S2 (a resource name that is not the pin)" "$CR: getResourceAsStream" python3 "$here/sources.py" "$d" "$pins" --walk
d="$(fresh S3)"; sed -i 's|"baselines/cdf3e972.tar.gz"|"baselines/4927fbcd.tar.gz"|' "$d/$IR"
expect "S3 (the other module's baseline)" "$IR: getResourceAsStream" python3 "$here/sources.py" "$d" "$pins" --walk
d="$(fresh S4)"; mkdir -p "$d/frontend/planted/src/test/java/p"
printf 'package p;\nclass X {\n  void f(java.nio.file.Path o) throws Exception {\n    new ProcessBuilder(java.util.List.of("git",\n        "archive", "HEAD", "-o", o.toString())).start(); // a comment "git"\n  }\n}\n' > "$d/frontend/planted/src/test/java/p/X.java"
expect "S4 (git archive in another test)" "frontend/planted/src/test/java/p/X.java:4: a git archive command" python3 "$here/sources.py" "$d" "$pins" --walk
d="$(fresh S5)"; mkdir -p "$d/generator/src/test/java/p"
printf 'package p;\nclass Y {\n  static final String BASE = "4927fbcd1ea8";\n}\n' > "$d/generator/src/test/java/p/Y.java"
expect "S5 (a pinned revision as a literal)" "names a pinned baseline revision" python3 "$here/sources.py" "$d" "$pins" --walk
d="$(fresh S6)"; sed -i 's/ImageRoutesTest\.setup();/;/' "$d/$TR"
expect "S6 (ToolImageRoutesTest without the pinned setup)" "does not call ImageRoutesTest.setup()" python3 "$here/sources.py" "$d" "$pins" --walk

# ---- check 3: the key; check 4: memo_prepare
for m in fixed walk; do
  expect "K1 $m (test resources left out of t0's key)" "left out of t0's Gradle key" bash "$here/keys.sh" "$root" "$pins" "$m" leftout-resources
  expect "K2 $m (the CLI's baselines left out)" "4927fbcd.tar.gz: a changed baseline leaves gradle_tree" bash "$here/keys.sh" "$root" "$pins" "$m" leftout-cli-baselines
done
# the sets' rule: K3 where a source names the directory as a whole (fixed: the planted text; walk: the checkout's harness), K4 and K5 in
# fixed only (in a checkout whose harness names the whole directory every set is kept, so the walk cannot tell them from the rule)
for m in fixed walk; do
  expect "K3 $m (a source naming the whole directory keeps no set)" "Planted-set/run.sh: left out of t0's Gradle key (" bash "$here/keys.sh" "$root" "$pins" "$m" whole-ignored
done
expect "K4 fixed (no set is ever left out)" "control (no source names the directory): planted left-out tests/fixtures/review/Planted-set/run.sh is in the key" bash "$here/keys.sh" "$root" "$pins" fixed sets-kept
expect "K5 fixed (a comment names the directory)" "control (a source names Named-set, comments the directory): planted left-out tests/fixtures/review/Planted-set/run.sh is in the key" bash "$here/keys.sh" "$root" "$pins" fixed comment-names
expect "M1 (main's memo_prepare)" "standalone: tier bookkeeping with an empty CONTROL" bash "$here/memo.sh" "$root" main-form
expect "M2 (guard inverted)" "span: records are not START then ROW" bash "$here/memo.sh" "$root" inverted
expect "M3 (no START record in a tier)" "own: records are not START then ROW" bash "$here/memo.sh" "$root" nostart
expect "M4 (no identity in a tier)" "span: checkout-hash.identity is not" bash "$here/memo.sh" "$root" noidentity
expect "M5 (another tree hashed)" "MEMO_TREE is not tree_hash" bash "$here/memo.sh" "$root" wrong-tree

[ "$fails" = 0 ] && echo "   ok: all $n plants caught"
[ "$fails" = 0 ]
