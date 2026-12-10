#!/usr/bin/env bash
# The architect's probe for M5-mutdeep-f2, the second note to the fourth amendment (2026-10-14): what the pinned Gradle (8.10)
# prints when a writer other than the install's Sync adds a marker to its output directory (the gate's `.built`), for a consumer
# that declares that directory as R1 does; S6's runs on those bytes; and an install replaced by a copy (install_cli's restore).
# A private project and Gradle home in a new scratch directory beneath the checkout's build/; nothing of the checkout is built
# or changed. Usage: bash probe.sh <new directory beneath build/>
set -euo pipefail
repo=$(git -C "$(dirname "$0")" rev-parse --show-toplevel)
[ "$#" -eq 1 ] || { echo "usage: probe.sh <new directory beneath $repo/build>" >&2; exit 2; }
case "$(realpath -m "$1")/" in "$repo/build/"?*) ;; *) echo "STOP: the scratch must lie beneath $repo/build" >&2; exit 2;; esac
[ ! -e "$1" ] || { echo "STOP: $1 exists" >&2; exit 2; }
mkdir -p "$1"; here=$(cd "$1" && pwd -P)
gradle_bin=$(ls -d "$repo"/.gradle-user/wrapper/dists/gradle-8.10-bin/*/gradle-8.10/bin/gradle | head -1)
export GRADLE_USER_HOME="$here/home" ACHATES_CACHE="$here/no-store"
unset ACHATES_GRADLE_BUILD_CACHE ACHATES_CACHE_BELOW
p="$here/proj"
mkdir -p "$p/src/main/java/q" "$p/res" "$here/out"

# A java-library jar, a Sync install made from it (installDist's kind), and a cacheable consumer standing for a Test task
# with R1's third line: the install by its task, its output directory whole.
printf 'rootProject.name = "p"\n' > "$p/settings.gradle"
printf 'org.gradle.caching=true\norg.gradle.daemon=true\norg.gradle.vfs.watch=false\n' > "$p/gradle.properties"
cat > "$p/build.gradle" <<'GRADLE'
plugins { id 'java-library' }
def install = tasks.register('installDist', Sync) {
    from(tasks.named('jar')) { into('lib') }
    from('res') { into('bin') }
    into(layout.buildDirectory.dir('install/p'))
}
tasks.register('consume') {
    inputs.files(install).withPathSensitivity(PathSensitivity.RELATIVE)
    def out = layout.buildDirectory.file('consume.txt')
    outputs.file(out)
    outputs.cacheIf { true }
    doLast { out.get().asFile.text = 'ran ' + System.nanoTime() + '\n' }
}
GRADLE
printf 'package q;\npublic class C {\n    public int f() { return 1; }\n}\n' > "$p/src/main/java/q/C.java"
printf '#!/bin/sh\necho launcher\n' > "$p/res/p"
inst="$p/build/install/p"

run() {  # $1 = label; extra Gradle arguments follow. Prints the task lines of interest and whether the marker is there after.
  local label="$1"; shift
  (cd "$p" && "$gradle_bin" --offline --console=plain "$@" consume) > "$here/out/$label.log" 2>&1 || { echo "$label: BUILD FAILED"; cat "$here/out/$label.log"; exit 1; }
  printf '%s: %s marker after: %s\n' "$label" "$(grep -E '^> Task :(jar|installDist|consume)' "$here/out/$label.log" | sed 's/^> Task //' | tr '\n' ';')" \
    "$([ -e "$inst/.built" ] && echo present || echo absent)"
}
tree() { (cd "$inst" && find . -type f ! -name .built -print0 | sort -z | xargs -0 sha256sum) | sha256sum | cut -c1-16; }
mark() { touch "$inst/.built"; echo "  (the marker written, as the gate's t0 line and bin/achates write it)"; }

echo "-- the marker's cost: each install change, one more execution of the consumer"
run first
mark; run marker-added
run repeat
sed -i 's/return 1;/return 2;/' "$p/src/main/java/q/C.java"; mark; echo "  (a source changed, the marker present)"
run source-changed
mark; run marker-again
run repeat-2
base=$(tree); echo "  baseline: installDist's files $base, marker $([ -e "$inst/.built" ] && echo present || echo absent)"

echo "-- S6 on these bytes, from a baseline that holds the marker"
rm -r "$inst"; run S6a-install-removed
echo "  S6a: installDist's files equal the baseline's: $([ "$(tree)" = "$base" ] && echo yes || echo no)"
rm -r "$inst"; run S6a2-install-removed-again
echo "  S6a': installDist's files equal the baseline's: $([ "$(tree)" = "$base" ] && echo yes || echo no)"
printf 'x' | dd of="$inst/lib/p.jar" bs=1 seek=10 conv=notrunc status=none; run S6b-jar-byte
echo "  S6b: installDist's files equal the baseline's: $([ "$(tree)" = "$base" ] && echo yes || echo no)"
run S6-step4

echo "-- install_cli's restore: the install replaced by a copy made earlier, its jar's bytes not the last Sync's"
mark; cp -a "$inst" "$here/memo-copy"
run jar-remade --rerun-tasks
echo "  jar bytes now differ from the copy's: $(cmp -s "$inst/lib/p.jar" "$here/memo-copy/lib/p.jar" && echo no || echo yes)"
mv "$inst" "$here/old" && cp -a "$here/memo-copy" "$inst"; echo "  (the copy moved into place, marker included, as install_cli does)"
run after-restore --info
grep -E "has changed|has been removed|has been added|stale|Deleting" "$here/out/after-restore.log" | sed 's/^/    /' | head -8 || true
cp -a "$inst" "$here/memo-copy-2"; rm -r "$p/.gradle"; echo "  (the project's own history removed: a fresh worktree's state)"
run no-history --info
grep -E "No history|stale|Deleting|not up-to-date" "$here/out/no-history.log" | sed 's/^/    /' | head -8 || true
(cd "$p" && "$gradle_bin" --stop) > /dev/null 2>&1 || true
