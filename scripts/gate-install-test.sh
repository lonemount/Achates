#!/usr/bin/env bash
# The install portion of gate.sh --self-test, runnable on a lane without CPU 0.
# Command/launcher/store checks use stand-ins; the ordered real-Gradle plants are
# docs/notes/m6-s1-f4/plants.sh. No shared store or checkout output is written.
set -uo pipefail
. "${BASH_SOURCE[0]%/*}/gate.sh"
bad=0
check() {
  if [ "$2" = 0 ]; then echo "self-test ok: $1"; else echo "self-test FAIL: $1"; bad=1; fi
}
gd="$(mktemp -d)"
trap 'rm -rf "$gd"' EXIT
mkdir -p "$gd/scripts" "$gd/bin" "$gd/frontend/cli/src/main" "$gd/frontend/cli/build/install/achates/bin"
cat > "$gd/gradlew" <<'EOF'
#!/bin/sh
echo "$*" >> "$GD_LOG"
EOF
cat > "$gd/scripts/gate.sh" <<'EOF'
echo "model $*" >> "$GD_LOG"
EOF
chmod +x "$gd/gradlew"
cp scripts/gradle-env.sh "$gd/scripts/"   # the gate's build step takes the checkout's lock through it (the bounded acquisition)
( cd "$gd" && GD_LOG="$gd/log" "${gradle_build[@]}" )
[ "$(cat "$gd/log")" = $'-q --no-configuration-cache --init-script scripts/gradle-gate.init.gradle build -Pachates.solo=defer -x :frontend:cli:installDist\nmodel --check-gradle-reads\nmodel --check-test-outcomes\nmodel --check-solo-split pool' ]
check "the actual gate build excludes R1's installDist dependency without reloading that graph, passes the Test switch and the solo deferral (C2-T1f), then checks the model, the Test outcomes and that the pool ran no solo class" "$?"
rm -f "$gd/log"
touch "$gd/$install_dir/.built"
( cd "$gd" && GD_LOG="$gd/log" "${gradle_and_cli[@]}" test )
[ "$(cat "$gd/log")" = '-q -Pachates.t0=true test :frontend:cli:installDist' ] \
  && [ -f "$gd/$install_stamp" ] && [ ! -e "$gd/$install_dir/.built" ]
check "t0 installs once and writes its marker outside the install" "$?"
[ "$(memo_key tree 'gradle test (excluding deep, gate)' "${gradle_and_cli[@]}" test)" != "$(memo_key tree 'gradle build' "${gradle_build[@]}")" ]
check "t0 and the gate build have different command keys" "$?"
! declare -f tier_gate | grep -q 'gradle_and_cli' && declare -f install_step | grep -q 'ACHATES_NO_REBUILD=1'
check "the gate prepares the install and suppresses subsequent launcher rebuilds" "$?"

cp bin/achates "$gd/bin/achates"
printf '#!/bin/sh\necho cli\n' > "$gd/$install_dir/bin/achates"
chmod +x "$gd/$install_dir/bin/achates"
rm -f "$gd/log"
# Give the marker a fixed earlier time; no wall-clock sleep decides staleness.
touch -d '2001-01-01 UTC' "$gd/$install_stamp"
echo x > "$gd/frontend/cli/src/main/A.java"
touch -d '2002-01-01 UTC' "$gd/frontend/cli/src/main/A.java"
touch "$gd/$install_dir/.built"
GD_LOG="$gd/log" ACHATES_NO_REBUILD=1 "$gd/bin/achates" > /dev/null 2>&1
[ "$?" = 0 ] && [ ! -e "$gd/log" ]
check "ACHATES_NO_REBUILD=1 starts a stale install without Gradle" "$?"
GD_LOG="$gd/log" env -u ACHATES_NO_REBUILD "$gd/bin/achates" > /dev/null 2>&1
[ "$?" = 0 ] && [ "$(cat "$gd/log")" = '-q :frontend:cli:installDist' ] \
  && [ "$gd/$install_stamp" -nt "$gd/frontend/cli/src/main/A.java" ] && [ ! -e "$gd/$install_dir/.built" ]
check "a standalone stale launcher rebuilds and updates the same external marker" "$?"
rm -f "$gd/log"
GD_LOG="$gd/log" env -u ACHATES_NO_REBUILD "$gd/bin/achates" > /dev/null 2>&1
[ "$?" = 0 ] && [ ! -e "$gd/log" ]
check "a current standalone launcher does not rebuild" "$?"

