#!/usr/bin/env bash
# Reviewer set for M6-P1-f1 (docs/reviews/M6-P1-f1.md): the controlled launch, the image rule by kind + the store rule
# S1-S5, the keys at the checked hash, and part 6's record. Usage, from anywhere:
#   tests/fixtures/review/M6-P1-f1/run.sh [<repo root>]      (default: the current directory)
# Exit 0 when every check passes. Every achates run uses a scratch ACHATES_CACHE under the temp dir, never the shared store.
#
# The property: the runner starts every evidence JVM and the tool's own JVM from the pinned JDK image, checked by its
# bytes against versions.toml [java].image and as one that no one but root can change through the paths it judges, named
# by an absolute path with an environment built from two constants; no caller variable, option file, PATH, JAVA_HOME or
# -Djava.home reaches a started JVM or redirects the image; every memo key that names a JDK names the checked hash; and
# part 6 keeps one record of the check per store, read only after the rule passes, never under --no-cache.
#
# Each check would go red if its rule were removed: without the environment clearing, the option variables in D leak and
# throw ArrayIndexOutOfBoundsException instead of NullPointerException; without the image checks, B/C run; without the
# key change, a label-keyed replay would return; without part 6's store selection, F would write a record under --no-cache.
set -u
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
root="$(cd "${1:-.}" && pwd)"
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp" 2>/dev/null || true' EXIT
fails=0; oks=0
fail() { echo "FAIL $1"; fails=$((fails + 1)); }
ok() { echo "ok   $1"; oks=$((oks + 1)); }

for t in java javac jlink cmp; do command -v "$t" > /dev/null || { echo "M6-P1-f1 review: FAIL $t not on PATH" >&2; exit 1; }; done
"$root/bin/achates" --version > /dev/null 2>&1 || { echo "M6-P1-f1 review: FAIL bin/achates does not run" >&2; exit 1; }
lib="$root/frontend/cli/build/install/achates/lib"
[ -d "$lib" ] || { echo "M6-P1-f1 review: FAIL no install lib at $lib" >&2; exit 1; }
cp="$lib/*"
realhome="$(readlink -f "$(dirname "$(readlink -f "$(command -v java)")")/..")"
opts="-XX:ActiveProcessorCount=1 -XX:TieredStopAtLevel=1 -XX:+UseSerialGC -XX:-UsePerfData"

stdlib="$(ls "$lib"/kotlin-stdlib-*.jar 2>/dev/null | head -1)"
[ -n "$stdlib" ] || { echo "M6-P1-f1 review: FAIL no kotlin-stdlib under $lib" >&2; exit 1; }

# ---- the accepted method p.K#param(I)I; its NPE becomes AIOOBE if a stack-trace option leaks into the worker ---------
mkdir -p "$tmp/src/p" "$tmp/cls"
cat > "$tmp/src/p/K.java" <<'EOF'
package p;
public final class K {
  public static int param(int x) {
    int[] b = null;
    kotlin.jvm.internal.Intrinsics.checkNotNullParameter(b, "b");
    return x;
  }
}
EOF
javac -J-XX:ActiveProcessorCount=1 --release 21 -g -cp "$stdlib" -d "$tmp/cls" "$tmp/src/p/K.java" \
  || { echo "M6-P1-f1 review: FAIL javac on p/K.java" >&2; exit 1; }
echo '{"v":"achates-value/0.1","args":[1]}' > "$tmp/inputs.ndjson"
run_cp="$tmp/cls:$stdlib"

echo "== A. the committed pin reproduces from JdkImage over the installed image"
pin="$(sed -n '/^\[java]/,/^\[/p' "$root/versions.toml" | sed -n 's/^image *= *"\([0-9a-f]\{64\}\)".*/\1/p')"
got="$(java $opts -cp "$cp" achates.verify.JdkImage "$realhome" 2>/dev/null | tr -d '[:space:]')"
if [ -n "$pin" ] && [ "$pin" = "$got" ]; then ok "pin $pin reproduces over $realhome"; else fail "pin mismatch: versions.toml=$pin JdkImage=$got"; fi

echo "== B. a planted image selected as the evidence home is refused (jlink image, planted option)"
jlink --module-path "$realhome/jmods" \
  --add-modules java.se,jdk.unsupported,jdk.management,jdk.zipfs,jdk.compiler \
  --add-options=-XX:MaxJavaStackTraceDepth=4 --no-header-files --no-man-pages --output "$tmp/img" > "$tmp/jlink.txt" 2>&1 \
  || { echo "M6-P1-f1 review: FAIL jlink" >&2; cat "$tmp/jlink.txt" >&2; exit 1; }
b="$(env JAVA_HOME="$tmp/img" ACHATES_NO_REBUILD=1 "JAVA_OPTS=$opts" "ACHATES_CACHE=$tmp/b" \
  "$root/bin/achates" jvm-run --no-cache --heap-check --classpath "$run_cp" --method 'p.K#param(I)I' \
  --inputs "$tmp/inputs.ndjson" 2>&1; echo "exit=$?")"
if echo "$b" | grep -q 'JDK_IMAGE_' && echo "$b" | grep -q 'exit=2'; then ok "JAVA_HOME=<planted image> refused ($(echo "$b" | grep -o 'JDK_IMAGE_[A-Z]*' | head -1))"
else echo "$b"; fail "JAVA_HOME planted image was not refused"; fi

