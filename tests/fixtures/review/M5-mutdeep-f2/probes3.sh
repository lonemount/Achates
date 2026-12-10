#!/usr/bin/env bash
# Reviewer step 0 of M5-mutdeep-f2, round 3 (docs/reviews/M5-mutdeep-f2.md, "Step 0, round 3"): probes of round 3's form, MC5 (a) to (g) and
# S1 to S7. No code of MC5 exists, so each probe makes what MC5 (a) to (d) describe by hand and runs today's tools in it.
#
#   probes3.sh [repo root] [--no-run]      one foreground run; about 35 CPU s, 0.5 to 1 min; one cold Lean build of lean/ (section run)
#
# Sections (the record names them):
#   key    the verdict memo's code key against what the commands read: RunCatalog.codeKey and statusKey (compiled from mutation/RunCatalog.java)
#          beside the CLI's Milestone.current, on a scratch git checkout: a pin under corpora/regression/, a STATUS.md paragraph that names
#          `**Milestone:** M6` above the token line, a token line with two spaces.
#   link   a listed symbolic link: `git ls-files -z -co --exclude-standard` lists it, a copy that keeps links (cp -a, tar) keeps it in shared/tree,
#          a root made by MC5 (b) passes MC5 (c) as written, the code key is read through it at the snapshot, and a change outside reaches
#          a reader and Lake after the snapshot.
#   env    MC5 (d)'s environment: the names of the toolchain's bin/ that come before /usr/bin; what `lake env` sets; which stream Lake's job
#          lines go to; what a build writes outside its package.
#   run    a snapshot of this checkout (MC5 (a)), a root made from it (MC5 (b)) and checked as MC5 (c) says, and one `achates diff` in it with
#          MC5 (d)'s environment, through the cold Lean build, the worker JVM and the model; then the same command with a pin under
#          corpora/regression/. What it wrote outside its directory, its peak memory. Skipped with --no-run.
#
# Scratch: build/rv3md2-<pid>-<time>/ (a new directory each run; parts are made read only, so remove it with chmod -R u+w first).
# Record: <scratch>/record.txt (also on stdout).
set -euo pipefail
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
repo="$here/../../../.."
run_on=1
for a in "$@"; do
  case "$a" in
    --no-run) run_on=0 ;;
    *) repo="$a" ;;
  esac
done
repo="$(cd "$repo" && pwd)"
bash "$repo/scripts/lake.sh" --root "$repo" --check || exit 1
work="$repo/build/rv3md2-$$-$(date +%s)"
mkdir -p "$work"
toolchain="$(cat "$repo/lean/lean-toolchain")"
elan_real="${ELAN_HOME:-$HOME/.elan}"
tcname="$(printf '%s' "$toolchain" | sed -e 's|/|--|' -e 's|:|---|')"
TC="$elan_real/toolchains/$tcname"
JH="$(dirname "$(dirname "$(readlink -f "$(command -v java)")")")"
install="$repo/frontend/cli/build/install/achates"
pwhome="$(getent passwd "$(id -u)" | cut -d: -f6)"
norm() { sed -e "s|$work|<work>|g" -e "s|$repo|<repo>|g" -e "s|$TC|<toolchain>|g" -e "s|$JH|<jdk>|g"; }
say() { printf '%s\n' "$*"; }
exec > >(tee "$work/record.txt") 2>&1

