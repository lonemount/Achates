#!/usr/bin/env bash
# Reviewer step 0 of M5-mutdeep-f2, round 2 (docs/reviews/M5-mutdeep-f2.md, "Step 0, round 2"): probes of the redesign, MC5 and the amended MC1 to
# MC4. No code of MC5 exists, so each probe runs the tools that a mutant's directory would run, as MC5 (b) to (f) describe it.
#
#   probes2.sh [repo root] [--no-cli]      one foreground run; about 1 to 3 min; no Lean build of lean/
#
# Sections (the record names them):
#   elan      F3: the elan proxy that runs `lake` and `lean` writes $ELAN_HOME/known-projects for each new project directory, in place; two calls at
#             once lose or tear entries; a failed write is ignored. On a private ELAN_HOME of links (the toolchains are read, never written). The
#             host's /cache/elan/known-projects is only read.
#   jvm       F3: a JVM's user.home is the passwd home whatever HOME says, and it writes /tmp/hsperfdata_<user>/<pid> whatever TMPDIR and
#             java.io.tmpdir say.
#   seed      F2: a Lake package whose directory is copied to another root, with its lakefile's `path` rewritten as LeanPackage.write rewrites
#             it, builds against the first root's lean/ (its lake-manifest.json), writes there, and fails once that root is gone; the same copy
#             without its lake-manifest.json builds against its own root's lean/. Tiny packages in the form of LeanPackage.lakefile; their build
#             output, through a pipe, is also MC4's Lake job lines (N3).
#   tripwire  F4: what `git --no-optional-locks status --porcelain=v1 -uall` and (path, size, mtime, inode) do not see: a commit, a merge, a
#             reset, an ignored file, a rename away and back. On a scratch repository.
#   cli       F3: one `achates diff` over one generated program, with HOME, TMPDIR, XDG_CACHE_HOME and java.io.tmpdir in its own directory,
#             stopped by tools/Pause.java on entering LeanBuild.prepare (before any Lean build): what it wrote outside its directory. Needs the
#             CLI install; skipped with --no-cli.
#
# Scratch: build/rv2md2-<pid>-<time>/ (a new directory each run). Record: <scratch>/record.txt (also on stdout).
set -euo pipefail
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
repo="$here/../../../.."
cli_on=1
for a in "$@"; do
  case "$a" in
    --no-cli) cli_on=0 ;;
    *) repo="$a" ;;
  esac
done
repo="$(cd "$repo" && pwd)"
bash "$repo/scripts/lake.sh" --root "$repo" --check || exit 1
work="$repo/build/rv2md2-$$-$(date +%s)"
mkdir -p "$work"
toolchain="$(cat "$repo/lean/lean-toolchain")"
elan_real="${ELAN_HOME:-$HOME/.elan}"
norm() { sed -e "s|$work|<work>|g" -e "s|$repo|<repo>|g"; }
say() { printf '%s\n' "$*"; }
exec > >(tee "$work/record.txt") 2>&1

