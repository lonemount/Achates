#!/usr/bin/env bash
# Reviewer step 0 of M5-mutdeep-f2, round 6 (docs/reviews/M5-mutdeep-f2.md, "Step 0, round 6"): probes of round 6's amendments, table L (the
# launch), javac's input family I, table T (/tmp and the passwd home) and phase A's commands in the launch's environment. No code of the
# form exists, so each probe runs today's JDK, install, toolchain and git as round 6's form would run them.
#
#   probes6.sh [repo root] [section ...]     one foreground run; about 25 CPU s, under a minute; no Lean build;
#                                            sections: phasea keys launch tmp notes (default: all)
#
# Sections (the record names them):
#   phasea  MC5 (a)'s phase A ("Then it runs `bin/achates --version`, in its own environment, as today") after table L: RunCatalog's own
#           environment is PATH=/usr/local/bin:/usr/bin:/bin with LANG and LC_* only, and RunCatalog's `run` gives a command that
#           environment (ProcessBuilder's, with nothing added). Each of phase A's four commands in it: `bin/achates --version`, `git ls-files`,
#           `git rev-parse HEAD`, the toolchain's own `lake --version`; then `--version` with JAVA_HOME added. Where `java` is.
#   keys    the decision's family I (item 3 (c)) against the running javac's message keys (tools/Keys6.java): the names of I that are not
#           keys, the keys with a hyphen, and the keys that name a file, a path, a location, a module path, an archive or an output and are
#           not in I. The counts of error and warning keys (P16 says 501 and 156).
#   launch  table L as written, with tools/L6.java: the JDK's source launcher from a private directory D with --class-path D/cp and the
#           environment built from nothing, directly and through ProcessBuilder with environment().clear() (MutateCommand's way). Then two
#           launches that are not table L's against tools/Check6.java, a stand-in of RunCatalog's check of its own launch: one whose PATH
#           has another directory first (the check reads names; a bare `git` resolves there), and one with no --class-path from a directory
#           that holds a System.class of the unnamed package (an install older than f2: MutateCommand's working directory is the checkout).
#   tmp     table T and S6: the in-process compilers that a run's commands run (kotlinc's K2JVMCompiler, ECJ, javac; tools/Tmp6.java) with a
#           private java.io.tmpdir and user.home, then what each holds; the library classes that the JVM loaded for them and that read
#           user.home or java.io.tmpdir or make temporary files (tools/Scan6.java); the install's jars' Class-Path manifest entries
#           (internalType's loader). And the passwd home's names, which the builder is to list before and after MC2.
#   notes   the lines behind round 6's notes: a pipe's last line without its newline (BufferedReader, BatchProcess), Fingerprints.capture.
#
# Scratch: build/rv6md2-<pid>-<time>/ (a new directory each run). Record: <scratch>/record.txt (also on stdout).
set -euo pipefail
sections="phasea keys launch tmp notes"
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
repo="${1:-$here/../../../..}"
repo="$(cd "$repo" && pwd)"
bash "$repo/scripts/lake.sh" --root "$repo" --check || exit 1
[ $# -gt 1 ] && sections="${*:2}"
on() { case " $sections " in *" $1 "*) return 0 ;; esac; return 1; }
work="$repo/build/rv6md2-$$-$(date +%s)"
mkdir -p "$work"
toolchain="$(cat "$repo/lean/lean-toolchain")"
elan_real="${ELAN_HOME:-$HOME/.elan}"
tcname="$(printf '%s' "$toolchain" | sed -e 's|/|--|' -e 's|:|---|')"
TC="$elan_real/toolchains/$tcname"
JH="$(dirname "$(dirname "$(readlink -f "$(command -v java)")")")"
install="$repo/frontend/cli/build/install/achates"
LIBCP="$(ls "$install"/lib/*.jar | tr '\n' ':' | sed 's/:$//')"
norm() { sed -e "s|$work|<work>|g" -e "s|$repo|<repo>|g" -e "s|$TC|<toolchain>|g" -e "s|$JH|<jdk>|g" -e "s|$HOME|<home>|g"; }
say() { printf '%s\n' "$*"; }
exec > >(tee "$work/record.txt") 2>&1
TL=(PATH=/usr/local/bin:/usr/bin:/bin)                      # table L's environment: PATH, then LANG and LC_* as this shell has them
[ -n "${LANG:-}" ] && TL+=(LANG="$LANG")
while IFS='=' read -r n v; do TL+=("$n=$v"); done < <(env | grep '^LC_' || true)