# MC5 (d)'s environment for a directory of its own ($1), and nothing else. JAVA_OPTS adds -XX:ActiveProcessorCount=1 to the form's two options
# (one JVM per core here); the CLI's JVM is the only one that reads it.
fixed() {
  local own="$1"; shift
  mkdir -p "$own/elan" "$own/home" "$own/cache" "$own/config" "$own/tmp" "$own/store"
  chmod 555 "$own/elan"
  env -i PATH="$TC/bin:$JH/bin:/usr/local/bin:/usr/bin:/bin" JAVA_HOME="$JH" ELAN_HOME="$own/elan" HOME="$own/home" XDG_CACHE_HOME="$own/cache" \
    XDG_CONFIG_HOME="$own/config" TMPDIR="$own/tmp" JAVA_OPTS="-Duser.home=$own/home -Djava.io.tmpdir=$own/tmp -XX:ActiveProcessorCount=1" \
    GIT_CEILING_DIRECTORIES="$own" ACHATES_CACHE="$own/store" ACHATES_NO_REBUILD=1 LANG="${LANG:-C.UTF-8}" "$@"
}
owned() { find "$1/elan" "$1/home" "$1/cache" "$1/config" "$1/tmp" -mindepth 1 2>/dev/null | norm | sed "s|^|      |" | head -12; }
g() { git -C "$1" -c core.hooksPath=/dev/null -c user.name=probe -c user.email=probe@example.invalid -c init.defaultBranch=main "${@:2}"; }

say "== probes3: toolchain $toolchain at $(echo "$TC" | norm) (by elan's naming, elan not run); jdk $(echo "$JH" | norm); $(nproc) cores; load $(cut -d' ' -f1-3 /proc/loadavg)"
[ -x "$TC/bin/lake" ] || { say "no toolchain at $TC"; exit 2; }

# ---------------------------------------------------------------- key
K="$work/key"
mkdir -p "$K/rc"
javac -nowarn -d "$K/rc" "$repo/mutation/RunCatalog.java" 2>&1 | grep -v '^Note:' || true
javac -cp "$K/rc:$install/lib/fixture-0.1.0.jar" -d "$K/rc" "$here/tools/Key3.java"
key3() { java -XX:ActiveProcessorCount=1 -XX:TieredStopAtLevel=1 -cp "$K/rc:$install/lib/*" Key3 "$@"; }
co="$K/co"
mkdir -p "$co/frontend/lift" "$co/lean"
printf 'class L { int f() { return 1; } }\n' > "$co/frontend/lift/L.java"
printf '[versions]\n' > "$co/versions.toml"
printf '%s\n' "$toolchain" > "$co/lean/lean-toolchain"
cp "$repo/STATUS.md" "$co/STATUS.md"
g "$co" init -q
g "$co" add -A
g "$co" commit -qm base
say "== key: RunCatalog.codeKey on a scratch checkout (its CODE_ROOTS: frontend lean tests ... versions.toml; this repo's STATUS.md)"
k0="$(key3 code "$co")"
say "(a) base: codeKey $k0; the CLI's milestone (Milestone.current) $(key3 milestone "$co")"
mkdir -p "$co/corpora/regression"
printf '{"v":"achates-value/0.1","args":[true,false]}\n' > "$co/corpora/regression/review.Bools_mix_ZZ_Z.ndjson"
say "    a pin corpora/regression/review.Bools_mix_ZZ_Z.ndjson added, untracked: codeKey $(key3 code "$co")"
g "$co" add -A; g "$co" commit -qm pin
say "    the pin committed: codeKey $(key3 code "$co") (the differential reads <root>/corpora/regression: DiffCommand.java:226, DiffUnits.java:104)"
cp "$co/STATUS.md" "$K/status.a"
{ printf '%s\n\n' '**Checkpoint C1, the hand-off** (an illustration of a paragraph written at the top, as STATUS.md'"'"'s paragraphs are): C1'"'"'s step 4 sets `**Milestone:** M6`, and M6-S1 empties "Tasks in progress".'; cat "$K/status.a"; } > "$co/STATUS.md"
say "(b) STATUS.md with that paragraph above its token line: codeKey $(key3 code "$co"); statusKey $(key3 status "$co/STATUS.md") against $(key3 status "$K/status.a") before; the CLI's milestone $(key3 milestone "$co")"
sed 's/^\*\*Milestone:\*\* M5 /**Milestone:**  M5 /' "$K/status.a" > "$co/STATUS.md"
c5="$(key3 code "$co")"; s5="$(key3 status "$co/STATUS.md")"; m5="$(key3 milestone "$co")"
sed 's/^\*\*Milestone:\*\* M5 /**Milestone:**  M6 /' "$K/status.a" > "$co/STATUS.md"
say "(c) the token line written with two spaces, \`**Milestone:**  M5\` then \`**Milestone:**  M6\`: codeKey $c5 then $(key3 code "$co"); statusKey $s5 then $(key3 status "$co/STATUS.md"); the CLI's milestone $m5 then $(key3 milestone "$co")"

