#!/usr/bin/env bash
# The twenty-fifth note's sweep (plan/M5-tasks.md, the fourth amendment): ListRows.java over step 4's lines.
# Usage, from the checkout's root:
#   env -i PATH=/usr/bin:/bin bash docs/notes/m5-mutdeep-f2-n25/probe.sh > docs/notes/m5-mutdeep-f2-n25/probe.out
# Reads the checkout only. Starts no CLI, names no store, writes only its scratch, a new directory
# beneath /var/tmp, removed at its end. Seconds.
set -euo pipefail
jdk=/opt/java/openjdk/bin
repo=$(pwd -P)
scratch=$(mktemp -d /var/tmp/m5-f2-n25-probe.XXXXXXXX)
trap 'python3 -c "import shutil, sys; shutil.rmtree(sys.argv[1])" "$scratch"' EXIT
mkdir "$scratch/classes" "$scratch/empty" "$scratch/home"
"$jdk/javac" --release 21 --enable-preview -Xlint:-preview --class-path "$scratch/empty" --source-path "$scratch/empty" -d "$scratch/classes" \
    "$repo"/mutation/{RunCatalog,ClassFiles,References,ControlCheck,KeyCode,ChangedPaths,ShapeCode,KeepCode,StoreWalk,NativeDomain,NativeTrace,TraceRecord,TraceKinds}.java \
    "$repo/docs/notes/m5-mutdeep-f2-n25/ListRows.java" 2> "$scratch/javac.err" || { cat "$scratch/javac.err" >&2; exit 2; }
printf 'head %s\n' "$(git -C "$repo" rev-parse --short HEAD)"
HOME="$scratch/home" TMPDIR="$scratch" "$jdk/java" --enable-preview -XX:-UsePerfData --class-path "$scratch/classes" ListRows "$repo"
