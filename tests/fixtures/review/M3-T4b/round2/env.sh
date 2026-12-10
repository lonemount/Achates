# scratch env for round 2 of M3-T4b: the class path of the M3-T1c and M3-T3b sets, the kits compiled once
root="$(cd "$(dirname "${BASH_SOURCE[0]}")/../../../../.." && pwd)"
here="${R2_OUT:-$root/build/review-probes/r2}"
kit="$root/docs/notes/ir-spec-check-m3/src/achates/lift"
own="$root/docs/notes/ownership-v1/src/achates/lift"
lib="$root/frontend/cli/build/install/achates/lib"
ownjar="$root/frontend/own/build/libs/own-0.1.0.jar"
irjar="$root/frontend/ir/build/libs/ir-0.1.0.jar"
version() { sed -n "s/^$1 = \"\([^\"]*\)\".*/\1/p" "$root/gradle/libs.versions.toml" | head -1; }
asm="$(version asm)"
caches=""
for c in "${GRADLE_USER_HOME:-}/caches" "${GRADLE_RO_DEP_CACHE:-}" "${ACHATES_GRADLE_SHARED_HOME:-}/caches" "$root/.gradle-user/caches" "$HOME/.gradle/caches"; do
  case "$c" in /caches|"") continue ;; esac
  [ -d "$c/modules-2/files-2.1" ] && caches="$caches $c/modules-2/files-2.1"
done
jar() {
  for c in $caches; do f="$(find "$c/org.ow2.asm/$1" -name "$1-$asm.jar" 2>/dev/null | head -1)"; [ -n "$f" ] && { echo "$f"; return; }; done
  f="$lib/$1-$asm.jar"; [ -f "$f" ] && echo "$f"
}
cp="$ownjar:$irjar"
for m in asm asm-tree asm-analysis asm-util; do j="$(jar "$m")"; [ -n "$j" ] || { echo "no $m jar" >&2; return 1; }; cp="$cp:$j"; done
for j in lift fixture structure emit; do f="$(ls "$lib"/$j-*.jar 2>/dev/null | head -1)"; [ -n "$f" ] && cp="$cp:$f"; done
for j in jackson-core ecj kotlin-stdlib; do f="$(ls "$lib"/$j-*.jar 2>/dev/null | head -1)"; [ -n "$f" ] && cp="$cp:$f"; done
export KOTLIN_LIB="$lib"
short=(-XX:TieredStopAtLevel=1 -XX:+UseSerialGC -XX:-UsePerfData -XX:ActiveProcessorCount=1 -Xss64m)
judge1c() { local out="$1"; shift; java "${short[@]}" -Dinputs=25 -cp "$here/kit1c:$cp" achates.lift.Judge "$out" "$@"; }
judge3b() { local out="$1"; shift; java "${short[@]}" -Dinputs=24 -cp "$here/kit3b:$cp" achates.lift.Judge "$out" "$@"; }