# ---------------------------------------------------------------- link
L="$work/link"
lco="$L/co"
out="$L/outside"
mkdir -p "$lco/tests/values" "$lco/lean/AchatesExec" "$lco/build" "$out/dir"
printf '**/build/\nlean/.lake/\n' > "$lco/.gitignore"
printf '[versions]\n' > "$lco/versions.toml"
printf '{"line":"tracked"}\n' > "$lco/tests/values/v.ndjson"
printf '%s\n' "$toolchain" > "$lco/lean/lean-toolchain"
printf 'name = "Achates"\ndefaultTargets = ["main"]\nleanOptions = { autoImplicit = false }\n\n[[lean_lib]]\nname = "AchatesExec"\n\n[[lean_exe]]\nname = "main"\nroot = "Main"\n' > "$lco/lean/lakefile.toml"
printf 'import AchatesExec.Linked\ndef answer : Nat := linkedV\n' > "$lco/lean/AchatesExec.lean"
printf 'import AchatesExec\ndef main : IO Unit := IO.println s!"answer={answer}"\n' > "$lco/lean/Main.lean"
g "$lco" init -q; g "$lco" add -A; g "$lco" commit -qm base
printf '{"line":"outside, one"}\n' > "$out/v2.ndjson"
printf '{"line":"build output, one"}\n' > "$lco/build/out.ndjson"
printf 'def linkedV : Nat := 1\n' > "$out/Linked.lean"
printf 'x\n' > "$out/dir/inside.txt"
ln -s "$out/v2.ndjson" "$lco/tests/values/linked.ndjson"
ln -s "$lco/build/out.ndjson" "$lco/tests/values/built.ndjson"
ln -s "$out/dir" "$lco/tests/extra"
ln -s "$out/Linked.lean" "$lco/lean/AchatesExec/Linked.lean"
say "== link: a scratch checkout with four untracked links (two in tests/values, one to a directory, one module of lean/)"
say "the listing (git ls-files -z -co --exclude-standard): $(g "$lco" ls-files -z -co --exclude-standard | tr '\0' ' ')"
S="$L/scratch"
mkdir -p "$S/shared/tree"
g "$lco" ls-files -z -co --exclude-standard | (cd "$lco" && tar --null -T - -cf -) | tar -xf - -C "$S/shared/tree"
chmod -R a-w "$S/shared/tree"
say "the snapshot, copied with tar (cp -a keeps links the same way) and made read only (chmod -R a-w); its links:"
find "$S/shared/tree" -type l -printf '%P -> %l\n' | norm | sort | sed 's/^/    /'
R="$S/m/x/root"
mkdir -p "$R/build"
cp -a "$S/shared/tree/lean" "$R/lean"
chmod -R u+w "$R/lean"   # cp -a kept the snapshot's modes; chmod -R does not follow the links it meets
for p in "$S/shared/tree"/* "$S/shared/tree"/.[!.]*; do
  [ -e "$p" ] || [ -L "$p" ] || continue
  n="$(basename "$p")"
  case "$n" in lean|build) continue ;; esac
  ln -s "$p" "$R/$n"
done
say "a root made by MC5 (b), and MC5 (c) as written:"
say "  lean/ holds exactly the files of shared/tree/lean (diff -r --no-dereference): $(diff -r --no-dereference "$S/shared/tree/lean" "$R/lean" > /dev/null && echo yes || echo no); build/ empty: $( [ -z "$(ls -A "$R/build")" ] && echo yes || echo no)"
say "  a copied file of lean/ that names the checkout or the scratch directory (grep -rlF): $(grep -rlF -e "$lco" -e "$S" "$R/lean" 2>/dev/null | norm | tr '\n' ' ')none other"
say "  the root's own links, each into shared/tree: $(for l in "$R"/* "$R"/.[!.]*; do [ -L "$l" ] || continue; case "$(readlink "$l")" in "$S/shared/tree/"*) printf '%s ' "$(basename "$l")" ;; *) printf '%s(OUTSIDE) ' "$(basename "$l")" ;; esac; done)"
say "  every link under the root that a walk without following links sees (find -type l): $(find "$R" -type l -printf '%P -> %l; ' | norm)"
printf 'tests/values/linked.ndjson\ntests/values/built.ndjson\ntests/values/v.ndjson\n' > "$L/rels"
h1="$(key3 hash "$S/shared/tree" "$L/rels")"
say "the code key's hash of the three files of tests/values over shared/tree (RunCatalog.hashFiles), at the snapshot: $h1; a reader in the root sees: $(cat "$R/tests/values/linked.ndjson") $(cat "$R/tests/values/built.ndjson")"
say "  writable through the root although shared/tree is read only: linked.ndjson $( [ -w "$R/tests/values/linked.ndjson" ] && echo yes || echo no), built.ndjson $( [ -w "$R/tests/values/built.ndjson" ] && echo yes || echo no), v.ndjson $( [ -w "$R/tests/values/v.ndjson" ] && echo yes || echo no)"
lk() { fixed "$L/own" bash -c 'cd "$1" && lake build 2>&1 | cat; exit "${PIPESTATUS[0]}"' _ "$1" | norm | sed 's/([0-9.]*m\?s)/(<t>)/'; }
say "-- lake build in the root's lean/ (MC5 (d)'s environment, the toolchain's own lake):"
lk "$R/lean" | sed 's/^/    /'
say "    main: $("$R/lean/.lake/build/bin/main")"
printf '{"line":"outside, two"}\n' > "$out/v2.ndjson"
printf '{"line":"build output, two"}\n' > "$lco/build/out.ndjson"
printf 'def linkedV : Nat := 2\n' > "$out/Linked.lean"
say "-- after the snapshot, the outside file, the checkout's ignored build/out.ndjson and the outside module change:"
say "the same hash over shared/tree now: $(key3 hash "$S/shared/tree" "$L/rels") (the run keeps $h1); a reader in the root sees: $(cat "$R/tests/values/linked.ndjson") $(cat "$R/tests/values/built.ndjson")"
say "-- lake build in the root's lean/ again:"
lk "$R/lean" | sed 's/^/    /'
say "    main: $("$R/lean/.lake/build/bin/main"); the files of the root's .lake/ that name Linked.lean: $(grep -rhoE '"[^"]*Linked\.lean"' "$R/lean/.lake" 2>/dev/null | sort -u | norm | tr '\n' ' ')"

# ---------------------------------------------------------------- env
E="$work/env"
mkdir -p "$E/pkg"
say "== env: MC5 (d)'s PATH puts the toolchain's bin/ first"
shadow=""
for b in "$TC"/bin/*; do n="$(basename "$b")"; for d in "$JH/bin" /usr/local/bin /usr/bin /bin; do [ -e "$d/$n" ] && shadow="$shadow $n(over $(echo "$d" | norm))"; done; done
say "the toolchain's bin/: $(ls "$TC/bin" | tr '\n' ' '); names that come before another of the same name on PATH:${shadow:- none}"
printf '%s\n' "$toolchain" > "$E/pkg/lean-toolchain"
printf 'name = "p"\ndefaultTargets = ["P"]\n\n[[lean_lib]]\nname = "P"\n' > "$E/pkg/lakefile.toml"
printf 'def p : Nat := 1\n' > "$E/pkg/P.lean"
touch "$E/stamp"; sleep 1
say "what \`lake env\` sets, in a package, with MC5 (d)'s environment (the variables that name a place):"
fixed "$E/own" bash -c 'cd "$1" && lake env env' _ "$E/pkg" | grep -E '=.*/' | grep -vE '^(PATH|JAVA_OPTS)=' | norm | sort | sed 's/^/    /'
say "    PATH: $(fixed "$E/own" bash -c 'cd "$1" && lake env printenv PATH' _ "$E/pkg" | norm)"
fixed "$E/own" bash -c 'cd "$1" && lake build > "$2/o.txt" 2> "$2/e.txt"' _ "$E/pkg" "$E"
say "Lake's job lines, its output a pipe or a file: on standard output $(grep -c 'Built' "$E/o.txt" || true), on standard error $(grep -c 'Built' "$E/e.txt" || true): $(norm < "$E/o.txt" | sed 's/([0-9.]*m\?s)/(<t>)/' | tr '\n' ' ')"
say "after the builds: the private elan, home, cache, config and tmp hold: $(owned "$E/own" | tr -s ' ' | tr '\n' ' ')(end); files of the toolchain newer than the start: $(find "$TC" -newer "$E/stamp" -type f 2>/dev/null | wc -l)"

