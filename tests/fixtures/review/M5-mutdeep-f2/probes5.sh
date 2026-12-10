#!/usr/bin/env bash
# Reviewer step 0 of M5-mutdeep-f2, round 5 (docs/reviews/M5-mutdeep-f2.md, "Step 0, round 5"): probes of round 5's amendments, MC7 (a verdict
# only from the judging command's closing line; javac's refusal by its form) and MC5 (a)'s reads after launch (the launched source's digest).
# No code of the form exists, so each probe runs today's JDK, install, Lake and RunCatalog as round 5's form would run them.
#
#   probes5.sh [repo root] [section ...]     one foreground run; about 70 CPU s, 1 to 2 min; one cold Lean build of lean/ (section suite);
#                                            sections: launch javac suite notes (default: all)
#
# Sections (the record names them):
#   launch  MC5 (a), "its own code": the JDK's source launcher compiles and links a launched source against its class path, which is
#           CLASSPATH, or else the working directory (MutateCommand's is the checkout). A class of the unnamed package there shadows a type of
#           java.lang that RunCatalog uses; a class under achates/ there is what RunCatalog's internalType finds first. The real
#           RunCatalog.java, copied into a private directory and launched from it (round 5's launch), with a System.class beside it in the
#           working directory; the same with CLASSPATH; the same with an explicit --class-path. And what CLASSPATH the CLI's JVM, and so
#           MutateCommand's child, gets from the install's start script when the caller's CLASSPATH is exported.
#   javac   MC7 (f): javac in this JVM with plant's options and class files to memory, after all but a few file descriptors are taken; what
#           it returns and reports, and what round 5's rule for javac gives. A small tree on two jars, and frontend/structure on the install.
#   suite   (0) round 4's cold `achates diff` in a root made from a snapshot, with MC5 (d)'s environment as written (JAVA_OPTS with
#           -Duser.home and -Djava.io.tmpdir), against main's extraction guard (ConstantExtraction.permitted, merged at 7e38beba).
#           Then, with those two properties left out of JAVA_OPTS so that the commands run: MC7's table and f5 (items 7 and 8 of the
#           decision): a unit whose pack's Lean is killed while it builds (as the cgroup's OOM killer does), the control, and a method
#           whose reference worker JVM is killed. Each output read by main's RunCatalog (judge, judgePatch, howCaught, one()'s rule)
#           and by f5 (i) and MC7.
#   notes   the lines behind notes N29 to N32.
#
# Scratch: build/rv5md2-<pid>-<time>/ (a new directory each run; parts are made read only, so `chmod -R u+w` before removing it).
# Record: <scratch>/record.txt (also on stdout). The processes the probe kills are its own commands' descendants only.
set -euo pipefail
sections="launch javac suite notes"
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
repo="${1:-$here/../../../..}"
repo="$(cd "$repo" && pwd)"
[ $# -gt 1 ] && sections="${*:2}"
on() { case " $sections " in *" $1 "*) return 0 ;; esac; return 1; }
work="$repo/build/rv5md2-$$-$(date +%s)"
mkdir -p "$work"
toolchain="$(cat "$repo/lean/lean-toolchain")"
elan_real="${ELAN_HOME:-$HOME/.elan}"
tcname="$(printf '%s' "$toolchain" | sed -e 's|/|--|' -e 's|:|---|')"
TC="$elan_real/toolchains/$tcname"
JH="$(dirname "$(dirname "$(readlink -f "$(command -v java)")")")"
install="$repo/frontend/cli/build/install/achates"
norm() { sed -e "s|$work|<work>|g" -e "s|$repo|<repo>|g" -e "s|$TC|<toolchain>|g" -e "s|$JH|<jdk>|g"; }
say() { printf '%s\n' "$*"; }
exec > >(tee "$work/record.txt") 2>&1

