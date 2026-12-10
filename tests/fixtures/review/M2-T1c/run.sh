#!/usr/bin/env bash
# Runs every M2-T1c review fixture against a checkout. Usage, from anywhere:
#   tests/fixtures/review/M2-T1c/run.sh [<repo root>]     (default: the current directory)
# Exit 0 when all pass. `achates evidence` does not exist before M3, so this script is the evidence runner (about 20 s,
# less when the jars are built): it builds frontend/lift and frontend/ir with Gradle, puts them and their pinned
# dependencies (gradle/libs.versions.toml, from the Gradle cache) on a class path, and runs tools/Drive.java, the
# reviewer's driver, in these modes (each judged against HotSpot's own verdict on the same class, got by defining it in
# a loader of the driver's own and initializing it):
#   noinit    NoInit.java: linking initializes nothing, in every shape that reaches a static initializer (superclass,
#             interface with a default method, enum, record, lambda in <clinit>, nest host and member, a <clinit> that
#             throws); the markers are shown to work; the lifted bodies agree with the JVM.
#   whole     a sound f in a class HotSpot does not link, with the fault elsewhere: an instance method the scan refuses,
#             <clinit>, a default method, the superclass, a superinterface, max_stack, max_locals, a final superclass,
#             a circular superclass chain, a class that extends an interface.
#   versions  class file versions 65, 50 (HotSpot's fail-over to the old verifier), 49 (no StackMapTable to the JVM),
#             45, 65 with the preview bit, 70 and 44: the lifter follows the JVM's verdict and never leads it.
#   many      a class whose verification loads 300 classes of the class path; one missing; one no longer a subclass.
#   names     lifted classes in JDK packages (sun.misc, jdk.internal.misc, javax.swing accepted; java.* a failure);
#             helper types from the platform; a fake platform class on the class path; a lifted class that shadows one.
#   twice     one scratch loader per Lifter.lift call.
#   sealed    a class HotSpot refuses to load (not to verify).
#   noverify  the driver again in a child JVM with -Xverify:none, and with -XX:-BytecodeVerificationRemote: FrameTop
#             and a sound class are failures that name the missing verifier.
set -u -o pipefail
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
root="$(cd "${1:-.}" && pwd)"
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT
fail=0

echo "== building frontend/lift and frontend/ir"
( cd "$root" && ./gradlew -q :frontend:lift:jar :frontend:ir:jar ) || { echo "run: gradle build failed" >&2; exit 1; }

version() { sed -n "s/^$1 = \"\([^\"]*\)\".*/\1/p" "$root/gradle/libs.versions.toml" | head -1; }
asm="$(version asm)"; jackson="$(version jackson)"
caches=""
for c in "${GRADLE_USER_HOME:-}/caches" "${GRADLE_RO_DEP_CACHE:-}" "${ACHATES_GRADLE_SHARED_HOME:-}/caches" "$root/.gradle-user/caches" "$HOME/.gradle/caches"; do
  case "$c" in /caches|"") continue ;; esac
  [ -d "$c/modules-2/files-2.1" ] && caches="$caches $c/modules-2/files-2.1"
done
jar() { for c in $caches; do f="$(find "$c/$1" -name "$2-$3.jar" 2>/dev/null | head -1)"; [ -n "$f" ] && { echo "$f"; return; }; done; }
cp="$root/frontend/lift/build/libs/lift-0.1.0.jar:$root/frontend/ir/build/libs/ir-0.1.0.jar"
for m in asm asm-tree asm-analysis asm-util; do
  j="$(jar org.ow2.asm "$m" "$asm")"; [ -n "$j" ] || { echo "run: $m-$asm.jar not in any of:$caches" >&2; exit 1; }; cp="$cp:$j"
done
j="$(jar com.fasterxml.jackson.core jackson-core "$jackson")"; [ -n "$j" ] || { echo "run: jackson-core-$jackson.jar not in any of:$caches" >&2; exit 1; }; cp="$cp:$j"

javac -cp "$cp" -d "$tmp/tools" "$here"/tools/*.java || { echo "run: tools do not compile" >&2; exit 1; }
drive() { java -cp "$cp:$tmp/tools" Drive "$@"; }

echo "== NoInit.java: linking initializes nothing"
drive noinit "$here/NoInit.java" || fail=1
echo "== whole: a sound method of a class that does not link"
drive whole || fail=1
echo "== versions: the verifier's verdict by class file version"
drive versions || fail=1
echo "== many: 300 classes to load"
drive many || fail=1
echo "== names: JDK packages and platform classes"
drive names || fail=1
echo "== twice: one loader per call"
drive twice || fail=1
echo "== sealed: a class the JVM refuses to load"
drive sealed || fail=1
echo "== noverify: -Xverify:none"
java -Xverify:none -cp "$cp:$tmp/tools" Drive noverify 2>&1 | grep -v 'were deprecated' || fail=1
echo "== noverify: -XX:-BytecodeVerificationRemote"
java -XX:+UnlockDiagnosticVMOptions -XX:-BytecodeVerificationRemote -cp "$cp:$tmp/tools" Drive noverify 2>&1 | grep -v 'were deprecated' || fail=1

if [ "$fail" = 0 ]; then echo "M2-T1c review fixtures: all ok"; else echo "M2-T1c review fixtures: FAILED" >&2; fi
exit "$fail"
