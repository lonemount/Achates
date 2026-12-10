#!/usr/bin/env bash
# review/M8-T5t: frontend/emit's tests start Lake only through <root>/scripts/lake.sh --root <root> -C <dir> ..., with <root> the
# checkout whose lean/ the run reads (docs/reviews/M8-T5t.md; decision "M8-T5b", round 9, item 96 (ii), (iv), (vii)).
#   run.sh [<repo root>]    exit 0 when every check passes
# 1. The source: EmitterTest's two installed-Lean queries and LeanScratch's two builds call the helper; no other Lake or Lean start in
#    frontend/emit by the literal forms of item 96 (2) (and `List.of("lake"|"lean"`, a program named first).
# 2. The helper, compiled from the checkout's LeanScratch.java with tools/Emitted.java (a stand-in record) and run by tools/Probe.java on
#    plants under a scratch directory, with a stand-in `lake` first on PATH that records each start and, for a build, the package's
#    require paths as its own process resolves them (python3's tomllib; round 3, F4) and as Lake's UTF-8 bytes resolve them, and
#    its directory's bytes (round 4, F5: a third JVM under a Latin-1 locale): expected/probe.txt, line for line.
set -uo pipefail
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd -P)"
root="$(cd "${1:-$here/../../../..}" && pwd -P)"
bash "$root/scripts/lake.sh" --root "$root" --check || exit 1
emit="$root/frontend/emit/src/test/java/achates/emit"
bad=0
fail() { echo "review/M8-T5t: FAIL: $*"; bad=1; }
ok() { echo "review/M8-T5t: ok: $*"; }

# 1. The source.
q='LeanScratch.run(LeanScratch.lake(LeanScratch.leanDir(), "env", "lean", '
n="$(grep -cF "$q" "$emit/EmitterTest.java")"
m="$(grep -F "$q" "$emit/EmitterTest.java" | grep -cE '^ +LeanScratch\.Proc p = LeanScratch\.run\(LeanScratch\.lake\(LeanScratch\.leanDir\(\), "env", "lean", [A-Za-z]+\.toString\(\)\), LeanScratch\.leanDir\(\), "", 300\);$')"
[ "$n" = 2 ] && [ "$m" = 2 ] && ok "EmitterTest: the two installed-Lean queries run lake(leanDir(), \"env\", \"lean\", <file>) in leanDir()" \
  || fail "EmitterTest: $n query lines through the helper, $m in the pinned form (want 2 and 2)"
n="$(grep -cE '^ +Proc p = run\(lake\(dir, "build"\), dir, "", timeoutSeconds\);$' "$emit/LeanScratch.java")"
[ "$n" = 2 ] && ok "LeanScratch: build and attempt run lake(dir, \"build\") in the package" || fail "LeanScratch: $n build lines through the helper (want 2)"
# The literal forms of item 96 (2): (a) "lake"; (b) a literal ending in bin/lake or bin/lean; (c) the literal after "-c" read as a shell
# line whose command is lake or lean; (d) "lean" right after ProcessBuilder(, commandLine( or .command(; and List.of("lake"|"lean".
# The files by find, not git (the gate's copies are repositories with nothing added); a Gradle build/ directory is no source.
literal_awk='
    { line = $0 }
    line ~ /"lake"/ || line ~ /"[^"]*bin\/(lake|lean)"/ || line ~ /(ProcessBuilder\(|commandLine\(|\.command\()[ \t]*"lean"/ \
      || line ~ /List\.of\([ \t]*"(lake|lean)"/ { print FILENAME ":" FNR ": " $0; next }
    match(line, /"-c",[ \t]*"[^"]*"/) {
      s = substr(line, RSTART, RLENGTH); sub(/^"-c",[ \t]*"/, "", s); sub(/"$/, "", s)
      if (s ~ /(^|[;&|][ \t]*)((exec|env)[ \t]+)*([^ \t;&|]*\/)?(lake|lean)([ \t]|$)/) print FILENAME ":" FNR ": " $0
    }'
