#!/usr/bin/env bash
# Reviewer set for M12-T2b (docs/reviews/M12-T2b.md; plan/M12-tasks.md, "M12-T2b"): the launch frame check in frontend/lift's
# JvmVerifier (R1 exports/opens against the boot layer, R2 the mapped instrumentation library), against docs/notes/m12-t2.md's
# round-6 threat model (its section 1): the launch is bin/achates's on the pinned, unmodified JDK, started with a class path and a
# main class; inside it the self-check refuses what the input-argument loop does not show.
#
# The property, as this set tests it through bin/achates (scripts/gate.sh, review_runs):
#   A1  a plain `extract` passes: the new readings hold on a real class-path launch, so R1/R2 raise no self-check problem and the
#       document is written. (The regression guard: the readings must not refuse the tool's own launch.)
#   A2  --add-exports to ALL-UNNAMED through JAVA_OPTS: the one route that a main jar's Add-Exports would smuggle without an input
#       argument. Since M12-T2d each plant has two legs, and both must hold:
#         the launcher (bin/achates extract, the plant in JAVA_OPTS): bin/achates builds extract's environment from nothing, so the
#           plant never reaches the tool's JVM: exit 0, stdout and the document byte for byte A1's, no refusal on any stream;
#         the JVM (the install's start script, which reads JAVA_OPTS as bin/achates's launch did before M12-T2d and as its other
#           commands' launch still does): the plant is an input argument, so the loop refuses it before R1 would (the comparison
#           this set made through bin/achates before M12-T2d, unchanged: not exit 0, the refusal naming the option, no document).
#   A3  --add-opens to ALL-UNNAMED through JAVA_OPTS: as A2, for Add-Opens.
#   A4  a main-jar launch handed through JAVA_OPTS=-jar: the launcher leg as A2's (the plant does not arrive); the JVM leg is
#       refused by the CLI (picocli, no document): the one route to a manifest's effects reaching R1/R2, and to O6's native-code
#       agent, enters neither through the real launcher nor through its start script.
# R1/R2 firing on a main jar is shown by hand, outside the gate, by tests/fixtures/review/M6-T2d-f1/tools/byhand/o8.sh, and by
# frontend/lift's own process tests; a main jar cannot be launched through bin/achates (A4), so this gate set does not raw-launch one.
#
#   tests/fixtures/review/M12-T2b/run.sh [<repo root>]   (default: the current directory); exit 0 when every check passes.
# Needs java, javac, jar, python3 and bin/achates on the pinned JDK (versions.toml [java]). reads: cli, the TvIntEdges fixture.
set -euo pipefail
root="$(cd "${1:-.}" && pwd)"
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
achates="$root/bin/achates"
script="$root/frontend/cli/build/install/achates/bin/achates"   # the install's start script: the JVM leg's route (reads JAVA_OPTS)
lib="$root/frontend/cli/build/install/achates/lib"
fixture="$root/tests/fixtures/java/spec/TvIntEdges.java"
entry='spec.TvIntEdges#add(II)I'
short='-XX:TieredStopAtLevel=1 -XX:+UseSerialGC -XX:-UsePerfData'

[ -f "$fixture" ] || { echo "FAIL no fixture $fixture"; exit 1; }
[ -d "$lib" ] || "$achates" --version > /dev/null 2>&1 || { echo "FAIL no install lib $lib"; exit 1; }
[ -x "$script" ] || { echo "FAIL no install start script $script"; exit 1; }

mkdir -p "$root/build"
tmp="$(mktemp -d "$root/build/rv-m12t2b.XXXXXX")"
trap 'rm -rf "$tmp"' EXIT
mkdir -p "$tmp/cls"

fail=0
ok() { echo "ok   $1"; }
bad() { echo "FAIL $1"; fail=1; }

# Compile the fixture once; every check extracts the same entry, differing only in the launch.
javac -J-XX:TieredStopAtLevel=1 -J-XX:+UseSerialGC --release 21 -g -d "$tmp/cls" "$fixture" \
  || { echo "FAIL javac $fixture"; exit 1; }