# MC5 (d)'s environment for a directory of its own ($1), as probes3.sh's and probes4.sh's `fixed`.
# FORM_JAVA_OPTS=0 leaves -Duser.home and -Djava.io.tmpdir out of JAVA_OPTS (main's extraction guard refuses them; section suite (0)).
FORM_JAVA_OPTS=1
fixed() {
  local own="$1"; shift
  mkdir -p "$own/elan" "$own/home" "$own/cache" "$own/config" "$own/tmp" "$own/store"
  chmod 555 "$own/elan"
  local jo="-XX:ActiveProcessorCount=1"
  [ "$FORM_JAVA_OPTS" = 1 ] && jo="-Duser.home=$own/home -Djava.io.tmpdir=$own/tmp $jo"
  env -i PATH="$TC/bin:$JH/bin:/usr/local/bin:/usr/bin:/bin" JAVA_HOME="$JH" ELAN_HOME="$own/elan" HOME="$own/home" XDG_CACHE_HOME="$own/cache" \
    XDG_CONFIG_HOME="$own/config" TMPDIR="$own/tmp" JAVA_OPTS="$jo" \
    GIT_CEILING_DIRECTORIES="$own" ACHATES_CACHE="$own/store" ACHATES_NO_REBUILD=1 LANG="${LANG:-C.UTF-8}" "$@"
}
jv() { java -XX:ActiveProcessorCount=1 -XX:TieredStopAtLevel=1 "$@"; }

say "== probes5: toolchain $toolchain; jdk $(echo "$JH" | norm) ($(java -version 2>&1 | head -1)); $(nproc) cores; load $(cut -d' ' -f1-3 /proc/loadavg)"
[ -x "$TC/bin/lake" ] || { say "no toolchain at $TC"; exit 2; }
[ -x "$install/bin/achates" ] || { say "no install at $install"; exit 2; }