# ---------------------------------------------------------------- elan
say "== elan: $(elan --version 2>/dev/null | head -1); the proxies in $elan_real/bin are one binary: $(ls -i "$elan_real/bin" | awk '{print $1}' | sort -u | wc -l) inode(s)"
E="$work/elan"
mkdir -p "$E/bin"
cp "$elan_real/bin/elan" "$E/bin/elan"
ln -s elan "$E/bin/lake"
ln -s "$elan_real/toolchains" "$E/toolchains"
cp "$elan_real/settings.toml" "$E/"
newproj() { mkdir -p "$1"; printf '%s\n' "$toolchain" > "$1/lean-toolchain"; }
call() { (cd "$1" && ELAN_HOME="$E" "$E/bin/lake" --version > /dev/null 2>&1) && echo 0 || echo $?; }
K="$E/known-projects"
newproj "$work/p/one"
say "(i) one \`lake --version\` in a new project directory: exit $(call "$work/p/one"); known-projects now has $(grep -c . "$K") line(s): $(norm < "$K" | tr '\n' ' ')"
chmod 444 "$K"
newproj "$work/p/ro-file"
say "(ii) known-projects read only: exit $(call "$work/p/ro-file"); the new directory recorded: $(grep -c 'ro-file' "$K" || true) (the failed write is ignored)"
chmod 644 "$K"
ino0="$(stat -c %i "$K")"
chmod 555 "$E"
newproj "$work/p/ro-dir"
r="$(call "$work/p/ro-dir")"
chmod 755 "$E"
say "(iii) ELAN_HOME read only, the file writable: exit $r; recorded: $(grep -c 'ro-dir' "$K" || true); inode before $ino0, after $(stat -c %i "$K") (written in place, not by a rename)"
# (iv) two writers at once, on a file of 20,000 lines of about 90 bytes (the host's has about 2,200 after a few weeks; under MC5 every mutant adds
# its root and each package it builds)
[ -z "$(tail -c1 "$K")" ] || echo >> "$K"   # elan writes no newline after the last line
awk 'BEGIN { for (i = 0; i < 20000; i++) printf "/prefill/%05d/%s\n", i, "home/someone/projects/codetrans/achates/wt/some-task/build/fixtures-lean/javac/java/spec/x" }' >> "$K"
n=100
for side in a b; do for i in $(seq -w 1 $n); do newproj "$work/race/$side$i"; done; done
race() { local side=$1 i fails=0; for i in $(seq -w 1 $n); do [ "$(call "$work/race/$side$i")" = 0 ] || fails=$((fails + 1)); done; echo "$fails" > "$work/race.$side.fails"; }
race a & pa=$!
race b & pb=$!
wait "$pa" "$pb"
lost=0; for side in a b; do for i in $(seq -w 1 $n); do grep -qxF "$work/race/$side$i" "$K" || lost=$((lost + 1)); done; done
prefill_lost=$((20000 - $(grep -cE '^/prefill/[0-9]{5}/home/someone/projects/codetrans/achates/wt/some-task/build/fixtures-lean/javac/java/spec/x$' "$K" || true)))
torn="$(grep -vE '^/prefill/[0-9]{5}/home/someone/projects/codetrans/achates/wt/some-task/build/fixtures-lean/javac/java/spec/x$' "$K" | grep -vxF -f <(printf '%s\n' "$work/p/one" "$work/p/ro-dir"; for s in a b; do for i in $(seq -w 1 $n); do printf '%s\n' "$work/race/$s$i"; done; done) | grep -c . || true)"
say "(iv) two loops of $n calls each, at once, each call in a new directory: failed calls a=$(cat "$work/race.a.fails") b=$(cat "$work/race.b.fails"); of the $((2 * n)) new directories $lost not recorded; of the 20,000 lines before, $prefill_lost lost; $torn line(s) that are no path written (torn)"
H="$elan_real/known-projects"
if [ -f "$H" ]; then
  say "(v) the host's $H (read only here): $(wc -l < "$H" | tr -d ' ') lines, $(wc -c < "$H" | tr -d ' ') bytes; lines under a RunCatalog scratch (achates-mutants-): $(grep -c 'achates-mutants-' "$H" || true); under a diff-root or jp-root: $(grep -cE '/(diff-root|jp-root)(/|$)' "$H" || true); a fixture pack or a generated chunk: $(grep -cE '/build/(fixtures-lean|gen)/' "$H" || true)"
  torn_host() { awk '$0 == "" || $0 !~ /^\// || gsub(/projects\/codetrans/, "&") > 1 || index(substr($0, 2), "/tmp/") > 0' "$H"; }
  say "    lines that are empty or not one path (no leading /, or a second checkout or /tmp path inside): $(torn_host | wc -l | tr -d ' '); the non-empty ones, cut at 160 bytes:"
  torn_host | grep . | head -3 | cut -c1-160 | sed 's/^/      /' || true
fi

# ---------------------------------------------------------------- jvm
J="$work/jvm"
mkdir -p "$J/home" "$J/tmp" "$J/cache"
cat > "$J/Sleep.java" <<'EOF'
public class Sleep {
  public static void main(String[] a) throws Exception {
    System.out.println("user.home=" + System.getProperty("user.home") + " java.io.tmpdir=" + System.getProperty("java.io.tmpdir") + " pid=" + ProcessHandle.current().pid());
    System.out.flush();
    Thread.sleep(2500);
  }
}
EOF
javac -d "$J" "$J/Sleep.java"
HOME="$J/home" TMPDIR="$J/tmp" XDG_CACHE_HOME="$J/cache" java -XX:ActiveProcessorCount=1 -Djava.io.tmpdir="$J/tmp" -cp "$J" Sleep > "$J/out.txt" &
jp=$!
for _ in $(seq 1 50); do [ -s "$J/out.txt" ] && break; sleep 0.1; done
pid="$(sed -n 's/.*pid=//p' "$J/out.txt")"
perf="$(ls "/tmp/hsperfdata_$(id -un)/$pid" 2>/dev/null || echo absent)"
wait "$jp"
say "== jvm: HOME, TMPDIR, XDG_CACHE_HOME and -Djava.io.tmpdir in its own directory"
say "$(norm < "$J/out.txt")"
say "while it ran: /tmp/hsperfdata_$(id -un)/<pid>: $( [ "$perf" = absent ] && echo absent || echo present ); its own home, tmp and cache hold $(find "$J/home" "$J/tmp" "$J/cache" -mindepth 1 | wc -l) file(s)"