# Replay an old memo entry, including its former in-install marker. The restore
# must finish before the launcher runs and the published install must be pure.
mkdir -p "$gd/cache/gate/install/old"
cp -a "$gd/$install_dir/." "$gd/cache/gate/install/old/"
touch "$gd/cache/gate/install/old/.built"
rm -rf "$gd/$install_dir"
rm -f "$gd/$install_stamp"
( cd "$gd" && export ACHATES_CACHE="$gd/cache" GD_LOG="$gd/log" && unset ACHATES_NO_REBUILD && install_cli old ) > "$gd/restore.out"
[ "$?" = 0 ] && grep -q 'the CLI is the install of the memo store' "$gd/restore.out" \
  && [ -f "$gd/$install_stamp" ] && [ ! -e "$gd/$install_dir/.built" ] && [ ! -e "$gd/log" ]
check "a legacy memo copy restores with only an external marker and needs no Gradle" "$?"
( cd "$gd" && export ACHATES_CACHE="$gd/cache" GD_LOG="$gd/log" && unset ACHATES_NO_REBUILD && install_cli new ) > /dev/null
[ "$?" = 0 ] && [ -x "$gd/cache/gate/install/new/bin/achates" ] \
  && [ ! -e "$gd/cache/gate/install/new/.built" ] && [ ! -e "$gd/log" ]
check "new memo entries contain no launcher marker" "$?"
# A marker alone cannot make a missing launcher current.
rm -f "$gd/$install_dir/bin/achates"
( cd "$gd" && export ACHATES_CACHE="$gd/cache" GD_LOG="$gd/log" && unset ACHATES_NO_REBUILD && install_cli old ) > /dev/null
[ "$?" = 0 ] && [ -x "$gd/$install_dir/bin/achates" ] && [ ! -e "$gd/log" ]
check "an external marker with a missing launcher still restores the install" "$?"

# Exercise the real wrapper's argument construction, with Java as the boundary.
# The mock Java never loads Gradle, so these checks need no daemon or CPU 0. Which build Gradle selects, and so whether
# the init script excludes the task, is Gradle's to decide: tests/fixtures/review/M6-S1-f4 runs real Gradle for that.
mkdir -p "$gd/wrapper" "$gd/jdk/bin"
cp gradlew "$gd/wrapper/gradlew"
cat > "$gd/jdk/bin/java" <<'EOF'
#!/bin/sh
printf '%s\n' "$@" > "$GD_LOG"
EOF
chmod +x "$gd/jdk/bin/java"
ready="$(
  cd "$gd/wrapper" || exit 1
  memo_prepare() { :; }
  install_prepare() { :; }
  install_key() { echo key; }
  step() { return 0; }
  install_step
  [ "$ACHATES_NO_REBUILD" = 1 ] && printf '%s' "$ACHATES_INSTALL_READY_ROOT"
)"
[ "$ready" = "$gd/wrapper" ]
check "the install step exports the prepared checkout's physical path" "$?"
# What Gradle's main class receives: everything after it, one word per line.
wrapper_args() { sed '1,/^org\.gradle\.wrapper\.GradleWrapperMain$/d' "$gd/java.log"; }
# The wrapper's own words under the variable: the options, then the init script, ahead of every word of the caller.
ready_opts=$'--no-configuration-cache\n-I\n'"$gd/wrapper/gradle/install-ready.init.gradle"
( cd "$gd/wrapper" && GD_LOG="$gd/java.log" JAVA_HOME="$gd/jdk" ACHATES_INSTALL_READY_ROOT="$ready" \
    sh ./gradlew -q :frontend:cli:installDist )
[ "$?" = 0 ] && [ "$(wrapper_args)" = "$ready_opts"$'\n-q\n:frontend:cli:installDist' ]
check "prepared-checkout calls configure the graph afresh and pass the init script that excludes even an explicit installDist, before the caller's words" "$?"
rm -f "$gd/java.log"
( cd "$gd" && GD_LOG="$gd/java.log" JAVA_HOME="$gd/jdk" ACHATES_INSTALL_READY_ROOT="$ready" \
    sh "$gd/wrapper/gradlew" -q help )
[ "$?" = 0 ] && [ "$(wrapper_args)" = "$ready_opts"$'\n-q\nhelp' ]
check "the prepared checkout's wrapper adds only its two options to a build selected by its working directory (the init script, not the wrapper, tells which build that is)" "$?"
rm -f "$gd/java.log"
( cd "$gd" && GD_LOG="$gd/java.log" JAVA_HOME="$gd/jdk" ACHATES_INSTALL_READY_ROOT="$ready" \
    sh "$gd/wrapper/gradlew" -q -p "$gd/wrapper" :frontend:cli:test )
