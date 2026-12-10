#!/bin/bash
# kprobes.sh [<repo root>]: compile the probe-only .kt files (no achates-fixture marker) of every review set with the install's kotlinc,
# per set (one file at a time where a set's files clash), into <root>/build/rv1c/k/<set>/. The promoted .kt files are built by
# `achates fixtures build --with-waiting --out build/rv1c/fx` (README).
set -u
root="$(cd "${1:-.}" && pwd)"
lib="$root/frontend/cli/build/install/achates/lib"
one() { ls "$lib"/$1-[0-9]*.jar 2> /dev/null | head -1; }
STDLIB="$(one kotlin-stdlib)"
KCP="$(one kotlin-compiler-embeddable):$STDLIB:$(one kotlin-script-runtime):$(one kotlin-reflect):$(one kotlinx-coroutines-core-jvm):$(one annotations):$(one kotlin-daemon-embeddable):$(one kotlin-build-tools-api)"
out="$root/build/rv1c/k"; rm -rf "$out"; mkdir -p "$out"
kc() { java -XX:ActiveProcessorCount=1 -XX:TieredStopAtLevel=1 -XX:+UseSerialGC -Xmx1g -cp "$KCP" org.jetbrains.kotlin.cli.jvm.K2JVMCompiler -jvm-target 21 -no-stdlib -no-reflect -nowarn -module-name fixture -cp "$STDLIB" "$@"; }
for set in $(find "$root/tests/fixtures/review" -name '*.kt' | sed "s|$root/tests/fixtures/review/||" | cut -d/ -f1 | sort -u); do
  files=()
  for f in $(find "$root/tests/fixtures/review/$set" -name '*.kt' | sort); do grep -q '^// achates-fixture' "$f" || files+=("$f"); done
  [ ${#files[@]} = 0 ] && continue
  mkdir -p "$out/$set"
  if kc -d "$out/$set/all" "${files[@]}" > "$out/$set/kotlinc.txt" 2>&1; then echo "$set: together ok (${#files[@]} files)"
  else
    echo "$set: together failed; one at a time"; rm -rf "$out/$set/all"
    for f in "${files[@]}"; do n="$(basename "$f" .kt)"
      if kc -d "$out/$set/$n" "$f" > "$out/$set/kotlinc-$n.txt" 2>&1; then echo "  $n ok"; else echo "  $n FAILED: $(grep -m1 'error' "$out/$set/kotlinc-$n.txt")"; fi
    done
  fi
done