# ---------------------------------------------------------------- seed
S="$work/seed"
lakefile() {   # LeanPackage.lakefile(leanDir), with BUILD_SETTINGS, at bf7b6392
  cat <<EOF
name = "gen"
defaultTargets = ["main"]
leanOptions = { autoImplicit = false, compiler.reuse = false }
moreLeancArgs = ["-fno-inline-functions"]

[[require]]
name = "Achates"
path = "$1"

[[lean_lib]]
name = "Gen"
roots = ["Types", "Consts", "Funs", "Bridge"]

[[lean_exe]]
name = "main"
root = "Main"
EOF
}
mklib() {   # dir answer: a stand-in for lean/ (package Achates, library AchatesExec)
  mkdir -p "$1"
  printf '%s\n' "$toolchain" > "$1/lean-toolchain"
  printf 'name = "Achates"\ndefaultTargets = ["AchatesExec"]\nleanOptions = { autoImplicit = false }\n\n[[lean_lib]]\nname = "AchatesExec"\n' > "$1/lakefile.toml"
  printf 'def answer : Nat := %s\n' "$2" > "$1/AchatesExec.lean"
}
mkpkg() {   # dir leanDir: a package as LeanPackage.write writes it (five modules, lakefile.toml, lean-toolchain)
  mkdir -p "$1"
  lakefile "$2" > "$1/lakefile.toml"
  printf '%s\n' "$toolchain" > "$1/lean-toolchain"
  echo 'def t : Nat := 0' > "$1/Types.lean"
  echo 'def c : Nat := 0' > "$1/Consts.lean"
  printf 'import AchatesExec\ndef f : Nat := answer\n' > "$1/Funs.lean"
  echo 'def b : Nat := 0' > "$1/Bridge.lean"
  printf 'import Funs\ndef main : IO Unit := IO.println s!"answer={f}"\n' > "$1/Main.lean"
}
lk() { (cd "$1" && lake build 2>&1 | cat; exit "${PIPESTATUS[0]}") | norm | sed 's/([0-9.]*m\?s)/(<t>)/'; }
lkx() { local x=0; (cd "$1" && lake build > "$work/lk.out" 2>&1) || x=$?; norm < "$work/lk.out" | sed 's/([0-9.]*m\?s)/(<t>)/'; echo "lake exit $x"; }
mandir() { tr -d '\n ' < "$1/lake-manifest.json" | sed -n 's/.*"dir":"\([^"]*\)".*/\1/p' | norm; }
objs() { find "$1/.lake" -type f -name '*.o*' -printf '%P %i %T@\n' 2>/dev/null | sort; }
say "== seed: A and B are two roots, each with its own lean/ (answer 1 in A, 2 in B); the package directory is made and built in A"
mklib "$S/A/lean" 1
mklib "$S/B/lean" 2
say "-- lake build in A/lean, output through a pipe (MC4's Lake job lines):"; lk "$S/A/lean"
lk "$S/B/lean" > /dev/null
mkpkg "$S/A/build/pkg" "$S/A/lean"
say "-- lake build of the package in A, through a pipe:"; lk "$S/A/build/pkg"
say "A's package runs: $("$S/A/build/pkg/.lake/build/bin/main"); its lake-manifest.json names: $(mandir "$S/A/build/pkg")"
say "-- the package directory copied to B (cp -a A/build B/build), its lakefile's path rewritten to B/lean, as LeanPackage.write does:"
cp -a "$S/A/build" "$S/B/build"
lakefile "$S/B/lean" > "$S/B/build/pkg/lakefile.toml"
grep '^path' "$S/B/build/pkg/lakefile.toml" | norm
objs "$S/A/lean" > "$work/objs.before"
lk "$S/B/build/pkg"
say "B's package runs: $("$S/B/build/pkg/.lake/build/bin/main") (1 is A's lean/, 2 would be B's); its lake-manifest.json names: $(mandir "$S/B/build/pkg")"
say "-- a module of B's package changed (as a patched emitter writes it: answer + 10), and A's object of AchatesExec removed:"
printf 'import AchatesExec\ndef f : Nat := answer + 10\n' > "$S/B/build/pkg/Funs.lean"
find "$S/A/lean/.lake" -name 'AchatesExec.c.o*' -delete
lk "$S/B/build/pkg"
say "B's package runs: $("$S/B/build/pkg/.lake/build/bin/main") (11: built against A's lean/; 12 would be B's)"
say "A/lean/.lake objects before and after B's build (path inode mtime):"
objs "$S/A/lean" > "$work/objs.after"
diff "$work/objs.before" "$work/objs.after" | sed 's/^/    /' || true
say "-- A's root removed (as a stand-in's directory is removed when it ends), B's package built again:"
mv "$S/A" "$S/A.gone"
printf 'import AchatesExec\ndef f : Nat := answer + 20\n' > "$S/B/build/pkg/Funs.lean"
lkx "$S/B/build/pkg"
mv "$S/A.gone" "$S/A"
say "-- control: the same package written fresh in B (no copied .lake or manifest):"
mkpkg "$S/B/build2/pkg" "$S/B/lean"
lk "$S/B/build2/pkg" > /dev/null
say "B's fresh package runs: $("$S/B/build2/pkg/.lake/build/bin/main"); its lake-manifest.json names: $(mandir "$S/B/build2/pkg")"
say "-- C: a root whose lean/ is a copy of A's (same content); A's package directory copied in, lakefile rewritten, lake-manifest.json removed:"
cp -a "$S/A/lean" "$S/C.lean.tmp"
mkdir -p "$S/C"
mv "$S/C.lean.tmp" "$S/C/lean"
cp -a "$S/A/build" "$S/C/build"
lakefile "$S/C/lean" > "$S/C/build/pkg/lakefile.toml"
rm "$S/C/build/pkg/lake-manifest.json"
lk "$S/C/build/pkg"
say "C's package runs: $("$S/C/build/pkg/.lake/build/bin/main"); its lake-manifest.json names: $(mandir "$S/C/build/pkg") (the jobs it ran are listed above)"

