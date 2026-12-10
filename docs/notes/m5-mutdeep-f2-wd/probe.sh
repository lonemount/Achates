#!/usr/bin/env bash
# The eleventh note's probe (architect, 2026-10-14): what an empty, relative or omitted path setting means to javac and java.
# Usage: docs/notes/m5-mutdeep-f2-wd/probe.sh  (from the worktree's root; scratch beneath build/, removed at the end)
set -euo pipefail
here=$(cd "$(dirname "$0")" && pwd)
java=/opt/java/openjdk/bin
scratch=$(cd "$(mktemp -d build/m5-f2-wd.XXXXXX)" && pwd -P)
mkdir "$scratch/wd" "$scratch/src" "$scratch/empty" "$scratch/cp" "$scratch/classpath-env"
# The working directory holds a stray source; the compiled source names it and nothing else does.
printf 'public class Helper { public static int v() { return 1; } }\n' > "$scratch/wd/Helper.java"
printf 'public class Main { public static void main(String[] a) { System.out.println(Helper.v()); } }\n' > "$scratch/src/Main.java"
cp "$scratch/wd/Helper.java" "$scratch/classpath-env/Helper.java"
"$java/javac" --class-path "$scratch/empty" --source-path "$scratch/empty" -d "$scratch/cp" "$here/InProcess.java"
cd "$scratch/wd"
launcher() {  # $1: name; the rest: the options before -d
  local name=$1; shift
  local out="$scratch/out-$name"; mkdir "$out"
  set +e; "$java/javac" "$@" -d "$out" "$scratch/src/Main.java" > "$out.log" 2>&1; local exit=$?; set -e
  local helper=false; [ -f "$out/Helper.class" ] && helper=true
  echo "launcher, $name: exit $exit; Helper compiled: $helper"
}
echo "# the javac launcher, run in a working directory that holds Helper.java"
env -u CLASSPATH bash -c "$(declare -f launcher); java=$java scratch=$scratch launcher omitted"
env -u CLASSPATH bash -c "$(declare -f launcher); java=$java scratch=$scratch launcher empty-word --class-path ''"
mv "$scratch/wd/Helper.java" "$scratch/Helper.java.aside"  # here Helper.java lies only in the directory CLASSPATH names
env CLASSPATH="$scratch/classpath-env" bash -c "$(declare -f launcher); java=$java scratch=$scratch launcher omitted-with-CLASSPATH-only"
mv "$scratch/Helper.java.aside" "$scratch/wd/Helper.java"
env -u CLASSPATH bash -c "$(declare -f launcher); java=$java scratch=$scratch launcher empty-directory --class-path '$scratch/empty' --source-path '$scratch/empty'"
echo "# in-process (ToolProvider) in a JVM launched with --class-path <a directory of its own>, the same working directory"
for mode in omitted empty-word empty-directory; do
  mkdir "$scratch/in-$mode"
  env -u CLASSPATH "$java/java" -XX:-UsePerfData --class-path "$scratch/cp" InProcess "$mode" "$scratch/in-$mode" "$scratch/empty" "$scratch/src/Main.java" "$scratch/cp"
done
echo "# a child JVM reads its working directory: .hotspotrc present, then absent (first line of its output)"
printf '+PrintVMOptions\n' > "$scratch/wd/.hotspotrc"
"$java/java" -XX:-UsePerfData -version 2>&1 | head -1
rm "$scratch/wd/.hotspotrc"
"$java/java" -XX:-UsePerfData -version 2>&1 | head -1
cd /
python3 -c "import shutil, sys; shutil.rmtree(sys.argv[1])" "$scratch" && echo "# scratch removed"