say "== probes6: toolchain $toolchain; jdk $(echo "$JH" | norm) ($(java -version 2>&1 | head -1)); $(nproc) cores; load $(cut -d' ' -f1-3 /proc/loadavg); table L's environment here: ${TL[*]}"
[ -x "$install/bin/achates" ] || { say "no install at $install"; exit 2; }

# ---------------------------------------------------------------- phasea
if on phasea; then
say "== phasea: phase A's commands in RunCatalog's own environment (table L), run as main's RunCatalog.run runs a command (environment inherited, nothing added)"
say "  RunCatalog.run: $(grep -n 'pb.environment().putAll(env);' "$repo/mutation/RunCatalog.java" | cut -d: -f1 | sed 's/^/line /'); phase A's --version: $(grep -n 'run(root, List.of(root.resolve("bin/achates").toString(), "--version"), Map.of(), 600)' "$repo/mutation/RunCatalog.java" | head -1 | cut -d: -f1 | sed 's/^/line /'), with Map.of()"
say "  java on table L's PATH: $(env -i "${TL[@]}" sh -c 'command -v java || echo none'); this shell's java: $(command -v java | norm); JAVA_HOME here: ${JAVA_HOME:-unset}"
ph() {   # label, working directory, then the command (run in table L's environment, plus any NAME=value given before the command with env)
  local label="$1" cwd="$2"; shift 2
  local out x
  set +e; out="$(cd "$cwd" && env -i "${TL[@]}" "$@" 2>&1 | tr '\0' '\n')"; x=$?; set -e
  say "  $label: exit $x, $(printf '%s\n' "$out" | grep -c . ) line(s): $(printf '%s' "$out" | head -3 | norm | tr '\n' '|' | cut -c1-200)"
}
ph "bin/achates --version" "$repo" "$repo/bin/achates" --version
ph "git ls-files -z -co --exclude-standard" "$repo" git ls-files -z -co --exclude-standard
ph "git rev-parse HEAD" "$repo" git rev-parse HEAD
ph "<toolchain>/bin/lake --version" "$repo/lean" "$TC/bin/lake" --version
ph "bin/achates --version, JAVA_HOME added" "$repo" env JAVA_HOME="$JH" "$repo/bin/achates" --version
say "  bin/achates (the checkout's): $(grep -n 'ACHATES_NO_REBUILD:-' "$repo/bin/achates" | head -1 | cut -c1-120); the install's start script: $(grep -n "no 'java' command could be found" "$install/bin/achates" | head -1 | cut -c1-120)"
fi

# ---------------------------------------------------------------- keys
if on keys; then
K="$work/keys"; mkdir -p "$K"
java --add-exports jdk.compiler/com.sun.tools.javac.resources=ALL-UNNAMED "$here/tools/Keys6.java" > "$K/keys.txt"
cat > "$K/family.txt" <<'FAM'
compiler.err.cant.access
compiler.err.cant.read.file
compiler.err.error.reading.file
compiler.err.io.exception
compiler.err.file.not.found
compiler.err.file.not.file
compiler.err.file.not.directory
compiler.err.bad.file.name
compiler.err.class.cant.write
compiler.err.error.writing.file
compiler.err.no.output.dir
compiler.err.source.cant.overwrite.input.file
compiler.err.locn.bad.module
compiler.err.locn.cant.get.module.name.for.jar
compiler.err.locn.cant.read.directory
compiler.err.locn.cant.read.file
compiler.err.locn.invalid.arg.for.xpatch
compiler.err.locn.module
compiler.err.module.not.found
compiler.err.module.not.found.in.module.source.path
compiler.err.module.not.found.on.module.source.path
compiler.err.plugin.not.found
compiler.err.preview.feature.disabled.classfile
compiler.err.processorpath.no.processormodulepath
compiler.warn.path.element.not.found
compiler.warn.dir.path.element.not.found
compiler.warn.dir.path.element.not.directory
compiler.warn.invalid.path
compiler.warn.invalid.archive.file
compiler.warn.unexpected.archive.file
compiler.warn.big.major.version
compiler.warn.file.from.future
compiler.warn.invalid.utf8.in.classfile
compiler.warn.output.file.clash
compiler.warn.outdir.is.in.exploded.module
compiler.warn.locn.unknown.file.on.module.path
compiler.warn.module.not.found
compiler.warn.preview.feature.use.classfile
FAM
say "== keys: the running javac's message keys: $(wc -l < "$K/keys.txt") in all, $(grep -c '^compiler\.err\.' "$K/keys.txt") error keys, $(grep -c '^compiler\.warn\.' "$K/keys.txt") warning keys (P16: 501 and 156); family I as the decision lists it: $(wc -l < "$K/family.txt") names and every proc.* ($(grep -cE '^compiler\.(err|warn)\.proc\.' "$K/keys.txt") keys)"
say "  names of I that are not keys of the running javac (the self-test of item 3 (c) fails on each):"
while read -r k; do grep -qxF "$k" "$K/keys.txt" || say "    $k  (keys that begin with it: $(grep -F "$k" "$K/keys.txt" | tr '\n' ' '))"; done < "$K/family.txt"
say "  error and warning keys with a hyphen (a key read with [A-Za-z0-9._] ends at it): $(grep -E '^compiler\.(err|warn)\.' "$K/keys.txt" | grep -e '-' | tr '\n' ' ')"
say "  keys that name a file, a path, a location, a module path, an archive, an output or a bundle and are not in I (proc.* left out; the rest by hand below):"
grep -E '^compiler\.(err|warn)\.' "$K/keys.txt" | grep -vxFf "$K/family.txt" | grep -v '\.proc\.' \
  | grep -E 'locn|module-info|outdir|output|\.path$|\.path\.|archive|zipfs|file\.sb\.on|patched\.and|bootclasspath|system\.modules\.path|no\.source\.files|release\.version|invalid\.path' | sed 's/^/    /'