echo "== C. -Djava.home=<planted image> in every option variable that carries the tool's options is refused"
for v in JAVA_TOOL_OPTIONS JDK_JAVA_OPTIONS _JAVA_OPTIONS JAVA_OPTS ACHATES_OPTS; do
  c="$(env "$v=-Djava.home=$tmp/img" ACHATES_NO_REBUILD=1 "ACHATES_CACHE=$tmp/c-$v" \
    "$root/bin/achates" jvm-run --no-cache --heap-check --classpath "$run_cp" --method 'p.K#param(I)I' \
    --inputs "$tmp/inputs.ndjson" 2>&1; echo "exit=$?")"
  if echo "$c" | grep -q 'JDK_IMAGE_' && echo "$c" | grep -q 'exit=2'; then ok "$v=-Djava.home refused"
  else echo "$c"; fail "$v=-Djava.home was not refused"; fi
done

echo "== D. the three option variables set to -XX:MaxJavaStackTraceDepth=4 do not reach the worker (NPE, not AIOOBE)"
for v in JAVA_TOOL_OPTIONS JDK_JAVA_OPTIONS _JAVA_OPTIONS; do
  r="$(env "$v=-XX:MaxJavaStackTraceDepth=4" ACHATES_NO_REBUILD=1 "JAVA_OPTS=$opts" "ACHATES_CACHE=$tmp/d-$v" \
    "$root/bin/achates" jvm-run --no-cache --heap-check --classpath "$run_cp" --method 'p.K#param(I)I' \
    --inputs "$tmp/inputs.ndjson" 2>/dev/null)"
  if echo "$r" | grep -q 'NullPointerException'; then ok "$v does not reach the worker (NullPointerException)"
  elif echo "$r" | grep -q 'ArrayIndexOutOfBoundsException'; then fail "$v LEAKED into the worker (ArrayIndexOutOfBoundsException)"
  else echo "$r"; fail "$v: unexpected result"; fi
done

echo "== E. the plain accepted method throws NullPointerException"
r="$(env ACHATES_NO_REBUILD=1 "JAVA_OPTS=$opts" "ACHATES_CACHE=$tmp/e" "$root/bin/achates" jvm-run --no-cache \
  --heap-check --classpath "$run_cp" --method 'p.K#param(I)I' --inputs "$tmp/inputs.ndjson" 2>/dev/null)"
echo "$r" | grep -q 'NullPointerException' && ok "plain p.K#param: NullPointerException" || { echo "$r"; fail "plain p.K#param"; }

echo "== F. part 6: one image-check record per store with a cache; none under --no-cache"
env ACHATES_NO_REBUILD=1 "JAVA_OPTS=$opts" "ACHATES_CACHE=$tmp/f" "$root/bin/achates" jvm-run --heap-check \
  --classpath "$run_cp" --method 'p.K#param(I)I' --inputs "$tmp/inputs.ndjson" > /dev/null 2>&1
n="$(find "$tmp/f/jdk-image-check" -type f 2>/dev/null | wc -l | tr -d ' ')"
[ "$n" = 1 ] && ok "one jdk-image-check record written to the result store" || fail "jdk-image-check records = $n (want 1)"
env ACHATES_NO_REBUILD=1 "JAVA_OPTS=$opts" "ACHATES_CACHE=$tmp/g" "$root/bin/achates" jvm-run --no-cache --heap-check \
  --classpath "$run_cp" --method 'p.K#param(I)I' --inputs "$tmp/inputs.ndjson" > /dev/null 2>&1
[ ! -e "$tmp/g" ] && ok "--no-cache writes no store and no record" || { echo "store contents: $(find "$tmp/g" -type f)"; fail "--no-cache wrote $(find "$tmp/g" -type f | wc -l) file(s)"; }

echo "== G. the construction: EvidenceJvm names the absolute pinned bin/java and clears the environment"
javac -J-XX:ActiveProcessorCount=1 --release 21 -proc:none -cp "$cp" -d "$tmp/tools" \
  "$here/tools/EnvObserver.java" "$here/tools/LaunchProbe.java" > "$tmp/tools-javac.txt" 2>&1 \
  || { echo "M6-P1-f1 review: FAIL javac on the probe tools" >&2; cat "$tmp/tools-javac.txt" >&2; exit 1; }
g="$(env JAVA_TOOL_OPTIONS=-XX:MaxJavaStackTraceDepth=4 ACHATES_REVIEW_POISON=leaked "ACHATES_CACHE=$tmp/gp" \
  java $opts -cp "$tmp/tools:$cp" achates.review.LaunchProbe "$tmp/tools" 2>&1)"
echo "$g" | grep -q '^ok   launch-construction' && { echo "$g" | grep '^ok'; oks=$((oks + 1)); } || { echo "$g"; fail "launch construction (EvidenceJvm env/exe)"; }

echo "== H. the capped evidence path (/bin/sh) leaks only PWD, which the construction unsets"
h="$(env -i LANG=C.UTF-8 TZ=UTC /bin/sh -c 'ulimit -v 4000000 2>/dev/null; unset PWD; exec env' | sort | tr '\n' ';')"
[ "$h" = "LANG=C.UTF-8;TZ=UTC;" ] && ok "capped child env is exactly LANG,TZ (PWD unset)" || fail "capped child env: $h"

echo
echo "M6-P1-f1 review: $oks ok, $fails failed"
[ "$fails" = 0 ]