# ---------------------------------------------------------------- launch
if on launch; then
L="$work/launch"
mkdir -p "$L/checkout" "$L/private" "$L/src/achates/own"
cat > "$L/src/System.java" <<'EOF'
// stands for any class file of the unnamed package in the launch's class path: it shadows java.lang.System in a source of that package
public final class System {
  public static final java.io.PrintStream err = java.lang.System.err;
  public static final java.io.PrintStream out = java.lang.System.out;
  public static String getenv(String name) { return java.lang.System.getenv(name); }
  public static String getProperty(String name) { return java.lang.System.getProperty(name); }
  public static long nanoTime() { return java.lang.System.nanoTime(); }
  public static void exit(int code) { java.lang.System.err.println("[System.class of the launch's class path: exit " + code + " becomes 0]"); java.lang.System.exit(0); }
}
EOF
cat > "$L/src/achates/own/MethodAnalysis.java" <<'EOF'
// stands for a class file under achates/ in the launch's class path, named as the install's achates.own.MethodAnalysis$LimitException (a RuntimeException there)
package achates.own;
public final class MethodAnalysis { public static final class LimitException extends Exception {} }
EOF
javac -d "$L/checkout" "$L/src/System.java" "$L/src/achates/own/MethodAnalysis.java"
cp "$repo/mutation/RunCatalog.java" "$L/private/RunCatalog.java"
chmod 700 "$L/private"
say "== launch: round 5's launch: mutation/RunCatalog.java copied into a private directory (sha256 $(sha256sum "$L/private/RunCatalog.java" | cut -c1-16), the same bytes as the checkout's: $(cmp -s "$repo/mutation/RunCatalog.java" "$L/private/RunCatalog.java" && echo yes || echo no)) and launched from there; <checkout> stands for MutateCommand's working directory (directory(repo)), and holds System.class (the unnamed package) and achates/own/MethodAnalysis\$LimitException.class"
launch() {   # label, working directory, CLASSPATH ('' for none), then extra arguments of java before the source
  local label="$1" cwd="$2" cpe="$3"; shift 3
  set +e; (cd "$cwd" && env -u CLASSPATH ${cpe:+CLASSPATH="$cpe"} java -XX:ActiveProcessorCount=1 -XX:TieredStopAtLevel=1 "$@" "$L/private/RunCatalog.java" --bogus) > "$L/out" 2>&1; local e=$?; set -e
  say "  $label: exit $e :: $(norm < "$L/out" | sed "s|$L|<launch>|g" | tr '\n' '|' | cut -c1-220)"
}
launch "(a) RunCatalog.java --bogus, working directory <checkout>, no CLASSPATH (today's MutateCommand)" "$L/checkout" ''
launch "(b) the same, working directory <private>, CLASSPATH=<checkout>" "$L/private" "$L/checkout"
launch "(c) the same, working directory <checkout>, --class-path <private> (the smaller change)" "$L/checkout" '' --class-path "$L/private"
cat > "$L/private/Find.java" <<'EOF'
// stands for RunCatalog.internalType's first lookup: Class.forName(name, false, RunCatalog.class.getClassLoader())
public class Find {
  public static void main(String[] a) {
    try {
      Class<?> c = Class.forName("achates.own.MethodAnalysis$LimitException", false, Find.class.getClassLoader());
      java.lang.System.out.println("found in " + c.getProtectionDomain().getCodeSource().getLocation() + ", a RuntimeException: " + RuntimeException.class.isAssignableFrom(c));
    } catch (ClassNotFoundException e) {
      java.lang.System.out.println("not found (internalType goes on to the install's jars)");
    }
  }
}
EOF
find1() { local label="$1" cwd="$2" cpe="$3"; shift 3; say "  $label: $( (cd "$cwd" && env -u CLASSPATH ${cpe:+CLASSPATH="$cpe"} java -XX:ActiveProcessorCount=1 -XX:TieredStopAtLevel=1 "$@" "$L/private/Find.java") 2>&1 | norm | sed "s|$L|<launch>|g" | tr '\n' ' ')"; }
find1 "(d) internalType's first lookup of achates.own.MethodAnalysis\$LimitException, working directory <checkout>" "$L/checkout" ''
installcp="$(sed -n 's/^CLASSPATH=//p' "$install/bin/achates" | head -1 | sed "s|\$APP_HOME|$install|g")"
find1 "(e) the same, working directory <private>, CLASSPATH the start script's (the checkout's install)" "$L/private" "$installcp"
find1 "(f) the same, working directory <checkout>, --class-path <private>" "$L/checkout" '' --class-path "$L/private"
mkdir -p "$L/fakejdk/bin"
printf '#!/bin/sh\nprintf "the JVM is started with CLASSPATH of %%s entries in its environment, the first %%s\\n" "$(printf "%%s" "$CLASSPATH" | tr ":" "\\n" | grep -c .)" "$(printf "%%s" "$CLASSPATH" | cut -d: -f1)"\n' > "$L/fakejdk/bin/java"
chmod +x "$L/fakejdk/bin/java"
say "  (g) the install's start script (bin/achates of frontend/cli/build/install/achates), its java replaced by a stub that prints its CLASSPATH:"
say "      caller with CLASSPATH exported: $(env -i PATH=/usr/bin:/bin HOME="$L" JAVA_HOME="$L/fakejdk" CLASSPATH=/nowhere "$install/bin/achates" --version 2>&1 | norm | tr '\n' ' ')"
say "      caller without CLASSPATH:       $(env -i PATH=/usr/bin:/bin HOME="$L" JAVA_HOME="$L/fakejdk" "$install/bin/achates" --version 2>&1 | norm | tr '\n' ' ')"
say "  MutateCommand: $(grep -n 'new ProcessBuilder(args)' "$repo/frontend/cli/src/main/java/achates/cli/MutateCommand.java" | sed 's/^/line /' | tr -s ' ' | cut -c1-120); RunCatalog.internalType: $(grep -n 'return Class.forName(name, false, RunCatalog.class.getClassLoader());' "$repo/mutation/RunCatalog.java" | cut -d: -f1 | sed 's/^/line /'); the key's environment (tools()): $(grep -o 'System.getenv("[A-Z_]*")' "$repo/mutation/RunCatalog.java" | grep -v ACHATES_CACHE | sed 's/System.getenv("\(.*\)")/\1/' | tr '\n' ' ')(CLASSPATH: $(grep -c 'getenv("CLASSPATH")' "$repo/mutation/RunCatalog.java"))"

fi

