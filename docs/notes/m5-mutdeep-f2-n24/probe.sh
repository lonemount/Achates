#!/usr/bin/env bash
# The twenty-fourth note's probe (architect, 2026-10-16): after main's C1-codecache-f1 (a8f36156) merged into
# M5-mutdeep-f2, a K line that compiles Kotlin starts kotlinc's compile server inside f2's own NativeDomain.
# This builds HEAD's install in a private copy and runs one Kotlin fixture build under K's environment four ways:
# unconfined; in the domain as K's steps start it (--tmp, the session store denied); in the domain without --tmp
# (K0's gate-listing form); and K's form again with the guard-form class-load argument, to see which JVM loads kotlinc.
# Usage, from the checkout: bash docs/notes/m5-mutdeep-f2-n24/probe.sh   (about two minutes; scratch beneath /var/tmp,
# its own stores, removed at the end; nothing written to the checkout or to $ACHATES_CACHE, which it denies).
set -u
checkout=$(git rev-parse --show-toplevel)
session_store=${ACHATES_CACHE:-/cache/achates}
S=$(mktemp -d /var/tmp/m5-f2-n24.XXXXXXXX)
T=$S/tree; I=$T/frontend/cli/build/install/achates
mkdir -p "$T" "$S/classes"
git -C "$checkout" archive HEAD | tar -x -C "$T"
echo "tree: $(git -C "$checkout" rev-parse HEAD)"
(cd "$T" && ./gradlew -q --no-daemon :frontend:cli:installDist > "$S/install.log" 2>&1) || { echo "installDist failed"; exit 2; }
v=$(java -XshowSettings:properties -version 2>&1 | sed -n 's/.*java.specification.version = //p')
javac --release "$v" --enable-preview -d "$S/classes" "$checkout/mutation/NativeDomain.java" 2> "$S/javac.err" || { echo "javac failed"; exit 2; }
F=(tests/fixtures/kotlin/spec/CallPrivate.kt tests/fixtures/review/M3-T1a/Intrinsics.kt)
for mode in plain domain-tmp domain-notmp domain-tmp-classlog; do
  O=$S/$mode; mkdir -p "$O"/home "$O"/tmp "$O"/toolchain-home "$O"/cache "$O"/config "$O"/store "$O"/logs
  pre=(); opts="-XX:TieredStopAtLevel=1 -XX:+UseSerialGC -XX:-UsePerfData"
  domain=(/opt/java/openjdk/bin/java --enable-preview --enable-native-access=ALL-UNNAMED -XX:-UsePerfData
          --class-path "$S/classes" NativeDomain --scratch "$S" --store "$session_store" --deny-read "$session_store")
  case $mode in
    domain-tmp) pre=("${domain[@]}" --tmp --) ;;
    domain-notmp) pre=("${domain[@]}" --) ;;
    domain-tmp-classlog) pre=("${domain[@]}" --tmp --); opts="$opts -Xlog:class+load=info:file=$O/logs/cl-%p.log:uptime,level,tags:filecount=0" ;;
  esac
  start=$(date +%s%N)
  (cd "$T" && env -i PATH=/opt/java/openjdk/bin:/usr/local/bin:/usr/bin:/bin JAVA_HOME=/opt/java/openjdk \
      LANG=en_US.UTF-8 LC_ALL=en_US.UTF-8 LC_CTYPE=en_US.UTF-8 HOME="$O/home" TMPDIR="$O/tmp" ELAN_HOME="$O/toolchain-home" \
      XDG_CACHE_HOME="$O/cache" XDG_CONFIG_HOME="$O/config" ACHATES_CACHE="$O/store" ACHATES_NO_REBUILD=1 JAVA_OPTS="$opts" \
      "${pre[@]}" "$I/bin/achates" fixtures build --out "$O/out" --no-cache "${F[@]}" > "$O/stdout" 2> "$O/stderr" < /dev/null)
  rc=$?
  ms=$(( ($(date +%s%N) - start) / 1000000 ))
  printf '%s\texit %s\twall %s ms\tclass files %s\tcompile servers still running %s\n' "$mode" "$rc" "$ms" \
    "$(find "$O/out" -name '*.class' | wc -l)" "$(pgrep -fc 'achates.fixture.KotlinCompileServer')"
  printf '  stdout: %s\n' "$(tail -n 2 "$O/stdout" | tr '\n' '|')"
  printf '  stderr: %s\n' "$(tr '\n' '|' < "$O/stderr")"
  for f in "$O"/logs/cl-*.log; do
    [ -e "$f" ] || continue
    printf '  class-load log of one JVM: K2JVMCompiler %s, KotlinCompileServer %s, achates.cli.Main %s\n' \
      "$(grep -c 'org.jetbrains.kotlin.cli.jvm.K2JVMCompiler ' "$f")" "$(grep -c 'achates.fixture.KotlinCompileServer ' "$f")" \
      "$(grep -c 'achates.cli.Main ' "$f")"
  done
done
for mode in domain-tmp domain-notmp domain-tmp-classlog; do
  if diff -r "$S/plain/out" "$S/$mode/out" > /dev/null; then echo "$mode: output tree equal to plain's"; else echo "$mode: output tree DIFFERS from plain's"; fi
done
python3 -c 'import shutil,sys; shutil.rmtree(sys.argv[1])' "$S" && echo "scratch removed"
