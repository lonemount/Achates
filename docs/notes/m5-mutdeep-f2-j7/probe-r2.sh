#!/usr/bin/env bash
# The architect's second probe for the third note to the fourth amendment (2026-10-14): on the pinned Gradle (8.10), with this
# build's settings (configuration cache and build cache on, gradle.properties), does a task that empties a directory when each
# execution starts (R2 (a)'s form: an action run first, on a path captured when the task is configured) keep its up-to-date check
# and its cache entry, as N0's runs need after R2? Does Gradle keep a file beside that directory, beneath the task's temporary
# directory, through an executed run (R2 (c)'s working directory)? And does the same action written with Task.project survive the
# configuration cache? A private Kotlin-script project and Gradle home in a new scratch beneath build/; nothing of the checkout is built.
# Usage: bash probe-r2.sh <new directory beneath build/>
set -euo pipefail
repo=$(git -C "$(dirname "$0")" rev-parse --show-toplevel)
[ "$#" -eq 1 ] || { echo "usage: probe-r2.sh <new directory beneath $repo/build>" >&2; exit 2; }
case "$(realpath -m "$1")/" in "$repo/build/"?*) ;; *) echo "STOP: the scratch must lie beneath $repo/build" >&2; exit 2;; esac
[ ! -e "$1" ] || { echo "STOP: $1 exists" >&2; exit 2; }
mkdir -p "$1"; here=$(cd "$1" && pwd -P)
gradle_bin=$(ls -d "$repo"/.gradle-user/wrapper/dists/gradle-8.10-bin/*/gradle-8.10/bin/gradle | head -1)
export GRADLE_USER_HOME="$here/home"
p=$here/proj; mkdir -p "$p" "$here/out"
printf 'rootProject.name = "p"\n' > "$p/settings.gradle.kts"
cp "$repo/gradle.properties" "$p/gradle.properties"
printf 'one\n' > "$p/input.txt"
cat > "$p/build.gradle.kts" <<'KTS'
// A cacheable task standing for a CLI Test task under R2 (a): its store emptied when each execution starts.
tasks.register("consume") {
    val store = layout.buildDirectory.dir("tmp/consume/store").get().asFile   // captured when the task is configured
    inputs.file("input.txt").withPathSensitivity(PathSensitivity.RELATIVE)
    val out = layout.buildDirectory.file("consume.txt")
    outputs.file(out)
    outputs.cacheIf { true }
    doFirst { store.deleteRecursively(); store.mkdirs(); File(store, "entry").writeText("made at " + System.nanoTime()) }
    doLast { out.get().asFile.writeText("ran; store holds " + store.list()!!.size + "\n") }
}
// The same action written through Task.project at execution time.
tasks.register("consumeProject") {
    val store = layout.buildDirectory.dir("tmp/consume/store").get().asFile
    inputs.file("input.txt").withPathSensitivity(PathSensitivity.RELATIVE)
    val out = layout.buildDirectory.file("consume-project.txt")
    outputs.file(out)
    doFirst { project.delete(store) }
    doLast { out.get().asFile.writeText("ran\n") }
}
KTS
run() {  # $1 label, $2 task; prints the task's outcome line, or the failure's first lines
  local label=$1 task=$2
  if (cd "$p" && "$gradle_bin" --offline --console=plain "$task") > "$here/out/$label.log" 2>&1; then
    printf '%s: %s\n' "$label" "$(grep -E "^> Task :$task" "$here/out/$label.log" | sed 's/^> Task //')"
  else
    printf '%s: BUILD FAILED: %s\n' "$label" "$(grep -m2 -E 'invocation of|unsupported|What went wrong' -A1 "$here/out/$label.log" | tr '\n' ' ' | cut -c1-240)"
  fi
}
run first consume
run repeat consume
echo "  store after the repeat: $(ls "$p/build/tmp/consume/store")"
printf 'left by an earlier execution\n' > "$p/build/tmp/consume/leftover"; echo "  (a file put beside the store, beneath the task's temporary directory, as an earlier execution's relative write would be)"
printf 'two\n' > "$p/input.txt"; run planted consume
echo "  after an executed run: the store holds $(ls "$p/build/tmp/consume/store" | tr '\n' ' '); the file beside it $( [ -e "$p/build/tmp/consume/leftover" ] && echo 'is still there' || echo 'is gone')"
printf 'one\n' > "$p/input.txt"; run restored consume
run project-form consumeProject
(cd "$p" && "$gradle_bin" --stop) > /dev/null 2>&1 || true