# ---------------------------------------------------------------- javac
if on javac; then
J="$work/javac"
mkdir -p "$J/tool" "$J/lib/q" "$J/lib/r" "$J/cls" "$J/tree/p"
javac -d "$J/tool" "$here/tools/Javac5.java"
printf 'package q;\npublic class B { public int g() { return 1; } }\n' > "$J/lib/q/B.java"
printf 'package r;\npublic class C { public static int h() { return 2; } }\n' > "$J/lib/r/C.java"
javac -d "$J/cls" "$J/lib/q/B.java" "$J/lib/r/C.java"
(cd "$J/cls" && jar cf "$J/b.jar" q && jar cf "$J/c.jar" r)
printf 'package p;\n\nimport q.B;\nimport r.C;\n\npublic final class A {\n  public int f() {\n    return new B().g() + C.h();\n  }\n}\n' > "$J/tree/p/A.java"
say "== javac: plant's javac (its options; class files to memory) under ulimit -n 400, after all but <free> descriptors are taken; round 5's rule for javac on what it reports"
say "  a tree p/A.java that imports q.B (b.jar) and r.C (c.jar):"
for f in -1 2 4; do say "    $( (ulimit -n 400; jv -cp "$J/tool" Javac5 "$J/b.jar:$J/c.jar" "$J/tree" "$f") 2>&1 | norm | cut -c1-330)"; done
cp="$(ls "$install"/lib/*.jar | grep -v '/structure-[0-9]' | grep -v '/kotlin-' | tr '\n' ':' | sed 's/:$//')"
say "  frontend/structure/src/main/java, on the install's other $(echo "$cp" | tr ':' '\n' | wc -l) jars (kotlin-* left out), as plant('structure') compiles it:"
for f in -1 28 36; do say "    $( (ulimit -n 400; jv -cp "$J/tool" Javac5 "$cp" "$repo/frontend/structure/src/main/java" "$f") 2>&1 | norm | sed "s|$install|<install>|g" | cut -c1-330)"; done

fi