[ "$?" = 0 ] && [ "$(wrapper_args)" = "$ready_opts"$'\n-q\n-p\n'"$gd/wrapper"$'\n:frontend:cli:test' ]
check "-p reaches Gradle untouched when the prepared checkout's wrapper is called elsewhere" "$?"
rm -f "$gd/java.log"
( cd "$gd" && GD_LOG="$gd/java.log" JAVA_HOME="$gd/jdk" ACHATES_INSTALL_READY_ROOT="$ready" \
    sh "$gd/wrapper/gradlew" -q -p"$gd/wrapper" :frontend:cli:test )
[ "$?" = 0 ] && [ "$(wrapper_args)" = "$ready_opts"$'\n-q\n-p'"$gd/wrapper"$'\n:frontend:cli:test' ]
check "attached -p reaches Gradle untouched when the prepared checkout's wrapper is called elsewhere" "$?"
rm -f "$gd/java.log"
( cd "$gd/wrapper" && GD_LOG="$gd/java.log" JAVA_HOME="$gd/jdk" ACHATES_INSTALL_READY_ROOT="$ready" \
    sh ./gradlew -q --project-dir="$gd" help )
[ "$?" = 0 ] && [ "$(wrapper_args)" = "$ready_opts"$'\n-q\n--project-dir='"$gd"$'\nhelp' ]
check "--project-dir reaches Gradle untouched when the prepared checkout's wrapper selects another build" "$?"
rm -f "$gd/java.log"
( cd "$gd/wrapper" && GD_LOG="$gd/java.log" JAVA_HOME="$gd/jdk" ACHATES_INSTALL_READY_ROOT="$ready" \
    sh ./gradlew -q -p"$gd" help )
[ "$?" = 0 ] && [ "$(wrapper_args)" = "$ready_opts"$'\n-q\n-p'"$gd"$'\nhelp' ]
check "attached -p reaches Gradle untouched when the prepared checkout's wrapper selects another build" "$?"
rm -f "$gd/java.log"
# F3 (round 3): the wrapper does not resolve the project, so a link followed by "..", a file: URI, a relative name and the
# deprecated -b and -c reach Gradle as they are, whatever the shell's cd -P would have made of them.
( cd "$gd" && GD_LOG="$gd/java.log" JAVA_HOME="$gd/jdk" ACHATES_INSTALL_READY_ROOT="$ready" \
    sh "$gd/wrapper/gradlew" -p "$gd/lnk/.." -p "file:$gd/wrapper" -p wrapper -b "$gd/b.gradle" -c "$gd/s.gradle" help )
[ "$?" = 0 ] && [ "$(wrapper_args)" = "$ready_opts"$'\n-p\n'"$gd/lnk/.."$'\n-p\nfile:'"$gd/wrapper"$'\n-p\nwrapper\n-b\n'"$gd/b.gradle"$'\n-c\n'"$gd/s.gradle"$'\nhelp' ]
check "a link followed by .., a file: URI, a relative name, -b and -c reach Gradle as the caller wrote them" "$?"
rm -f "$gd/java.log"
# F4 (round 3): the options go before the caller's words, so none lands after a "--", where Gradle reads task options.
( cd "$gd/wrapper" && GD_LOG="$gd/java.log" JAVA_HOME="$gd/jdk" ACHATES_INSTALL_READY_ROOT="$ready" \
    sh ./gradlew -q help -- --dry-run )
[ "$?" = 0 ] && [ "$(wrapper_args)" = "$ready_opts"$'\n-q\nhelp\n--\n--dry-run' ] && [ "$(tail -1 "$gd/java.log")" = --dry-run ]
check "the wrapper's options stay before a --: nothing is appended after the caller's words" "$?"
rm -f "$gd/java.log"
GD_LOG="$gd/java.log" JAVA_HOME="$gd/jdk" ACHATES_INSTALL_READY_ROOT="$gd/other-checkout" sh "$gd/wrapper/gradlew" -q :frontend:cli:installDist
[ "$?" = 0 ] && [ "$(wrapper_args)" = $'-q\n:frontend:cli:installDist' ]
check "a scratch checkout still installs through its own wrapper" "$?"
rm -f "$gd/java.log"
GD_LOG="$gd/java.log" JAVA_HOME="$gd/jdk" env -u ACHATES_INSTALL_READY_ROOT sh "$gd/wrapper/gradlew" -q :frontend:cli:installDist
[ "$?" = 0 ] && [ "$(wrapper_args)" = $'-q\n:frontend:cli:installDist' ]
check "an ordinary wrapper invocation still installs" "$?"
exit "$bad"