files="$(cd "$root" && find frontend/emit -path '*/build' -prune -o -type f \( -name '*.java' -o -name '*.kt' -o -name '*.kts' -o -name '*.gradle' -o -name '*.patch' -o -name '*.diff' \) -print | sort)"
nfiles="$(grep -c . <<< "$files")"
hits="$(cd "$root" && tr '\n' '\0' <<< "$files" | xargs -0 -r awk "$literal_awk")"
if [ "$nfiles" -lt 50 ]; then fail "frontend/emit: only $nfiles source files found"
elif [ -n "$hits" ]; then fail "frontend/emit: a Lake or Lean start outside the helper: $hits"
else ok "frontend/emit: no Lake or Lean start by the literal forms in $nfiles files"; fi
# ... and the forms themselves: each line below is one start the rule must see, then lines it must not.
lt="$(mktemp -d "${TMPDIR:-/tmp}/review-m8-t5t-forms.XXXXXX")" || exit 2
printf '%s\n' 'run(List.of("lake", "build"), dir, "", 9);' 'new ProcessBuilder("lean", "--run", f)' 'pb.command("lean", f)' 'List.of(home + "/bin/lake", "build")' \
  'List.of("sh", "-c", "exec lake build")' 'List.of("bash", "-c", "cd x && lean f")' 'List.of("lean", "--version")' > "$lt/Must.java"
printf '%s\n' 'throw new AssertionError("lake build of the generated package");' 'root.resolve("scripts/lake.sh")' 'leanDir().resolve("lean-toolchain")' \
  'List.of("sh", "-c", "ulimit -s " + kb + "; exec \"$0\" \"$@\"", exe)' 'Path.of("lean")' 'dir.resolve(".lake/build/bin/main")' > "$lt/Not.java"
nm="$(cd "$lt" && awk "$literal_awk" Must.java | grep -c .)"; nn="$(cd "$lt" && awk "$literal_awk" Not.java | grep -c .)"
rm -rf "$lt"
[ "$nm" = 7 ] && [ "$nn" = 0 ] && ok "the literal rule sees the 7 forms and none of the 6 texts" || fail "the literal rule: $nm of 7 forms seen, $nn of 6 texts seen"

# 2. The helper on plants.
t="$(mktemp -d "${TMPDIR:-/tmp}/review-m8-t5t.XXXXXX")" || exit 2
trap 'rm -rf "$t"' EXIT
t="$(cd "$t" && pwd -P)"
mkdir -p "$t/bin" "$t/classes" "$t/jtmp" "$t/q dir" "$t/pkg dir" "$t/loc"
cat > "$t/bin/lake" <<'SH'
#!/usr/bin/env bash
{ printf 'pwd=%s args=' "$(pwd -P)"; for a in "$@"; do printf '[%s]' "$a"; done; printf '\n'; } >> "$MARKER"
# Round 4 (F5): the physical directory's bytes, in hex (a path of another charset is no UTF-8 text).
{ printf '%s' "$(pwd -P)" | od -An -v -tx1 | tr -d ' \n'; printf '\n'; } >> "$MARKER-pwd"
# Round 3 (F4): for a build, the package's require paths as Lake's process would read them: the TOML decoded, each path resolved
# physically from this process's directory (the package; a relative path is the package's, /proc/self/cwd this process's).
if [ "${1:-}" = build ] && [ -f lakefile.toml ]; then
  python3 -I -c '
import os, sys, tomllib
try:
    with open("lakefile.toml", "rb") as f:
        reqs = tomllib.load(f).get("require", [])
except Exception:
    print("toml-error"); sys.exit(0)
for r in reqs:
    try:
        print("require=" + os.path.realpath(r["path"], strict=True))
    except (OSError, KeyError):
        print("require-missing")
' >> "$MARKER-require" 2>&1
  # Round 4 (F5): the same paths as Lake's bytes resolve them. Lean's strings are UTF-8, so Lake names a path by the UTF-8 of the
  # string it decoded, whatever this process's locale; the result in hex.
  python3 -I -c '
import os, sys, tomllib
try:
    with open("lakefile.toml", "rb") as f:
        reqs = tomllib.load(f).get("require", [])
except Exception:
    print("toml-error"); sys.exit(0)
for r in reqs:
    try:
        print("require=" + os.path.realpath(r["path"].encode("utf-8"), strict=True).hex())
    except (OSError, KeyError, AttributeError):
        print("require-missing")
' >> "$MARKER-require-bytes" 2>&1
fi
echo standin-out
SH
chmod +x "$t/bin/lake"
printf 'def x := 1\n' > "$t/q dir/Query file.lean"
lakefile_lean='import Lake
open Lake DSL

package x