run() {   # run <name> <JAVA_OPTS> [<launch>] -- extracts the entry into $tmp/<name>.json; sets global $code
  # <launch>: bin/achates (the default), or the install's start script. Each run works in a directory of its own and names its
  # document doc.json, so two runs that differ only in the launch print the same bytes; stdout is kept in $tmp/<name>.out, stderr
  # in $tmp/<name>.err, both in $tmp/<name>.log.
  local dir="$tmp/$1.d" log="$tmp/$1.log"
  mkdir -p "$dir"
  ( cd "$dir" && ACHATES_NO_REBUILD=1 JAVA_OPTS="$2" "${3:-$achates}" extract \
    --classpath "$tmp/cls" --compiler javac --entry "$entry" --out doc.json > "$tmp/$1.out" 2> "$tmp/$1.err" ) && code=0 || code=$?
  cat "$tmp/$1.out" "$tmp/$1.err" > "$log"
  [ ! -f "$dir/doc.json" ] || mv "$dir/doc.json" "$tmp/$1.json"
}
dropped() {   # dropped <name> <label> -- the launcher leg: the run <name> (bin/achates, the plant in JAVA_OPTS) is A1's run
  if [ "$code" = 0 ] && [ ! -s "$tmp/$1.err" ] && cmp -s "$tmp/a1.out" "$tmp/$1.out" && cmp -s "$tmp/a1.json" "$tmp/$1.json" \
      && ! grep -q "refuses\|Unknown option" "$tmp/$1.log"; then
    ok "$2: through bin/achates the plant does not arrive: exit 0, stdout and the document equal A1's, no refusal"
  else
    bad "$2 through bin/achates (code=$code, doc=$( [ -f "$tmp/$1.json" ] && echo yes || echo no )): $(head -1 "$tmp/$1.log" | cut -c1-160)"
  fi
}

# A1: the tool's own class-path launch; R1/R2 hold, the document is written.
run a1 "$short"
if [ "$code" = 0 ] && grep -qF "\"$entry\"" "$tmp/a1.json" 2>/dev/null && ! grep -q "launch frame" "$tmp/a1.json" "$tmp/a1.log"; then
  ok "A1 plain extract passes, no launch-frame problem"
else
  bad "A1 plain extract (code=$code): $(head -1 "$tmp/a1.log" | cut -c1-160)"
fi

# A2 / A3: the export and opens routes. The launcher drops the plant; where JAVA_OPTS reaches the JVM it is an input argument, refused.
for a in "a2 --add-exports=java.base/sun.security.util=ALL-UNNAMED" "a3 --add-opens=java.base/java.lang=ALL-UNNAMED"; do
  name="${a%% *}"; opt="${a#* }"
  run "$name-l" "$short $opt"
  dropped "$name-l" "$name $opt"
  run "$name" "$short $opt" "$script"
  if [ "$code" != 0 ] && grep -q "refuses this JVM input argument: $opt" "$tmp/$name.log" && [ ! -f "$tmp/$name.json" ]; then
    ok "$name $opt, the JVM (start script): refused as an input argument, no document"
  else
    bad "$name $opt, the JVM (start script) (code=$code, doc=$( [ -f "$tmp/$name.json" ] && echo yes || echo no )): $(head -1 "$tmp/$name.log" | cut -c1-160)"
  fi
done

# A4: a main-jar launch handed to the launcher does not arrive; handed to the start script it is refused by the CLI, no document.
python3 -I "$here/tools/mainjar.py" "$tmp/main.jar" "$lib"
run a4-l "$short -jar $tmp/main.jar"
dropped a4-l "A4 main-jar launch (JAVA_OPTS=-jar)"
run a4 "$short -jar $tmp/main.jar" "$script"
if [ "$code" != 0 ] && [ ! -f "$tmp/a4.json" ] && grep -q "Unknown options: '-classpath'" "$tmp/a4.log"; then
  ok "A4 main-jar launch (JAVA_OPTS=-jar), the JVM (start script): refused by the CLI, no document"
else
  bad "A4 main-jar launch, the JVM (start script) (code=$code, doc=$( [ -f "$tmp/a4.json" ] && echo yes || echo no )): $(head -1 "$tmp/a4.log" | cut -c1-160)"
fi

[ "$fail" = 0 ] && echo "PASS M12-T2b: 7 checks" || echo "FAILED M12-T2b"
exit "$fail"