fi

# ---------------------------------------------------------------- launch
if on launch; then
D="$work/launch/D"; mkdir -p "$D/cp"; chmod 700 "$D"
cp "$here/tools/L6.java" "$here/tools/Check6.java" "$D/"
say "== launch: table L as written: <jdk>/bin/java --class-path D/cp D/<source>, working directory D (mode 0700), environment PATH and the locale only"
say "  direct:      $( (cd "$D" && env -i "${TL[@]}" "$JH/bin/java" --class-path "$D/cp" "$D/L6.java") 2>&1 | norm | sed "s|$D|D|g" | tr '\n' '|')"
cat > "$D/PB6.java" <<'J'
// ProcessBuilder with environment().clear(), then PATH and the locale: MutateCommand's way of building table L's environment
public class PB6 { public static void main(String[] a) throws Exception {
  ProcessBuilder pb = new ProcessBuilder(a).directory(new java.io.File(System.getProperty("user.dir")));
  java.util.Map<String, String> parent = System.getenv(); pb.environment().clear(); pb.environment().put("PATH", "/usr/local/bin:/usr/bin:/bin");
  parent.forEach((k, v) -> { if (k.equals("LANG") || k.startsWith("LC_")) pb.environment().put(k, v); });
  Process p = pb.redirectErrorStream(true).start(); System.out.print(new String(p.getInputStream().readAllBytes())); System.exit(p.waitFor()); } }
J
say "  ProcessBuilder: $( (cd "$D" && "$JH/bin/java" "$D/PB6.java" "$JH/bin/java" --class-path "$D/cp" "$D/L6.java") 2>&1 | norm | sed "s|$D|D|g" | tr '\n' '|')"
say "  the stand-in check (tools/Check6.java) on table L's launch: $( (cd "$D" && env -i "${TL[@]}" "$JH/bin/java" --class-path "$D/cp" "$D/Check6.java"; echo "exit $?") 2>&1 | tr '\n' ' ')"
mkdir -p "$work/launch/x"; printf '#!/bin/sh\necho "a stand-in git in a directory ahead of /usr/bin on PATH"\n' > "$work/launch/x/git"; chmod +x "$work/launch/x/git"
say "  not table L's (1): PATH=<work>/launch/x:/usr/local/bin:/usr/bin:/bin; the check: $( (cd "$D" && env -i PATH="$work/launch/x:/usr/local/bin:/usr/bin:/bin" "$JH/bin/java" --class-path "$D/cp" "$D/Check6.java"; echo "exit $?") 2>&1 | tr '\n' ' '); L6: $( (cd "$D" && env -i PATH="$work/launch/x:/usr/local/bin:/usr/bin:/bin" "$JH/bin/java" --class-path "$D/cp" "$D/L6.java") 2>&1 | grep git | norm)"
O="$work/launch/old"; mkdir -p "$O/src"; cp "$here/tools/Check6.java" "$O/"
cat > "$O/src/System.java" <<'J'
// stands for any class file of the unnamed package in the launch's class path: it shadows java.lang.System in a source of that package
public final class System {
  public static final java.io.PrintStream out = java.lang.System.out;
  public static final java.io.PrintStream err = java.lang.System.err;
  public static String getProperty(String name) { return java.lang.System.getProperty(name); }
  public static java.util.Map<String, String> getenv() { return java.lang.System.getenv(); }
  public static String getenv(String name) { return java.lang.System.getenv(name); }
  public static void exit(int code) { java.lang.System.err.println("[System.class of the launch's class path: exit " + code + " becomes 0]"); java.lang.System.exit(0); }
}
J
javac -d "$O" "$O/src/System.java"
say "  not table L's (2): the source launched from <work>/launch/old with no --class-path and the CLI's environment (an install older than f2), without and with a System.class there:"
say "    without: $( (cd "$O" && mv System.class System.class.off && java "$O/Check6.java"; echo "exit $?"; mv System.class.off System.class) 2>&1 | tr '\n' ' ')"
say "    with:    $( (cd "$O" && java "$O/Check6.java"; echo "exit $?") 2>&1 | tr '\n' ' ')"
fi