run_cmd Lean.logError "M8_T7_R7_CONFIG_EXECUTED"
'
# mkplant <dir>: the route and the checked configuration of the checkout (no repository: nothing tracked), nothing else.
mkplant() {
  mkdir -p "$1/scripts" "$1/lean/AchatesProof/BuildConfig"
  cp "$root/scripts/lake.sh" "$1/scripts/lake.sh"
  for f in lakefile.toml lake-manifest.json lean-toolchain; do
    cp "$root/lean/$f" "$1/lean/$f"; cp "$root/lean/AchatesProof/BuildConfig/$f" "$1/lean/AchatesProof/BuildConfig/$f"
  done
}
mkplant "$t/clean"
mkdir -p "$t/link-clean"; ln -s "$t/clean/lean" "$t/link-clean/lean"
ln -s "$t/clean" "$t/anc"
mkplant "$t/missing"; rm "$t/missing/scripts/lake.sh"
mkplant "$t/route-dir"; rm "$t/route-dir/scripts/lake.sh"; mkdir "$t/route-dir/scripts/lake.sh"
mkplant "$t/route-dangling"; rm "$t/route-dangling/scripts/lake.sh"; ln -s nowhere-at-all "$t/route-dangling/scripts/lake.sh"
mkplant "$t/route-fifo"; rm "$t/route-fifo/scripts/lake.sh"; mkfifo "$t/route-fifo/scripts/lake.sh"
mkplant "$t/planted-file"; printf '%s' "$lakefile_lean" > "$t/planted-file/lean/lakefile.lean"
mkplant "$t/planted-dir"; mkdir "$t/planted-dir/lean/lakefile.lean"
mkplant "$t/planted-dangling"; ln -s nowhere-at-all "$t/planted-dangling/lean/lakefile.lean"
mkplant "$t/toolchain"; printf x >> "$t/toolchain/lean/lean-toolchain"
mkdir -p "$t/link-dirty"; ln -s "$t/planted-file/lean" "$t/link-dirty/lean"
# F1: a clean lean/ and the route beside a Lean directory of another name that holds the second opinion's lakefile.lean; the run reads
# that directory directly (f1-direct) or through a checkout whose lean is a link to it (f1-link, the form Gradle's <root>/lean reaches).
mkplant "$t/f1-direct"; cp -a "$t/f1-direct/lean" "$t/f1-direct/lean.planted"; printf '%s' "$lakefile_lean" > "$t/f1-direct/lean.planted/lakefile.lean"
mkdir -p "$t/f1-link"; ln -s "$t/f1-direct/lean.planted" "$t/f1-link/lean"
cp -a "$t/f1-direct/lean.planted" "$t/f1-direct/planted-lean"   # round 2: a name that ends in the text lean
# F2 (round 2): the real Lean directory is named lean, but its parent's name ends in a newline: f2/x<newline>/lean holds the second
# opinion's lakefile.lean, a clean f2/x/lean is beside it; the run reads it directly (f2-direct) or through a checkout whose lean is a
# link to it (f2-link). The route's `root="$(cd "$root" && pwd)"` drops the newline and checks f2/x/lean.
nl=$'\n'
mkplant "$t/f2/x"; mkplant "$t/f2/x$nl"; printf '%s' "$lakefile_lean" > "$t/f2/x$nl/lean/lakefile.lean"
mkdir -p "$t/f2-link"; ln -s "$t/f2/x$nl/lean" "$t/f2-link/lean"
# F3 (round 2): a clean f3/lean with the second opinion's lakefile.lean in f3/lean/lean; a JVM in f3 with achates.lean.dir=lean, then
# =/proc/self/cwd/lean: the route resolves -C <dir> again from the process's directory, already dir.
mkplant "$t/f3"; mkdir -p "$t/f3/lean/lean"; printf '%s' "$lakefile_lean" > "$t/f3/lean/lean/lakefile.lean"
# F4 (round 3): the scratch package's lakefile.toml takes the configured Lean directory as the text of a TOML basic string, which
# Lake decodes and resolves in its own process. (escape) the checkout f4/co<backslash>u0041, clean, its lean/ configured as Gradle
# does, the sibling f4/coA planted: the string's escape makes Lake read f4/coA/lean. (quote) the clean f4/q and the planted f4/p,
# configured as f4/p/lean" #/../../q/lean: the JVM resolves it to f4/q/lean (f4/p/lean" # is a directory), the TOML string ends
# at the quote. (proc-cwd-up) the JVM in f3, configured as /proc/self/cwd/../f3/lean: the JVM reads f3/lean, Lake's process (in
# the package under jtmp) reads jtmp/f3/lean, planted.
mkplant "$t/f4/co\\u0041"; mkplant "$t/f4/coA"; printf '%s' "$lakefile_lean" > "$t/f4/coA/lean/lakefile.lean"
mkplant "$t/f4/q"; mkplant "$t/f4/p"; printf '%s' "$lakefile_lean" > "$t/f4/p/lean/lakefile.lean"; mkdir -p "$t/f4/p/lean\" #"
mkplant "$t/jtmp/f3"; printf '%s' "$lakefile_lean" > "$t/jtmp/f3/lean/lakefile.lean"
# F5 (round 4): a JVM whose paths are Latin-1 bytes (LC_ALL=en_US.ISO-8859-1, built here by localedef under LOCPATH) writes the
# path's string into lakefile.toml as UTF-8, and Lake names the path by those bytes. (byte) the clean checkout f5/a/<0xE9>, the
# planted f5/a/<0xC3 0xA9>; (utf8) the clean checkout f5/b/<0xC3 0xA9>, the planted f5/b/<0xC3 0x83 0xC2 0xA9>.
mkplant "$t/f5/a/$(printf '\xe9')"; mkplant "$t/f5/a/$(printf '\xc3\xa9')"; printf '%s' "$lakefile_lean" > "$t/f5/a/$(printf '\xc3\xa9')/lean/lakefile.lean"
mkplant "$t/f5/b/$(printf '\xc3\xa9')"; mkplant "$t/f5/b/$(printf '\xc3\x83\xc2\xa9')"
printf '%s' "$lakefile_lean" > "$t/f5/b/$(printf '\xc3\x83\xc2\xa9')/lean/lakefile.lean"
if ! localedef -i en_US -f ISO-8859-1 "$t/loc/en_US.ISO-8859-1" > "$t/localedef.log" 2>&1; then
  fail "localedef of en_US.ISO-8859-1 (F5's JVM needs it): $(head -3 "$t/localedef.log")"
