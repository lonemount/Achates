#!/usr/bin/env bash
# Reviewer step 0 of M5-mutdeep-f2, finding F1 (docs/reviews/M5-mutdeep-f2.md): the java-patch root is one directory, and every java-patch
# mutant's `achates diff` writes the Lean packages of the generated programs into it when it makes its units, and builds them later.
#
#   probes0.sh [repo root]      one foreground run; needs the CLI install (`bin/achates --version` once); about 60 to 90 CPU s, no Lean build
#
# The root R is made as RunCatalog.patchRoot() makes it (a copy of lean/ and tests/values, the checkout's other entries linked). Two commands
# run on it, each `achates diff` over the generated programs only (one program, one per chunk), each with its own empty store, as two
# java-patch mutants run with `--jobs 2`:
#   A  with `--ir-rewrite swap-arms`: a CLI whose generated Lean differs from the checkout's, as a patched lifter or emitter's does;
#   B  without: a mutant whose patch leaves the generated programs alone.
# tools/Pause.java stops A when it first enters LeanBuild.prepare (every unit made, every chunk package written, none built), then B runs to
# the same point. The record compares the package files A wrote with the files A's prepare would build, and the class directories.
# Both JVMs are then ended (exit 3) before any Lean build. Scratch: build/rvmd2-<pid>-<time>/ (a new directory each run).
set -euo pipefail
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
repo="$(cd "${1:-$here/../../../..}" && pwd)"
cli="$repo/frontend/cli/build/install/achates/bin/achates"
[ -x "$cli" ] || { echo "no CLI install: run bin/achates --version once" >&2; exit 2; }
work="$repo/build/rvmd2-$$-$(date +%s)"
R="$work/jp-root"
mkdir -p "$R/tests"

# RunCatalog.patchRoot(): copyLean (lean/ and tests/values), every other top-level entry linked but lean, build, tests, .git and the stores
cp -a "$repo/lean" "$R/lean"
cp -a "$repo/tests/values" "$R/tests/values"
for p in "$repo"/* "$repo"/.[!.]*; do
  [ -e "$p" ] || continue
  n="$(basename "$p")"
  case "$n" in lean|build|tests|.git|.achates-cache|.gradle|.gradle-user) continue ;; esac
  ln -s "$p" "$R/$n"
done
for p in "$repo"/tests/*; do
  n="$(basename "$p")"
  [ -e "$R/tests/$n" ] || ln -s "$p" "$R/tests/$n"
done

common=(diff --root "$R" --no-fixtures --generated 1 --gen-chunk 1 --method all --profile smoke --jobs 1 --mutation-rows)
portA=$((20000 + $$ % 20000))
portB=$((portA + 1))
pids=()

start() {   # name port cache [diff options...]
  local name=$1 port=$2 cache=$3
  shift 3
  ACHATES_OPTS="-agentlib:jdwp=transport=dt_socket,server=y,suspend=y,address=127.0.0.1:$port,quiet=y -XX:ActiveProcessorCount=1" \
    setsid "$cli" "${common[@]}" --cache "$cache" "$@" > "$work/$name.out" 2>&1 &
  pids+=($!)
  eval "cli_$name=\$!"
  java -XX:ActiveProcessorCount=1 "$here/tools/Pause.java" "$port" achates.cli.LeanBuild prepare "$work/$name.paused" "$work/$name.go" \
    > "$work/$name.pause.log" 2>&1 &
  pids+=($!)
}

await() {   # file: wait until it is written, at most 900 s
  local i
  for ((i = 0; i < 9000; i++)); do
    [ -s "$1" ] && return 0
    sleep 0.1
  done
  echo "probes0: nothing in $1 after 900 s" >&2
  return 1
}

cleanup() {
  touch "$work/A.go" "$work/B.go"
  for p in "${pids[@]}"; do kill -- -"$p" 2>/dev/null || kill "$p" 2>/dev/null || true; done
  wait 2>/dev/null || true
}
trap cleanup EXIT

norm() { sed -e "s|$R|<root>|g" -e "s|$work|<work>|g"; }

inodes() {   # the class directories of the generated programs: inode and modification time (ns)
  local c
  for c in javac ecj kotlinc; do
    printf '%s %s\n' "$c" "$(stat -c '%i %.9Y' "$R/build/gen/s1-n1/classes/$c" 2>/dev/null || echo absent)"
  done
}

start A "$portA" "$work/storeA" --ir-rewrite swap-arms --rewrite-report "$work/A.report"
await "$work/A.paused"
cp -a "$R/build/gen" "$work/snapA"
inodes > "$work/inodesA"

start B "$portB" "$work/storeB"
await "$work/B.paused"
cp -a "$R/build/gen" "$work/snapB"
inodes > "$work/inodesB"

touch "$work/B.go"
exitB=0; wait "$cli_B" || exitB=$?
touch "$work/A.go"
exitA=0; wait "$cli_A" || exitA=$?
wait "${pids[@]}" 2>/dev/null || true
trap - EXIT
cp -a "$R/build/gen" "$work/snapEnd"

{
  echo "== A (--ir-rewrite swap-arms): what the rewrite matched"
  norm < "$work/A.report"
  echo "== A stopped on entering LeanBuild.prepare(pkg, leanDir): every unit made, nothing built"
  norm < "$work/A.paused"
  echo "== B (no rewrite) stopped on entering LeanBuild.prepare: its units made over the same root"
  norm < "$work/B.paused"
  for c in javac ecj kotlinc; do
    a="$work/snapA/s1-n1/lean/$c/c0000"
    b="$work/snapB/s1-n1/lean/$c/c0000"
    e="$work/snapEnd/s1-n1/lean/$c/c0000"
    echo "== $c c0000: files that differ between A's package as A wrote it and as it is when A's prepare would build it"
    for f in $( (cd "$a" && find . -type f -name '*.lean' | sort) ); do
      sa="$(sha256sum < "$a/$f" | cut -c1-16)"
      sb="$(sha256sum < "$b/$f" | cut -c1-16)"
      se="$(sha256sum < "$e/$f" | cut -c1-16)"
      [ "$sa" = "$sb" ] && continue
      echo "$f A-wrote=$sa at-A's-build=$sb end=$se"
    done
  done
  echo "== javac c0000 Funs.lean: A's text (-) and the text A's prepare builds (+), first hunk"
  diff -u "$work/snapA/s1-n1/lean/javac/c0000/Funs.lean" "$work/snapB/s1-n1/lean/javac/c0000/Funs.lean" | norm | sed -n '3,40p' || true
  echo "== the class directories of the generated programs while A waited (inode mtime): A's, then after B"
  paste -d' ' "$work/inodesA" <(cut -d' ' -f2- "$work/inodesB")
  echo "== exits (3: ended by Pause at prepare, before any Lean build)"
  echo "A $exitA"
  echo "B $exitB"
} | tee "$work/record.txt"
echo "probes0: record in $work/record.txt" >&2