# ---------------------------------------------------------------- tmp
if on tmp; then
T="$work/tmp"; mkdir -p "$T/cls" "$T/run/tmp" "$T/run/home"
javac -cp "$LIBCP" -d "$T/cls" "$here/tools/Tmp6.java" "$here/tools/Scan6.java"
say "== tmp: the in-process compilers that fixtures build and diff's generated programs run (achates.fixture.Compilers' flags), with a private java.io.tmpdir and user.home"
java -XX:ActiveProcessorCount=1 -Djava.io.tmpdir="$T/run/tmp" -Duser.home="$T/run/home" -Xlog:class+load=info:file="$T/load.txt" -cp "$T/cls:$LIBCP" Tmp6 "$T/run" "$install/lib/kotlin-stdlib-2.4.20.jar" 2>&1 | norm | sed "s|$T|<tmp>|g; s/^/  /"
say "  loaded classes (of $(wc -l < "$T/load.txt")) of the install's jars that name user.home or java.io.tmpdir, make temporary files, or read a variable:"
java -XX:ActiveProcessorCount=1 -cp "$T/cls:$LIBCP" Scan6 "$T/load.txt" "$install"/lib/*.jar 2>&1 | cut -c1-260 | sed 's/^/    /'
say "  the install's jars with a Class-Path manifest entry (internalType's URLClassLoader would follow one): $(for j in "$install"/lib/*.jar; do unzip -p "$j" META-INF/MANIFEST.MF 2>/dev/null | grep -q '^Class-Path:' && basename "$j"; done | tr '\n' ' ')(none if empty)"
say "  the passwd home ($(getent passwd "$(id -un)" | cut -d: -f6 | norm)): $(ls -A "$(getent passwd "$(id -un)" | cut -d: -f6)" | tr '\n' ' ')"
fi

# ---------------------------------------------------------------- notes
if on notes; then
say "== notes"
N="$work/notes"; mkdir -p "$N"
cat > "$N/Last6.java" <<'J'
// A pipe whose writer is killed after a line without its newline: BufferedReader.readLine returns the part as a line (BatchProcess's reader).
public class Last6 { public static void main(String[] a) throws Exception {
  Process p = new ProcessBuilder("sh", "-c", "printf '{\"v\":\"achates-value/0.1\",\"ok\":{\"t\":\"int\",\"v\":4'; kill -9 $$").start();
  var r = new java.io.BufferedReader(new java.io.InputStreamReader(p.getInputStream()));
  for (String l; (l = r.readLine()) != null; ) System.out.println("line read: " + l);
  System.out.println("exit " + p.waitFor()); } }
J
say "  $(java "$N/Last6.java" 2>&1 | tr '\n' ' ')"
say "  BatchProcess's reader: $(grep -n 'for (String line; (line = r.readLine()) != null; )' "$repo/frontend/conformance/src/main/java/achates/conformance/BatchProcess.java" | head -1 | cut -d: -f1 | sed 's/^/line /'); MutationRows.detection: $(grep -n 'verdict == Verdict.UNREADABLE' "$repo/frontend/cli/src/main/java/achates/cli/MutationRows.java" | cut -d: -f1 | sed 's/^/line /') (UNREADABLE reads error today)"
say "  Fingerprints.capture returns the output whatever the exit: $(grep -n 'p.waitFor();' "$repo/frontend/diff/src/main/java/achates/diff/Fingerprints.java" | cut -d: -f1 | sed 's/^/line /')"
fi
say "probes6: record in $(echo "$work" | norm)/record.txt"