fi

jflags=(-XX:ActiveProcessorCount=1 -XX:TieredStopAtLevel=1)
if ! javac -J-XX:ActiveProcessorCount=1 -d "$t/classes" "$emit/LeanScratch.java" "$here/tools/Emitted.java" "$here/tools/Probe.java" > "$t/javac.log" 2>&1; then
  fail "javac of LeanScratch.java with the probe: $(head -5 "$t/javac.log")"; exit 1
fi
MARKER="$t/marker" PATH="$t/bin:$PATH" java "${jflags[@]}" -Djava.io.tmpdir="$t/jtmp" -cp "$t/classes" achates.emit.Probe "$t" "$root" > "$t/probe.txt" 2> "$t/probe.err"
rc=$?
[ "$rc" = 0 ] || fail "the probe exited $rc: $(head -5 "$t/probe.err")"
( cd "$t/f3" && MARKER="$t/marker" PATH="$t/bin:$PATH" exec java "${jflags[@]}" -Djava.io.tmpdir="$t/jtmp" -cp "$t/classes" achates.emit.Probe "$t" "$root" relative ) \
  >> "$t/probe.txt" 2> "$t/probe-relative.err"
rc=$?
[ "$rc" = 0 ] || fail "the probe (relative) exited $rc: $(head -5 "$t/probe-relative.err")"
MARKER="$t/marker" PATH="$t/bin:$PATH" LOCPATH="$t/loc" LC_ALL=en_US.ISO-8859-1 java "${jflags[@]}" -Djava.io.tmpdir="$t/jtmp" -cp "$t/classes" \
  achates.emit.Probe "$t" "$root" latin1 >> "$t/probe.txt" 2> "$t/probe-latin1.err"
rc=$?
[ "$rc" = 0 ] || fail "the probe (latin1) exited $rc: $(head -5 "$t/probe-latin1.err")"
if diff "$here/expected/probe.txt" "$t/probe.txt" > "$t/probe.diff"; then
  ok "the helper on $(wc -l < "$t/probe.txt") cases: expected/probe.txt"
else
  fail "the helper differs from expected/probe.txt (< expected, > branch):"; cat "$t/probe.diff"
fi
[ "$bad" = 0 ] && echo "review/M8-T5t: all ok"
exit "$bad"