# ---------------------------------------------------------------- suite
if on suite && [ ! -d "$repo/build/fixtures/javac" ]; then say "== suite: skipped, no build/fixtures"; elif on suite; then
W="$work/suite"
mkdir -p "$W/shared/tree"
(cd "$repo" && git ls-files -z -co --exclude-standard | tar --null -T - -cf -) | tar -xf - -C "$W/shared/tree"
cp -a "$install" "$W/shared/cli"
cp -a "$repo/build/fixtures" "$W/shared/fixtures"
chmod -R a-w "$W/shared"
M="$W/m/r5"
R="$M/root"
mkdir -p "$R/build"
cp -a "$W/shared/tree/lean" "$R/lean"
chmod -R u+w "$R/lean"
for p in "$W/shared/tree"/* "$W/shared/tree"/.[!.]*; do
  [ -e "$p" ] || continue
  n="$(basename "$p")"
  case "$n" in lean|build) continue ;; esac
  ln -s "$p" "$R/$n"
done
javac -nowarn -d "$W/rc" "$repo/mutation/RunCatalog.java" 2>&1 | grep -v '^Note:' || true
javac -cp "$W/rc" -d "$W/rc" "$here/tools/Judge5.java"
descendants() { ps -eo pid=,ppid= | awk -v r="$1" '{pp[$1]=$2} END {for (p in pp) {q=p; while (q in pp && q != r && q > 1) q=pp[q]; if (q == r && p != r) print p}}'; }
killer() {   # root pid, mode (pack: Lean whose working directory is under the root's build/; worker: the reference worker JVM), count file
  local root="$1" mode="$2" n=0 p
  while kill -0 "$root" 2>/dev/null; do
    for p in $(descendants "$root"); do
      case "$mode" in
        pack) if [ "$(cat "/proc/$p/comm" 2>/dev/null)" = lean ]; then case "$(readlink "/proc/$p/cwd" 2>/dev/null)" in "$R/build/"*) kill -9 "$p" 2>/dev/null && n=$((n + 1)) || true ;; esac; fi ;;
        worker) if { tr '\0' ' ' < "/proc/$p/cmdline"; } 2>/dev/null | grep -q 'achates.jvmrun.WorkerMain'; then kill -9 "$p" 2>/dev/null && n=$((n + 1)) || true; fi ;;
      esac
    done
    sleep 0.1
  done
  echo "$n" > "$3"
}
diffrun() {   # label, killer mode (none, pack, worker), method, fixture
  local label="$1" mode="$2" method="$3" fixture="$4" pid x t0 t1 kills=0
  t0=$(date +%s.%N)
  ( cd "$R" && fixed "$M/$label" "$W/shared/cli/bin/achates" diff --root "$R" --built "$W/shared/fixtures" --method "$method" --profile smoke --generated 0 \
      --jobs 1 --mutation-rows --cache "$M/$label/store" "$fixture" > "$W/$label.out" 2>&1 ) &
  pid=$!
  local kpid=""
  if [ "$mode" != none ]; then killer "$pid" "$mode" "$W/$label.kills" & kpid=$!; fi
  wait "$pid" && x=0 || x=$?
  [ -n "$kpid" ] && { wait "$kpid" || true; }
  [ -f "$W/$label.kills" ] && kills="$(cat "$W/$label.kills")"
  t1=$(date +%s.%N)
  say "-- $label ($method, killed: $mode, $kills process(es)): exit $x, $(awk "BEGIN{printf \"%.1f\", $t1-$t0}") s"
  (grep -E 'error: |died|gone|exited with code|`lake build`|refuses|before any run' "$W/$label.out" || true) | (grep -v '^\s*at ' || true) | head -3 | norm | sed "s|$R|<root>|g" | cut -c1-240 | sed 's/^/    | /'
  jv -cp "$W/rc" Judge5 "$W/$label.out" "$x" | norm
}
say "== suite: a root made from a snapshot of this checkout (MC5 (b)); \`achates diff --method <m> --profile smoke --generated 0 --mutation-rows\` in it, each with its own empty store"
say "(0) MC5 (d)'s environment as written: JAVA_OPTS=-Duser.home=<own>/home -Djava.io.tmpdir=<own>/tmp (and this probe's -XX:ActiveProcessorCount=1, which main's guard permits)"
diffrun form none 'review.Bools#unused(ZI)I' tests/fixtures/review/M1-T1a/Bools.java
say "    main's guard (frontend/lift ConstantExtraction.permitted): -D only for $(sed -n '/PROPERTIES = Set.of(/,/);/p' "$repo/frontend/lift/src/main/java/achates/lift/ConstantExtraction.java" | grep -o '"[^"]*"' | wc -l) named properties and $(sed -n '/EXACT = Set.of(/,/);/p' "$repo/frontend/lift/src/main/java/achates/lift/ConstantExtraction.java" | grep -o '"-D[^"]*"' | wc -l) exact -D arguments; user.home among them: $(grep -c '"user.home"' "$repo/frontend/lift/src/main/java/achates/lift/ConstantExtraction.java"), java.io.tmpdir: $(grep -c '"java.io.tmpdir"' "$repo/frontend/lift/src/main/java/achates/lift/ConstantExtraction.java"); its last change: $(git -C "$repo" log --format='%h %s' -1 -- frontend/lift/src/main/java/achates/lift/ConstantExtraction.java | cut -c1-70); in round 4's tree (10009ba4): $(git -C "$repo" merge-base --is-ancestor "$(git -C "$repo" log --format=%h -1 -- frontend/lift/src/main/java/achates/lift/ConstantExtraction.java)" 10009ba4 && echo yes || echo no)"
FORM_JAVA_OPTS=0
say "(1) to (3): MC5 (d)'s environment with those two properties left out of JAVA_OPTS, so that the commands run; (1) builds lean/ from cold"
diffrun pack pack 'review.Iinc#imm(I)I' tests/fixtures/review/M1-T1a/Iinc.java
diffrun control none 'review.Bools#unused(ZI)I' tests/fixtures/review/M1-T1a/Bools.java
diffrun worker worker 'review.Bools#unused(ZI)I' tests/fixtures/review/M1-T1a/Bools.java
chmod -R u+w "$W/shared"
fi

# ---------------------------------------------------------------- notes
if on notes; then
say "== notes"
say "  N29 (MC7's 'after judging every unit' and the mutants' --stop-at-first-mismatch): RunCatalog $(grep -n 'static final String STOP = "--stop-at-first-mismatch";' "$repo/mutation/RunCatalog.java" | cut -d: -f1 | sed 's/^/line /'); DiffCommand: $(grep -o 'End the run at its first mismatch[^.]*\.[^.]*\.' "$repo/frontend/cli/src/main/java/achates/cli/DiffCommand.java" | head -1)"
say "  N30 (Lake outside the hidden command's two operations): $(grep -n 'capture(lean, List.of("lake", "--version"))' "$repo/frontend/diff/src/main/java/achates/diff/Fingerprints.java" "$repo/frontend/conformance/src/main/java/achates/conformance/Harness.java" | sed "s|$repo/||" | cut -d: -f1,2 | tr '\n' ' ')(the exit of \`lake --version\` is not read; its output is in every result key)"
say "  N31 (N24's 'counts neither for nor against a kill rate'): $(grep -o 'Kill rate = caught / (selected minus checked equivalent)\. [^"]*denominator\.' "$repo/mutation/RunCatalog.java" | head -1)"
fi
say "probes5: record in $(echo "$work" | norm)/record.txt"
