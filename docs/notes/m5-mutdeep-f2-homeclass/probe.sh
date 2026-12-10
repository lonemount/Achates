#!/usr/bin/env bash
# The twentieth note's probe (docs/notes/m5-mutdeep-f2-homeclass.md): S6's listing of the passwd home, and a writer the
# measured commands do not hold. Usage, from the checkout, in a container that ops/agent started:
#   env -i PATH=/usr/local/bin:/usr/bin:/bin JAVA_HOME=/opt/java/openjdk ACHATES_VENDOR="$ACHATES_VENDOR" \
#     bash docs/notes/m5-mutdeep-f2-homeclass/probe.sh <new scratch directory>
# Writes beneath the scratch, which must not exist, and, for the plants, entries named zh-* in the passwd home (and one in
# the running agent's own entry), each removed at the end. Starts no achates command and no Gradle.
#   A: user.home of a JVM started as MC2's commands are (environment from nothing), with a private HOME and with none.
#   B: before and after one measured stand-in (Plant.java), the home listed whole with the agent's entries left out by its
#      vendor (Ж1, Ж2), at the helper's depth and fields at d7103325 (top), and as the helper lists it (top, N36's typed
#      names); the plants (ж0) to (ж8).
set -euo pipefail
here=$(cd "$(dirname "$0")" && pwd -P)
S=$(realpath -m "${1:?scratch}")
[ -e "$S" ] && { echo "scratch exists: $S"; exit 2; }
mkdir -p "$S/classes" "$S/home" "$S/tmp" "$S/lists"
java=$JAVA_HOME/bin/java
V=${ACHATES_VENDOR-}
H=$(getent passwd "$(id -u)" | cut -d: -f6)
cleanup() {
  rm -f "$H/zh-plant-top" "$H/zh-plant-file" "$H/zh-plant-mode" "$H/zh-plant-dir/a/b" "$H/.$V/zh-plant-agent" "$H/.$V/zh-session" "$H/.codex/zh-session"
  rmdir "$H/zh-plant-dir/a" "$H/zh-plant-dir" 2>/dev/null || true
}
trap cleanup EXIT
echo "passwd home: $H; ACHATES_VENDOR read: <$V>; $("$java" -version 2>&1 | head -1)"

echo "== A. user.home of a JVM whose environment is built from nothing"
for home in "$S/home" ""; do
  if [ -n "$home" ]; then env=(HOME="$home"); label="HOME=$home"; else env=(); label="HOME unset"; fi
  printf '%s: ' "$label"
  env -i PATH=/usr/local/bin:/usr/bin:/bin "${env[@]}" "$java" -XX:-UsePerfData -XshowSettings:properties -version 2>&1 \
    | sed -n 's/^ *user.home = /user.home = /p'
done

"$JAVA_HOME/bin/javac" -d "$S/classes" "$here/Home.java" "$here/Plant.java"
home_java() { "$java" -XX:-UsePerfData -cp "$S/classes" Home "$@"; }

# case <id> <label> <vendor read> <mode> <session write: a path beneath the home, or ->
case_() {
  local n=$1 label=$2 vendor=$3 mode=$4 session=$5
  cleanup
  case "$mode" in
    deep) mkdir -p "$H/zh-plant-dir/a" ;;
    inplace) printf abcd > "$H/zh-plant-file"; touch -d '2026-01-01 00:00:00' "$H/zh-plant-file" ;;
    mode) printf abcd > "$H/zh-plant-mode"; chmod 644 "$H/zh-plant-mode"; touch -d '2026-01-01 00:00:00' "$H/zh-plant-mode"; sleep 0.1 ;;
  esac
  for form in whole top typed; do home_java list "$S/lists/$n-$form-before" "$vendor" "$form"; done
  env -i PATH=/usr/local/bin:/usr/bin:/bin HOME="$S/home" TMPDIR="$S/tmp" \
    "$java" -XX:-UsePerfData -cp "$S/classes" Plant "$mode" "$vendor"
  if [ "$session" != - ]; then echo "  the session (this script, outside the stand-in) writes $session"; printf 's\n' >> "$H/$session"; fi
  for form in whole top typed; do home_java list "$S/lists/$n-$form-after" "$vendor" "$form"; done
  echo "== $label (vendor read <$vendor>)"
  for form in whole top typed; do
    echo "  $form:"
    home_java diff "$S/lists/$n-$form-before" "$S/lists/$n-$form-after" | sed 's/^/  /'
  done
}

echo "== B. the listing around one measured stand-in"
case_ zh0 "(ж0) no plant" "$V" none -
case_ zh1 "(ж1) a new file at the home's top level" "$V" top -
case_ zh2 "(ж2) a new file two levels down, in a directory made before the first listing" "$V" deep -
case_ zh3 "(ж3) a file rewritten in place, same size" "$V" inplace -
case_ zh8 "(ж8) a file's mode changed, its bytes and modification time not" "$V" mode -
case_ zh4 "(ж4) the session's own write, into its agent's entry" "$V" none ".$V/zh-session"
case_ zh5 "(ж5) the stop at 40ec8c7d: a Codex session's write" codex none ".codex/zh-session"
case_ zh6 "(ж6) a stand-in's write into the running agent's own entry" "$V" agent -
case_ zh7 "(ж7) no vendor read (no session declared), the session's write" "" none ".$V/zh-session"
cleanup
echo "== the whole listing of this home, the agent's entries left out: $(wc -l < "$S/lists/zh0-whole-after") entries"
echo "probe done"