# ---------------------------------------------------------------- tripwire
T="$work/tripwire"
g() { git -C "$T/co" -c core.hooksPath=/dev/null -c user.name=probe -c user.email=probe@example.invalid -c init.defaultBranch=main "$@"; }
mkdir -p "$T/co"
g init -q
printf 'lean/.lake/\n' > "$T/co/.gitignore"
mkdir -p "$T/co/lean" "$T/co/frontend/lift"
echo 'def x : Nat := 1' > "$T/co/lean/A.lean"
echo 'class L { int f() { return 1; } }' > "$T/co/frontend/lift/L.java"
g add -A
g commit -qm base
g checkout -q -b other
echo 'class L { int f() { return 3; } }' > "$T/co/frontend/lift/L.java"
g commit -qam other
g checkout -q main
st() { g --no-optional-locks status --porcelain=v1 -uall | sha256sum | cut -c1-16; }
src() { sha256sum < "$T/co/frontend/lift/L.java" | cut -c1-16; }
say "== tripwire: a scratch checkout; the state is \`git --no-optional-locks status --porcelain=v1 -uall\`"
base="$(st)"
say "baseline: status $base, L.java $(src)"
echo 'class L { int f() { return 2; } }' > "$T/co/frontend/lift/L.java"
say "(a) L.java edited, before a commit:      status $(st), L.java $(src)"
g commit -qam edit
say "    the same edit committed:              status $(st), L.java $(src)"
g merge -q --no-edit -X theirs other > /dev/null 2>&1 || true
say "(b) a merge of another branch:           status $(st), L.java $(src)"
g reset -q --hard HEAD~2
say "(c) reset --hard to two commits back:    status $(st), L.java $(src)"
mkdir -p "$T/co/lean/.lake/build/lib/lean"
echo one > "$T/co/lean/.lake/build/lib/lean/A.olean"
s1="$(st)"
echo two-two > "$T/co/lean/.lake/build/lib/lean/A.olean"
say "(d) an ignored file (lean/.lake/.../A.olean) written, then rewritten: status $s1, then $(st)"
mkdir -p "$T/shared"
echo 'frozen' > "$T/shared/f"
stat1="$(stat -c '%n %s %.9Y %i' "$T/shared/f" | norm)"
mv "$T/shared/f" "$T/shared/f.away"
seen="$( [ -e "$T/shared/f" ] && echo present || echo absent )"
mv "$T/shared/f.away" "$T/shared/f"
stat2="$(stat -c '%n %s %.9Y %i' "$T/shared/f" | norm)"
say "(e) a file of shared/ renamed away and back: (path size mtime inode) $stat1 / $stat2; a reader between the two saw it $seen"

