#!/usr/bin/env bash
# The architect's probe for M5-mutdeep-f2, the note to the fourth amendment (2026-10-14): what the pinned Gradle (8.10) and
# javac print for the S rows' kinds of plant. A private project and Gradle home in a new scratch directory beneath the
# checkout's build/; nothing of the checkout is built or changed. Usage: bash probe.sh <new directory beneath build/>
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
mkdir -p "$p/src/main/java/q" "$p/mut" "$p/res" "$here/out"

# (a) javac alone: a comment byte changed in place, and a comment line inserted above the code.
j="$here/javac"; mkdir -p "$j/a" "$j/b" "$j/c"
printf 'package q;\n// a comment\npublic class C {\n    public int f() { return 1; }\n}\n' > "$j/C.java"
javac -d "$j/a" "$j/C.java"
sed -i 's|// a comment|// A comment|' "$j/C.java"; javac -d "$j/b" "$j/C.java"
sed -i '2i // S7 plant' "$j/C.java"; javac -d "$j/c" "$j/C.java"
if cmp -s "$j/a/q/C.class" "$j/b/q/C.class"; then echo "javac: comment byte in place: class bytes EQUAL"; else echo "javac: comment byte in place: class bytes DIFFER"; fi
if cmp -s "$j/a/q/C.class" "$j/c/q/C.class"; then echo "javac: comment line inserted: class bytes EQUAL"; else echo "javac: comment line inserted: class bytes DIFFER"; fi

# (b) Gradle: a java-library jar, a Sync install made from it, and a cacheable consumer standing for the Test task with R1's
# three kinds of input (a directory whole, the install by its task, the class path).
printf 'rootProject.name = "p"\n' > "$p/settings.gradle"
printf 'org.gradle.caching=true\norg.gradle.daemon=true\norg.gradle.vfs.watch=false\n' > "$p/gradle.properties"
cat > "$p/build.gradle" <<'GRADLE'
plugins { id 'java-library' }
def install = tasks.register('installDist', Sync) {
    from(tasks.named('jar')); from('res')
    into(layout.buildDirectory.dir('install/p'))
}
tasks.register('consume') {
    inputs.dir('mut').withPathSensitivity(PathSensitivity.RELATIVE)
    inputs.files(install).withPathSensitivity(PathSensitivity.RELATIVE)
    inputs.files(sourceSets.test.runtimeClasspath).withNormalizer(ClasspathNormalizer)
    def out = layout.buildDirectory.file('consume.txt')
    outputs.file(out)
    outputs.cacheIf { true }
    doLast { out.get().asFile.text = 'ran ' + System.nanoTime() + '\n' }
}
GRADLE
printf 'package q;\n// a comment\npublic class C {\n    public int f() { return 1; }\n}\n' > "$p/src/main/java/q/C.java"
printf 'class N {}\n' > "$p/mut/N.java"
printf 'resource\n' > "$p/res/r.txt"

run() {  # $1 = label; prints the task lines of interest
  (cd "$p" && "$gradle_bin" --offline --console=plain consume) > "$here/out/$1.log" 2>&1 || { echo "$1: BUILD FAILED"; cat "$here/out/$1.log"; exit 1; }
  printf '%s: %s\n' "$1" "$(grep -E '^> Task :(compileJava|processTestResources|jar|installDist|consume)' "$here/out/$1.log" | sed 's/^> Task //' | tr '\n' ';')"
}
jarsum() { sha256sum "$p/build/install/p/p.jar" | cut -c1-16; }
run first; run repeat
base_jar=$(jarsum)
cp "$p/mut/N.java" "$here/N.keep"; printf '// S1 plant\n' >> "$p/mut/N.java"; run S1-planted
cp "$here/N.keep" "$p/mut/N.java"; run S1-restored
rm -r "$p/build/install"; run S6a-install-removed
echo "S6a: install jar equal to the baseline's: $([ "$(jarsum)" = "$base_jar" ] && echo yes || echo no)"
printf 'x' | dd of="$p/build/install/p/p.jar" bs=1 seek=10 conv=notrunc status=none; run S6b-jar-byte
echo "S6b: install jar equal to the baseline's after the run: $([ "$(jarsum)" = "$base_jar" ] && echo yes || echo no)"
cp "$p/src/main/java/q/C.java" "$here/C.keep"
sed -i 's|// a comment|// A comment|' "$p/src/main/java/q/C.java"; run S7-comment-byte-in-place
cp "$here/C.keep" "$p/src/main/java/q/C.java"; run S7-in-place-restored
sed -i '2i // S7 plant' "$p/src/main/java/q/C.java"; run S7-line-inserted
cp "$here/C.keep" "$p/src/main/java/q/C.java"; run S7-restored
echo "S7: install jar equal to the baseline's after the restore: $([ "$(jarsum)" = "$base_jar" ] && echo yes || echo no)"
# S8's kind: a test resource on the test class path (processTestResources' copy, never in the jar), one byte changed in place, then restored.
mkdir -p "$p/src/test/resources/q"; printf 'an unrecognized Lake report\n' > "$p/src/test/resources/q/unknown.log"
run S8-added; run S8-repeat
cp "$p/src/test/resources/q/unknown.log" "$here/R.keep"
sed -i 's/an unrecognized/an Unrecognized/' "$p/src/test/resources/q/unknown.log"; run S8-byte
cp "$here/R.keep" "$p/src/test/resources/q/unknown.log"; run S8-restored
(cd "$p" && "$gradle_bin" --stop) > /dev/null 2>&1 || true