# ---------------------------------------------------------------- run
if [ "$run_on" = 1 ]; then
  [ -x "$install/bin/achates" ] || { say "== run: skipped, no CLI install (bin/achates --version once)"; exit 0; }
  [ -d "$repo/build/fixtures/javac" ] || { say "== run: skipped, no build/fixtures"; exit 0; }
  W="$work/run"
  mkdir -p "$W/shared/tree"
  t0=$(date +%s.%N)
  (cd "$repo" && git ls-files -z -co --exclude-standard | tar --null -T - -cf -) | tar -xf - -C "$W/shared/tree"
  t1=$(date +%s.%N)
  cp -a "$install" "$W/shared/cli"
  cp -a "$repo/build/fixtures" "$W/shared/fixtures"
  t2=$(date +%s.%N)
  chmod -R a-w "$W/shared"
  t3=$(date +%s.%N)
  say "== run: snapshot of this checkout: $(cd "$repo" && git ls-files -z -co --exclude-standard | tr -cd '\0' | wc -c) listed files, $(du -sm "$W/shared/tree" | cut -f1) MB, copied in $(awk "BEGIN{printf \"%.1f\", $t1-$t0}") s; install and built fixtures $(du -sm "$W/shared/cli" | cut -f1)+$(du -sm "$W/shared/fixtures" | cut -f1) MB in $(awk "BEGIN{printf \"%.1f\", $t2-$t1}") s; read only in $(awk "BEGIN{printf \"%.1f\", $t3-$t2}") s"
  say "shared/tree has lean/.lake: $( [ -e "$W/shared/tree/lean/.lake" ] && echo yes || echo no); links in shared/tree: $(find "$W/shared/tree" -type l | wc -l); top-level names: $(ls -A "$W/shared/tree" | tr '\n' ' ')"
  M="$W/m/r1"
  R="$M/root"
  mkdir -p "$R/build"
  cp -a "$W/shared/tree/lean" "$R/lean"
  chmod -R u+w "$R/lean"
  for p in "$W/shared/tree"/* "$W/shared/tree"/.[!.]*; do
    [ -e "$p" ] || continue
    n="$(basename "$p")"
    case "$n" in lean|build) continue ;; esac
    ln -s "$p" "$R/$n"
  done
  say "MC5 (c) at the root's making: lean/ equal $(diff -r --no-dereference "$W/shared/tree/lean" "$R/lean" > /dev/null && echo yes || echo no); build/ empty $( [ -z "$(ls -A "$R/build")" ] && echo yes || echo no); lean/ files naming the checkout or the scratch: $(grep -rlF -e "$repo" -e "$W" "$R/lean" 2>/dev/null | wc -l); links: $(find "$R" -maxdepth 1 -type l | wc -l), outside shared/tree: $(find "$R" -maxdepth 1 -type l -printf '%l\n' | grep -vc "^$W/shared/tree/" || true)"
  method='review.Bools#unused(ZI)I'
  fixture='tests/fixtures/review/M1-T1a/Bools.java'
  stamp="$W/stamp"; touch "$stamp"; sleep 1
  ls -A /tmp | grep -v '^hsperfdata_' | sort > "$W/tmp.before" || true
  diffrun() {   # label: one `achates diff` in the root, MC5 (d)'s environment, peak RSS of its process tree
    local label="$1" pid peak=0 rss t0 t1
    t0=$(date +%s.%N)
    ( cd "$R" && fixed "$M" "$W/shared/cli/bin/achates" diff --root "$R" --built "$W/shared/fixtures" --method "$method" --profile smoke --generated 0 \
        --jobs 1 --mutation-rows --cache "$M/store" "$fixture" > "$W/$label.out" 2> "$W/$label.err" ) &
    pid=$!
    while kill -0 "$pid" 2>/dev/null; do
      rss="$(ps -eo pid=,ppid=,rss= | awk -v root="$pid" '{p[$1]=$2; r[$1]=$3} END {for (i in p) {j=i; while (j in p && j != root && j != 1) j=p[j]; if (j == root) s += r[i]} print s+0}')"
      [ "$rss" -gt "$peak" ] && peak="$rss"
      sleep 0.25
    done
    wait "$pid" && x=0 || x=$?
    t1=$(date +%s.%N)
    say "-- $label: exit $x, $(awk "BEGIN{printf \"%.1f\", $t1-$t0}") s wall, peak RSS of the command's processes $((peak / 1024)) MB"
    grep -E '^mutation-result|method\(s\)|pass, ' "$W/$label.out" "$W/$label.err" 2>/dev/null | sed 's/^[^:]*://' | norm | sed 's/^/    /' | head -6
    [ "$x" = 0 ] || tail -5 "$W/$label.err" | norm | sed 's/^/    /'
  }
  diffrun first
  say "the files of the root that name the root: $(grep -rlF "$R/" "$R" 2>/dev/null | wc -l); the places outside the root that files of its lean/ and build/ name (this scratch lies in the checkout's build/, RunCatalog's outside it): $(grep -rhoE "(/home|/cache|/tmp|/opt|/usr)/[^\"' ,;]*" "$R/lean" "$R/build" 2>/dev/null | grep -v "^$R" | sed -E 's|^(.{0,12}[^/]*/[^/]*/[^/]*).*|\1|' | sort -u | norm | head -8 | tr '\n' ' ')(end)"
  say "outside the mutant's directory, after it: new names in /tmp (hsperfdata aside): $(ls -A /tmp | grep -v '^hsperfdata_' | sort | comm -13 "$W/tmp.before" - | tr '\n' ' ')(end); files of the toolchain newer than the start: $(find "$TC" -newer "$stamp" -type f 2>/dev/null | wc -l); of the JDK: $(find "$JH" -newer "$stamp" -type f 2>/dev/null | wc -l); under the passwd home outside .claude*: $(find "$pwhome" -xdev \( -name '.claude*' -prune \) -o \( -type f -newer "$stamp" -print \) 2>/dev/null | wc -l); under the checkout outside build/ and .git: $(find "$repo" -xdev \( -path "$repo/build" -o -path "$repo/.git" -o -name '.claude*' \) -prune -o -newer "$stamp" -type f -print 2>/dev/null | wc -l)"
  say "the mutant's own elan, home, cache, config and tmp hold: $(owned "$M" | tr -s ' ' | tr '\n' ' ')(end)"
  mkdir -p "$W/shared-b/corpora/regression"
  printf '{"v":"achates-value/0.1","args":[true,123456789]}\n{"v":"achates-value/0.1","args":[false,-987654321]}\n' > "$W/shared-b/corpora/regression/review.Bools_unused_ZI_I.ndjson"
  chmod -R a-w "$W/shared-b"
  ln -s "$W/shared-b/corpora" "$R/corpora"
  say "-- the snapshot of a checkout that differs only by corpora/regression/review.Bools_unused_ZI_I.ndjson (two input lines): the root gets a link corpora; lean/ and the store are kept, so only the key's pins move"
  diffrun pinned
  touch "$stamp"; sleep 1
  ls -A /tmp | grep -v '^hsperfdata_' | sort > "$W/tmp.before" || true
  x=0; ( cd "$R" && fixed "$M" "$W/shared/cli/bin/achates" evidence --root "$R" --built "$W/shared/fixtures" --profile smoke --jobs 1 --cache "$M/store" "$fixture" \
      > "$W/evidence.out" 2>&1 ) || x=$?
  say "-- evidence on the same fixture, in the root: exit $x; $(grep -E 'judged|pass|fail' "$W/evidence.out" | tail -2 | norm | tr '\n' ' ')"
  x=0; ( cd "$R/lean" && fixed "$M" lake build conformance > "$W/conf-build.out" 2>&1 ) || x=$?
  say "-- lake build conformance in the root's lean/: exit $x, $(grep -c 'Built' "$W/conf-build.out" || true) jobs"
  x=0; ( cd "$R" && fixed "$M" "$W/shared/cli/bin/achates" conformance --root "$R" --cases "$R/conformance/cases" --ops aaload --profile smoke --jobs 1 \
      --mutation-rows --cache "$M/store" > "$W/conf.out" 2>&1 ) || x=$?
  say "-- conformance --ops aaload, in the root: exit $x; $(grep -E 'operation\(s\) run|^mutation-result' "$W/conf.out" | head -2 | norm | tr '\n' ' ')"
  say "outside the mutant's directory, after evidence and conformance: new names in /tmp (hsperfdata aside): $(ls -A /tmp | grep -v '^hsperfdata_' | sort | comm -13 "$W/tmp.before" - | tr '\n' ' ')(end); toolchain newer: $(find "$TC" -newer "$stamp" -type f 2>/dev/null | wc -l); JDK newer: $(find "$JH" -newer "$stamp" -type f 2>/dev/null | wc -l); passwd home outside .claude*: $(find "$pwhome" -xdev \( -name '.claude*' -prune \) -o \( -type f -newer "$stamp" -print \) 2>/dev/null | wc -l); checkout outside build/ and .git: $(find "$repo" -xdev \( -path "$repo/build" -o -path "$repo/.git" -o -name '.claude*' \) -prune -o -newer "$stamp" -type f -print 2>/dev/null | wc -l); own dirs: $(owned "$M" | tr -s ' ' | tr '\n' ' ')(end)"
  patch="$W/shared/tree/mutation/patches/lift-cf2-name-only.patch"
  for v in ceiling none; do
    P="$M/plant-$v"
    mkdir -p "$P/frontend/lift/src/main"
    cp -a "$W/shared/tree/frontend/lift/src/main/java" "$P/frontend/lift/src/main/java"
    chmod -R u+w "$P"
    x=0
    if [ "$v" = ceiling ]; then ( cd "$P" && fixed "$M" git apply -p1 --whitespace=nowarn "$patch" ) > "$W/apply-$v.out" 2>&1 || x=$?
    else ( cd "$P" && fixed "$M" env -u GIT_CEILING_DIRECTORIES git apply -p1 --whitespace=nowarn "$patch" ) > "$W/apply-$v.out" 2>&1 || x=$?; fi
    say "-- git apply of $(basename "$patch") in a plant under the mutant's directory, GIT_CEILING_DIRECTORIES $( [ "$v" = ceiling ] && echo 'the mutant directory' || echo unset) (this scratch lies inside a git work tree): exit $x, files changed $(diff -rq "$W/shared/tree/frontend/lift/src/main/java" "$P/frontend/lift/src/main/java" | wc -l) $(head -2 "$W/apply-$v.out" | norm | tr '\n' ' ')"
  done
  chmod -R u+w "$W/shared" "$W/shared-b"
fi
chmod -R u+w "$work/link/scratch/shared" 2>/dev/null || true
say "probes3: record in $(echo "$work" | norm)/record.txt"