# ---------------------------------------------------------------- cli
if [ "$cli_on" = 1 ]; then
  cliexe="$repo/frontend/cli/build/install/achates/bin/achates"
  if [ ! -x "$cliexe" ]; then
    say "== cli: skipped, no CLI install (bin/achates --version once)"
  else
    C="$work/cli"
    R="$C/root"
    mkdir -p "$R/tests" "$C/home" "$C/tmp" "$C/cache" "$C/store"
    cp -a "$repo/lean" "$R/lean"
    for p in "$repo"/* "$repo"/.[!.]*; do
      [ -e "$p" ] || continue
      n="$(basename "$p")"
      case "$n" in lean|build|tests|.git|.achates-cache|.gradle|.gradle-user) continue ;; esac
      ln -s "$p" "$R/$n"
    done
    for p in "$repo"/tests/*; do ln -s "$p" "$R/tests/$(basename "$p")"; done
    port=$((20000 + $$ % 20000))
    stamp="$C/stamp"
    touch "$stamp"
    sleep 1
    perfdir="/tmp/hsperfdata_$(id -un)"
    ls "$perfdir" 2>/dev/null | sort > "$C/perf.before" || true
    ( cd "$C" && HOME="$C/home" TMPDIR="$C/tmp" XDG_CACHE_HOME="$C/cache" \
      ACHATES_OPTS="-agentlib:jdwp=transport=dt_socket,server=y,suspend=y,address=127.0.0.1:$port,quiet=y -XX:ActiveProcessorCount=1 -Djava.io.tmpdir=$C/tmp" \
      exec setsid "$cliexe" diff --root "$R" --no-fixtures --generated 1 --gen-chunk 1 --method all --profile smoke --jobs 1 --mutation-rows \
        --cache "$C/store" ) > "$C/diff.out" 2>&1 &
    cpid=$!
    java -XX:ActiveProcessorCount=1 "$here/tools/Pause.java" "$port" achates.cli.LeanBuild prepare "$C/paused" "$C/go" > "$C/pause.log" 2>&1 &
    ppid=$!
    for _ in $(seq 1 9000); do [ -s "$C/paused" ] && break; kill -0 "$cpid" 2>/dev/null || break; sleep 0.1; done
    jvm="$(ls "$perfdir" 2>/dev/null | sort | comm -13 "$C/perf.before" - | tr '\n' ' ')"
    say "== cli: one \`achates diff\` (one generated program), HOME, TMPDIR, XDG_CACHE_HOME and java.io.tmpdir in its own directory, cwd its own"
    say "stopped at: $(norm < "$C/paused" 2>/dev/null || echo 'not reached')"
    say "new entries in $perfdir while it ran (this command's JVMs among them): ${jvm:-none}"
    say "its own home, tmp and cache: $(find "$C/home" "$C/tmp" "$C/cache" -mindepth 1 | norm | tr '\n' ' ')"
    pwhome="$(getent passwd "$(id -u)" | cut -d: -f6)"
    say "under the passwd home $pwhome, newer than the start, outside .claude*: $(find "$pwhome" -xdev \( -name '.claude*' -prune \) -o \( -type f -newer "$stamp" -print \) 2>/dev/null | head -20 | tr '\n' ' ')"
    say "under <repo> outside build/ and the root, newer than the start: $(find "$repo" -xdev \( -path "$repo/build" -o -path "$repo/.git" -o -name '.claude*' \) -prune -o -newer "$stamp" -type f -print 2>/dev/null | norm | head -20 | tr '\n' ' ')"
    touch "$C/go"
    x=0; wait "$cpid" || x=$?
    wait "$ppid" 2>/dev/null || true
    say "exit $x (3: ended by Pause at prepare, before any Lean build)"
  fi
fi
say "probes2: record in $(echo "$work" | norm)/record.txt"
