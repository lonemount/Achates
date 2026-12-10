#!/usr/bin/env bash
# Planted R1-R6 worlds; no repository fixture is edited.
set -euo pipefail
cd "${BASH_SOURCE[0]%/*}/.."
. scripts/gate.sh
mkdir -p .achates-cache
work="$(mktemp -d "$PWD/.achates-cache/loaded-test.XXXXXX")"
trap 'rc=$?; if [[ "$rc" != 0 ]]; then tail -n 20 "$work"/*.out 2>/dev/null || true; fi; rm -rf "$work"' EXIT
root="$PWD"
mkdir -p "$work/repo" "$work/src/achates/cli" "$work/src/achates/lib"
cp scripts/ReviewInstall.java "$work/ReviewInstall.java"
cat > "$work/src/achates/cli/Main.java" <<'JAVA'
package achates.cli;
import java.util.zip.*;
import java.nio.file.*;
public final class Main {
    public static void main(String[] a) throws Exception {
        switch (a[0]) {
            case "version" -> System.out.println("ok");
            case "extra" -> System.out.println(Extra.value());
            case "library" -> System.out.println(achates.lib.Lib.value());
            case "memo" -> { Class.forName("achates.cli.Extra"); System.out.println("memo hit"); }
            case "resource" -> {
                if (Main.class.getResourceAsStream("Extra.class") == null) throw new Exception("missing Extra.class resource");
                System.out.println("resource ok");
            }
            case "handled" -> System.out.println(Main.class.getResourceAsStream("Extra.class") == null ? "absent" : "present");
            case "jar-resource" -> {
                try (var zip = new ZipFile(a[1])) { System.out.println(zip.getEntry("resource.txt").getName()); }
            }
            case "comment" -> {
                String comment = null;
                if (Files.isRegularFile(Path.of(a[1])))
                    try (var zip = new ZipFile(a[1])) { comment = zip.getComment(); }
                System.out.println(comment == null ? "none" : comment);
            }
            case "set-comment" -> {
                Path jar = Path.of(a[1]), temp = Files.createTempFile(jar.getParent(), "comment-", ".jar");
                try (var zip = new ZipFile(jar.toFile()); var out = new ZipOutputStream(Files.newOutputStream(temp))) {
                    out.setComment(a[2]);
                    var entries = zip.entries();
                    while (entries.hasMoreElements()) {
                        var original = entries.nextElement();
                        var entry = new ZipEntry(original.getName()); entry.setTime(0); out.putNextEntry(entry);
                        try (var in = zip.getInputStream(original)) { in.transferTo(out); }
                        out.closeEntry();
                    }
                }
                Files.move(temp, jar, StandardCopyOption.REPLACE_EXISTING);
            }
            default -> throw new Exception(a[0]);
        }
    }
}
JAVA
cat > "$work/src/achates/cli/Extra.java" <<'JAVA'
package achates.cli;
public final class Extra { public static int value() { return 42; } }
JAVA
cat > "$work/src/achates/lib/Lib.java" <<'JAVA'
package achates.lib;
public final class Lib { public static int value() { return 41; } }
JAVA
javac --release 21 -d "$work/classes" "$work"/src/achates/{cli,lib}/*.java
mkdir -p "$work/repo/frontend/cli/build/install/achates/"{bin,lib} "$work/repo/frontend/lib" "$work/repo/bin" "$work/repo/scripts"
install="$work/repo/frontend/cli/build/install/achates"
jar --create --file "$install/lib/cli-1.jar" -C "$work/classes" achates/cli
printf 'resource\n' > "$work/resource.txt"
jar --create --file "$install/lib/lib-1.jar" -C "$work/classes" achates/lib -C "$work" resource.txt
jar --create --file "$install/lib/external-1.jar" -C "$work" resource.txt
cat > "$install/bin/achates" <<'SH'
#!/usr/bin/env bash
app="$(cd "${BASH_SOURCE[0]%/*}/.." && pwd)"
exec java ${JAVA_OPTS:-} -cp "$app/lib/*" achates.cli.Main "$@"
SH
cp "$install/bin/achates" "$install/bin/achates.bat"
chmod +x "$install/bin/achates"
cp bin/achates "$work/repo/bin/achates"
cp -pLr scripts/. "$work/repo/scripts/"
touch "$work/repo/frontend/"{cli,lib}/build.gradle.kts
printf '**Milestone:** M5\n' > "$work/repo/STATUS.md"
printf 'declared\n' > "$work/repo/input"
mkdir -p "$work/repo/lean/.lake" "$work/repo/frontend/lib/build/libs" "$work/repo/build/fixtures/javac/synthetic/Declared"
printf 'stale\n' > "$work/repo/lean/.lake/stale.trace"
printf 'def a := 41\n' > "$work/repo/lean/A.lean"
printf 'old output\n' > "$work/repo/frontend/lib/build/libs/stale.jar"
printf 'bytecode\n' > "$work/repo/build/fixtures/javac/synthetic/Declared/Declared.class"
printf 'ignored output\n' > "$work/repo/build/unknown"
cat > "$work/repo/.gitignore" <<'TXT'
**/build/
lean/.lake/
.achates-cache/
TXT
# Selection uses ordinary tracked files, with ignored build outputs present.
git init -q "$work/repo"
git -C "$work/repo" add .
cd "$work/repo"
ACHATES_CACHE="$work/cache"; export ACHATES_CACHE
JAVA_OPTS=''; export JAVA_OPTS
MEMO_VERSIONS="$(tree_versions "$PWD")"; READS_TMP="$work/tmp"; mkdir -p "$READS_TMP"
READS_INSTALL_INDEX=""; reads_install_prepare
cat > "$work/LogNames.java" <<'JAVA'
import java.io.*;
import java.nio.charset.StandardCharsets;
import java.nio.file.*;
import java.util.*;
final class LogNames {
    static byte[] mutf(String name) throws IOException {
        var bytes = new ByteArrayOutputStream();
        try (var out = new DataOutputStream(bytes)) { out.writeUTF(name); }
        return Arrays.copyOfRange(bytes.toByteArray(), 2, bytes.size());
    }
    static void line(OutputStream out, byte[] name, String source) throws IOException {
        out.write("[0.1s][info][class,load] ".getBytes(StandardCharsets.US_ASCII));
        out.write(name);
        out.write((" source: " + source + "\n").getBytes(StandardCharsets.UTF_8));
    }
    public static void main(String[] args) throws Exception {
        for (String name : List.of("pkg.S\ud800", "pkg.N\0", "pkg.\ud83d\ude00", "pkg.Space Name", "pkg.\u0001", "pkg.é")) {
            if (!ReviewInstall.className(new String(mutf(name), StandardCharsets.ISO_8859_1)).equals(name))
                throw new AssertionError("modified UTF-8 round trip");
        }
        Path root = Path.of(args[0]), logs = Files.createDirectories(root.resolve("logs"));
        List<String> entries = List.of("pkg/Main.class", "pkg/é.class", "pkg/\ud83d\ude00.class", "pkg/Space Name.class", "pkg/\u0085.class", "pkg/ą.class", "pkg/Extra.class");
        Files.write(root.resolve("entries"), entries.stream().map(e -> "cli\tcli-1.jar\t" + e + "\thash").toList());
        String source = "file:/tmp/world/frontend/cli/build/install/achates/lib/cli-1.jar";
        Path log = logs.resolve("classes-1.log"), trace = root.resolve("trace");
        try (var out = Files.newOutputStream(log)) {
            for (String e : entries.subList(0, entries.size() - 1)) line(out, mutf(e.substring(0, e.length() - 6).replace('/', '.')), source);
            line(out, mutf("pkg.S\ud800"), "__JVM_DefineClass__");
            line(out, mutf("pkg.N\0"), "__JVM_DefineClass__");
        }
        ReviewInstall.collect(root, logs, trace);
        Set<String> expected = new TreeSet<>();
        for (String e : entries.subList(0, entries.size() - 1)) expected.add("cli-1.jar\t" + e);
        if (!ReviewInstall.trace(trace).equals(expected)) throw new AssertionError("collected modified UTF-8 entries");
        // URI syntax, file-URI constraints and provider/path errors all skip
        // only their own record. Include them between valid install records.
        List<String> skipped = List.of("file:x source: __JVM_LookupDefineClass__",
                "file:/tmp/a b/", "file:/tmp/#fragment", "file:/tmp/?query",
                "file:/tmp/%", "file:/tmp/%00", "file://host/tmp/a.jar",
                "file:opaque", "file:///tmp/é.jar", "file:/", "file:",
                "missing-provider:/tmp/a.jar", "http://host/tmp/a.jar");
        for (String bad : skipped) {
            if (ReviewInstall.sourcePath(bad).isPresent()) throw new AssertionError("accepted source: " + bad);
            try (var out = Files.newOutputStream(log)) {
                line(out, mutf("pkg.Main"), source);
                line(out, mutf("pkg.Extra"), bad);
                line(out, mutf("pkg.Space Name"), source);
            }
            ReviewInstall.collect(root, logs, trace);
            if (!ReviewInstall.trace(trace).equals(Set.of("cli-1.jar\tpkg/Main.class", "cli-1.jar\tpkg/Space Name.class")))
                throw new AssertionError("source skip lost valid records: " + bad);
        }
        if (ReviewInstall.sourcePath(null).isPresent()) throw new AssertionError("null source");
        for (String valid : List.of(source, "file:/tmp/a%20b.jar", "file:/tmp/%C3%A9.jar", "file:/tmp/%23%3F.jar")) {
            if (ReviewInstall.sourcePath(valid).isEmpty()) throw new AssertionError("skipped valid source: " + valid);
        }
        // A malformed or unrepresentable project name keeps every class of its
        // jar. A passing run neither throws nor gets a silently smaller trace.
        for (byte[] name : List.of(mutf("pkg.S\ud800"), new byte[] {(byte)0xed, (byte)0xa0})) {
            try (var out = Files.newOutputStream(log)) { line(out, name, source); }
            ReviewInstall.collect(root, logs, trace);
            if (ReviewInstall.trace(trace).size() != entries.size()) throw new AssertionError("conservative name fallback");
        }
    }
}
JAVA
env -u JAVA_TOOL_OPTIONS -u JDK_JAVA_OPTIONS -u _JAVA_OPTIONS javac --release 21 -Xlint:all -Werror -cp "$READS_INSTALL_INDEX/classes" -d "$READS_INSTALL_INDEX/classes" "$work/LogNames.java"
mkdir -p "$work/name-test"
env -u JAVA_TOOL_OPTIONS -u JDK_JAVA_OPTIONS -u _JAVA_OPTIONS java -XX:TieredStopAtLevel=1 -XX:+UseSerialGC -cp "$READS_INSTALL_INDEX/classes" LogNames "$work/name-test"
reindex() { reads_install index "$install" "$READS_INSTALL_INDEX/projects" "$READS_INSTALL_INDEX"; }
check() { echo "loaded self-test: $*"; }
check 'modified UTF-8 NUL, surrogates, supplementary and spaced names decode; uncertain project names retain the jar'
check 'source parsing is total across URI, provider and path failures; skipped records preserve valid trace entries'
refresh() { MEMO_FILES="$(tree_files "$PWD")"; reads_reset; }
make_set() {
  local name="$1" body="$2" reads="${3:-cli loaded}"
  mkdir -p "tests/fixtures/review/$name"
  printf '%s\n' "$reads" > "tests/fixtures/review/$name/reads"
  printf '#!/usr/bin/env bash\nset -euo pipefail\n%s\n' "$body" > "tests/fixtures/review/$name/run.sh"
  refresh
}
run_set() { reads_loaded_gate "tests/fixtures/review/$1/run.sh" '' 0 > "$work/$1.out" 2>&1; }
state() { reads_loaded_state "tests/fixtures/review/$1/run.sh"; }
make_set base 'bin/achates version'
run_set base
[[ "$(rg -c '^reads run:' "$work/base.out")" == 2 ]]
run_set base; rg -q 'cut memoized' "$work/base.out"
GATE_FRESH=1 run_set base
[[ "$(rg -c '^reads run:' "$work/base.out")" == 1 ]]
check 'GATE_FRESH runs a loaded set despite its stored pass'
check 'cold whole + cut, then cut memo hit'
s="$(state base)"; trace="$(find "$s/hints" -type f | head -1)"
key="$(reads_loaded_key tests/fixtures/review/base/run.sh "$trace")"
gate_opts='-XX:TieredStopAtLevel=1 -XX:+UseSerialGC -XX:-UsePerfData'
[[ "$key" == "$(JAVA_OPTS="$gate_opts" reads_loaded_key tests/fixtures/review/base/run.sh "$trace")" ]]
[[ "$key" == "$(MEMO_VERSIONS='' reads_loaded_key tests/fixtures/review/base/run.sh "$trace")" ]]
[[ "$key" != "$(JAVA_OPTS='-Xmx128m' reads_loaded_key tests/fixtures/review/base/run.sh "$trace")" ]]
[[ "$key" != "$(MEMO_VERSIONS='changed toolchain' reads_loaded_key tests/fixtures/review/base/run.sh "$trace")" ]]
check 'gate, deep and standalone proof share a key; caller options and changed tool versions still move it'
# An unselected command entry changes the whole key, not this cut's.
whole="$(reads_loaded_key tests/fixtures/review/base/run.sh whole)"
printf 'changed bytecode\n' > "$work/classes/achates/cli/Extra.class"
jar --update --file "$install/lib/cli-1.jar" -C "$work/classes" achates/cli/Extra.class
reindex
[[ "$key" == "$(reads_loaded_key tests/fixtures/review/base/run.sh "$trace")" ]]
[[ "$whole" != "$(reads_loaded_key tests/fixtures/review/base/run.sh whole)" ]]
reads_install copy "$READS_INSTALL_INDEX" "$trace" "$work/archive-a"
jar --update --file "$install/lib/cli-1.jar" -C "$work/classes" achates/cli/Extra.class
reindex
reads_install copy "$READS_INSTALL_INDEX" "$trace" "$work/archive-b"
cmp "$work/archive-a/lib/cli-1.jar" "$work/archive-b/lib/cli-1.jar"
# Restore a real class, then rebuild the inventory.
javac --release 21 -d "$work/classes" "$work/src/achates/cli/Extra.java"
jar --update --file "$install/lib/cli-1.jar" -C "$work/classes" achates/cli/Extra.class
reindex
check 'unloaded CLI class and its inlined constant excluded, whole key moves'
# Trace copied from another branch is only a hint: changed loaded bytes move key.
sed 's/"ok"/"changed"/' "$work/src/achates/cli/Main.java" > "$work/src/achates/cli/New.java"
mv "$work/src/achates/cli/New.java" "$work/src/achates/cli/Main.java"
javac --release 21 -cp "$work/classes" -d "$work/classes" "$work/src/achates/cli/Main.java"
jar --update --file "$install/lib/cli-1.jar" -C "$work/classes" achates/cli/Main.class
reindex
[[ "$key" != "$(reads_loaded_key tests/fixtures/review/base/run.sh "$trace")" ]]
check 'old-branch trace never hides changed loaded bytes'
rawkey="$(reads_loaded_key tests/fixtures/review/base/run.sh "$trace")"
printf '\n# launcher change\n' >> "$install/bin/achates.bat"
reindex
[[ "$rawkey" != "$(reads_loaded_key tests/fixtures/review/base/run.sh "$trace")" ]]
rawkey="$(reads_loaded_key tests/fixtures/review/base/run.sh "$trace")"
printf '\n' >> "$install/lib/external-1.jar"
reindex
[[ "$rawkey" != "$(reads_loaded_key tests/fixtures/review/base/run.sh "$trace")" ]]
check 'both scripts and whole external bytes are keyed; copied ZIP bytes stable'
# R1: only declared files, independent git, copies, no checkout .lake/build outputs.
make_set world '[ -f input ]; [ ! -e frontend/lib/build/libs/stale.jar ]; [ ! -e lean/.lake/stale.trace ]; [ ! -e build/unknown ]; [ ! -e build/fixtures ]; [ "$(git rev-parse --show-toplevel)" = "$PWD" ]; [ -z "${JAVA_TOOL_OPTIONS:-}${JDK_JAVA_OPTIONS:-}${_JAVA_OPTIONS:-}${ACHATES_OPTS:-}" ]; echo modified > input; bin/achates version' $'cli loaded\npath input\npath lean\npath frontend/lib'
JAVA_TOOL_OPTIONS=poison JDK_JAVA_OPTIONS=poison _JAVA_OPTIONS=poison ACHATES_OPTS=poison run_set world
[[ "$(cat input)" == declared && "$(cat lean/.lake/stale.trace)" == stale ]]
check 'F5/F9/F10, independent git, environment, writable copies'
# R1's install is justified only by a CLI or fixture/output declaration.
make_set pathonly '[ -f input ]; [ ! -e frontend/cli/build/install/achates ]; [ ! -e frontend/lib/build/libs/stale.jar ]; [ ! -e lean/.lake/stale.trace ]' $'path input\npath frontend/lib\npath lean'
reads_prove tests/fixtures/review/pathonly/run.sh
check 'pure path world has no install or ignored outputs'
# CLI root discovery walks parents for versions.toml. An undeclared marker
# in the enclosing checkout must not become a world's root or input.
printf 'parent-only marker\n' > versions.toml
make_set parentroot 'p="$PWD"; while [[ "$p" != / && ! -f "$p/versions.toml" ]]; do p="${p%/*}"; [[ -n "$p" ]] || p=/; done; [[ "$p" == / ]]; bin/achates version'
run_set parentroot
rm versions.toml
refresh
check 'root discovery cannot climb into the checkout through an undeclared versions.toml'
# Two branch hints: the current gate keeps an older cut, while the newest
# hint includes a resource-only class. R6 must compare the cut actually kept.
cp "$install/lib/cli-1.jar" "$work/hint-original.jar"
printf 'cli-1.jar\tachates/cli/Main.class\n' > "$work/hint-main"
reads_install copy "$READS_INSTALL_INDEX" "$work/hint-main" "$work/hint-no-extra"
cp "$work/hint-no-extra/lib/cli-1.jar" "$install/lib/cli-1.jar"; reindex
printf 'optional\n' > mode
make_set hints 'if [[ "$(cat mode)" == force ]]; then bin/achates memo; else bin/achates handled; fi' $'cli loaded\npath mode'
run_set hints
cp "$work/hint-original.jar" "$install/lib/cli-1.jar"; reindex
printf 'force\n' > mode; refresh; run_set hints
printf 'optional\n' > mode; refresh; run_set hints
rg -q 'cut memoized' "$work/hints.out"
if reads_loaded_compare tests/fixtures/review/hints/run.sh > "$work/hints-compare.out" 2>&1; then exit 1; fi
rg -q 'FINDING' "$work/hints-compare.out"
if JAVA_OPTS="$gate_opts" MEMO_VERSIONS='' reads_loaded_compare tests/fixtures/review/hints/run.sh > "$work/hints-proof.out" 2>&1; then exit 1; fi
rg -q 'FINDING' "$work/hints-proof.out"
GATE_FRESH=1 run_set hints
if reads_loaded_compare tests/fixtures/review/hints/run.sh > "$work/hints-deep.out" 2>&1; then exit 1; fi
rg -q 'FINDING' "$work/hints-deep.out"
check 'R6 compares the gate-matched older cut with gate, proof and fresh-deep contexts'
# A successful cut can load fewer classes than its selector holds. Its pass
# must keep the selector of that world, rather than substitute its own trace.
printf 'force\n' > mode
make_set narrower 'if [[ "$(cat mode)" == force ]]; then bin/achates memo; else bin/achates handled; fi' $'cli loaded\npath mode'
run_set narrower
printf 'optional\n' > mode; refresh; run_set narrower
run_set narrower; rg -q 'cut memoized' "$work/narrower.out"
matched="$(reads_loaded_match_hint tests/fixtures/review/narrower/run.sh "$(state narrower)")"
rg -q 'Extra.class' "${matched#*$'\t'}"
! rg -q 'Extra.class' "$(state narrower)/passes/${matched%%$'\t'*}/trace"
reads_loaded_compare tests/fixtures/review/narrower/run.sh > "$work/narrower-compare.out" 2>&1
check 'the pass stores its exact cut selector even when its run loads fewer classes'
# Resource-only reads must fail cut and mark whole; nonclass entries stay.
make_set resource 'bin/achates resource'
run_set resource; [[ -f "$(state resource)/mark" ]]
run_set resource; rg -q 'whole memoized' "$work/resource.out"
make_set resource 'bin/achates resource # changed set'
[[ ! -f "$(state resource)/mark" ]]
check 'untraced CLI class resource marks; mark clears when set changes'
make_set resource99 'bin/achates resource >/dev/null 2>&1 || exit 99'
run_set resource99; [[ -f "$(state resource99)/mark" ]]
check 'a cut script exit 99 still falls back; only the actual cap is fatal'
make_set jarresource 'bin/achates jar-resource frontend/cli/build/install/achates/lib/lib-1.jar'
run_set jarresource; [[ -f "$(state jarresource)/mark" ]]
check 'resource-only project jar absent and whole fallback marked'
# A JVM that skips JAVA_OPTS can see whole but cannot extend a trace.
make_set untraced 'bin/achates version; java -cp "frontend/cli/build/install/achates/lib/*" achates.cli.Main extra'
run_set untraced; [[ -f "$(state untraced)/mark" ]]
check 'untraced JVM fails cut by missing class and marks whole'
make_set library 'bin/achates library'
run_set library
libtrace="$(find "$(state library)/hints" -type f | head -1)"
libkey="$(reads_loaded_key tests/fixtures/review/library/run.sh "$libtrace")"
printf 'changed\n' > "$work/resource.txt"
jar --update --file "$install/lib/lib-1.jar" -C "$work" resource.txt
reindex
[[ "$libkey" != "$(reads_loaded_key tests/fixtures/review/library/run.sh "$libtrace")" ]]
check 'loaded library is whole including resources'
make_set memo 'bin/achates memo'
run_set memo
rg -q 'Extra.class' "$(state memo)"/hints/*
check 'product memo anchor class is traced and retained'
# Seven launcher starts have seven logs; no five-file rotation.
make_set many 'for n in 1 2 3 4 5 6 7; do bin/achates version; done'
find "$READS_TMP" -path '*/logs/classes-*.log' | LC_ALL=C sort > "$work/logs-before"
run_set many
find "$READS_TMP" -path '*/logs/classes-*.log' | LC_ALL=C sort > "$work/logs-after"
LC_ALL=C comm -13 "$work/logs-before" "$work/logs-after" > "$work/new-logs"
[[ "$(wc -l < "$work/new-logs")" == 14 ]]
[[ "$(sed 's@/[^/]*$@@' "$work/new-logs" | LC_ALL=C sort | uniq -c | awk '$1 == 7' | wc -l)" == 2 ]]
check 'per-PID trace files survive seven JVM starts'
# R5 fallback with a trace that grows: state unchanged, declared input changes.
make_set grows 'bin/achates "$(cat mode)"' $'cli loaded\npath mode' || true
printf 'version\n' > mode; refresh
run_set grows
printf 'extra\n' > mode; refresh
run_set grows
[[ "$(rg -c '^reads run:' "$work/grows.out")" == 2 && ! -f "$(state grows)/mark" ]]
rg -q 'Extra.class' "$(state grows)"/hints/*
run_set grows; [[ "$(rg -c '^reads run:' "$work/grows.out")" == 1 ]]
run_set grows; rg -q 'cut memoized' "$work/grows.out"
check 'stale trace fails, whole grows hint; never more than two runs'
# Stored-cut failure with no new loaded class must mark, independently of locale.
make_set nogrowth 'bin/achates "$(cat mode)"' $'cli loaded\npath mode'
printf 'version\n' > mode; refresh; run_set nogrowth
printf 'resource\n' > mode; refresh; run_set nogrowth
[[ "$(rg -c '^reads run:' "$work/nogrowth.out")" == 2 && -f "$(state nogrowth)/mark" ]]
run_set nogrowth; rg -q 'whole memoized' "$work/nogrowth.out"
printf 'cli-1.jar\tz.class\ncli-1.jar\tA.class\n' > "$work/trace-a"
printf 'cli-1.jar\tA.class\ncli-1.jar\tz.class\n' > "$work/trace-b"
[[ "$(reads_install adds "$READS_INSTALL_INDEX" "$work/trace-a" "$work/trace-b")" == false ]]
printf 'cli-1.jar\tNew.class\n' >> "$work/trace-b"
[[ "$(reads_install adds "$READS_INSTALL_INDEX" "$work/trace-a" "$work/trace-b")" == true ]]
check 'stored cut without growth marks; class-set comparison ignores order and locale'
make_set handled 'bin/achates handled'
run_set handled
if reads_loaded_compare tests/fixtures/review/handled/run.sh > "$work/compare.out" 2>&1; then echo 'missed R6 output finding' >&2; exit 1; fi
rg -q 'FINDING' "$work/compare.out"
reads_loaded_compare tests/fixtures/review/library/run.sh > "$work/equal.out" 2>&1
check 'R6 compares two fresh worlds and catches handled missing resources'
# R6's whole counterpart retains metadata, rather than normalizing away a change.
make_set metadata 'bin/achates comment frontend/cli/build/install/achates/lib/lib-1.jar'
run_set metadata
metatrace="$(find "$(state metadata)/hints" -type f | head -1)"
metakey="$(reads_loaded_key tests/fixtures/review/metadata/run.sh "$metatrace")"
metawhole="$(reads_loaded_key tests/fixtures/review/metadata/run.sh whole)"
java -XX:TieredStopAtLevel=1 -XX:+UseSerialGC -cp "$install/lib/*" achates.cli.Main set-comment "$install/lib/lib-1.jar" 'changed metadata'
reindex
[[ "$metakey" == "$(reads_loaded_key tests/fixtures/review/metadata/run.sh "$metatrace")" ]]
[[ "$metawhole" != "$(reads_loaded_key tests/fixtures/review/metadata/run.sh whole)" ]]
run_set metadata; rg -q 'cut memoized' "$work/metadata.out"
if reads_loaded_compare tests/fixtures/review/metadata/run.sh > "$work/metadata-compare.out" 2>&1; then echo 'missed R6 ZIP metadata change' >&2; exit 1; fi
rg -q 'FINDING' "$work/metadata-compare.out"
check 'whole fallback key hashes original archives; R6 catches metadata-only changes'
# Fixture outputs: whole/guard keep only declared ones; loaded never keeps them.
mkdir -p tests/fixtures/synthetic; touch tests/fixtures/synthetic/Declared.java
make_set fixture '[ -f build/fixtures/javac/synthetic/Declared/Declared.class ]' $'cli\nfixture tests/fixtures/synthetic/Declared.java'
plainworld="$(reads_scratch_make tests/fixtures/review/fixture/run.sh)"
cmp "$install/lib/cli-1.jar" "$plainworld/frontend/cli/build/install/achates/lib/cli-1.jar"
cmp "$install/lib/lib-1.jar" "$plainworld/frontend/cli/build/install/achates/lib/lib-1.jar"
scratch_drop "$plainworld"
reads_prove tests/fixtures/review/fixture/run.sh > "$work/fixture.out" 2>&1
make_set cutfixture '[ ! -e build/fixtures ]' $'cli loaded\nfixture tests/fixtures/synthetic/Declared.java'
reads_prove tests/fixtures/review/cutfixture/run.sh
check 'fixture outputs justified only for whole/guarded installs; ordinary whole copies keep original bytes'
# Queue integration: use the real external wrapper, with a single passing set.
# A no-op sampler here avoids measuring the probe in this stand-in repository.
(
  review_runs() { echo tests/fixtures/review/base/run.sh; }
  probe_ensure() { :; }; probe_failed() { :; }
  probe_stop() { :; }; probe_table() { :; }
  MEMO_TREE=synthetic; T_START="$(now_us)"; TIER_BUDGET_US=0; FAILED=0
  ROWS=(); ROW_CPU_US=0; Q_N=0; BG_DIR="$(mktemp -d "$work/queue.XXXXXX")"; BG_MAX=1
  GATE_COSTS_FILE="$root/scripts/gate-costs.tsv"
  review_begin plain; q_run; review_end plain
  [[ "$FAILED" == 0 && "${ROWS[*]}" == *'ok'* ]]
  bg_cleanup
) > "$work/queue.out" 2>&1
check 'gate queue uses the copied-world runner and its pass store'
# The cap is per invocation: injected CPU measurement, fixed 60000 ms cap.
# No probe constant/budget changes; this exercises the decision branch only.
make_set twocaps 'bin/achates version'
cap_probe="$work/probe.log"; : > "$cap_probe"
cap_judged_ms() { echo 31000; }
reads_loaded_gate tests/fixtures/review/twocaps/run.sh "$cap_probe" 0 > "$work/twocaps.out" 2>&1
[[ "$(rg -c '^reads run:' "$work/twocaps.out")" == 2 ]]
check 'two valid run caps are judged separately even when their sum exceeds 60'
make_set cap 'bin/achates version'
cap_judged_ms() { echo 60001; }
if reads_loaded_gate tests/fixtures/review/cap/run.sh "$cap_probe" 0 > "$work/cap.out" 2>&1; then echo 'missed run cap' >&2; exit 1; fi
rg -q 'OVER CAP' "$work/cap.out"
[[ ! -d "$(state cap)/passes" ]]
check 'over-cap run fails and records no pass'
echo 'loaded self-test: all ok'
