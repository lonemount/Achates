#!/usr/bin/env bash
# Reviewer set for M12-T2d (docs/reviews/M12-T2d.md; plan/M12-tasks.md, "M12-T2d"): bin/achates sets the environment of the
# launch in which the CLI runs `extract`.
#
# The property: every run of `extract` that bin/achates starts runs in an environment that holds exactly LANG=C.UTF-8, TZ=UTC
# and JAVA_HOME naming the pinned JDK, whatever environment bin/achates is started in, so its document is the golden's bytes
# from any caller environment; the JVM is chosen by a rule that reads nothing of the caller's environment; a form that the
# launcher cannot tell apart from `extract` as the CLI dispatches it starts in that environment too; every other command
# starts as before (the caller's environment reaches it).
#
# Every extract run names its document doc.json in a directory of its own, so that two runs that differ only in the caller's
# environment print the same bytes. doc.json is a FIFO: the tool's JVM waits at it, the set reads /proc/<pid>/environ of that
# JVM (the launcher's exec chain keeps one pid), then reads the document.
#
#   E  the environment (15 checks). Each run must be the control's: the JVM's environment exactly the three, exit 0, the
#      document the golden's bytes (tests/fixtures/expected/ir/javac/java/tricky/AlgoPopCount.ir.json), stdout and stderr the
#      control's bytes.
#        E0   the control: a caller with PATH=/usr/bin:/bin (no java on it), HOME, no LANG, no TZ, no JAVA_HOME
#        E1   a caller with no environment at all (no PATH)
#        E2   the session's own environment, whatever it holds (the task's acceptance)
#        E3-5 the plants of the promise reviews' round 1 (docs/reviews/promise-m12-second.md F9, promise-m12.md O1, on M12-T7):
#             LC_ALL=C, LC_ALL=C.utf8, LANG=C
#        E6   locales of other languages in LANG, LC_ALL, LANGUAGE, LC_CTYPE, LC_MESSAGES
#        E7   TZ=Asia/Kathmandu; E8 TZ of no zone
#        E9   _JAVA_LAUNCHER_DEBUG=1 alone (the java launcher prints its trace on stdout)
#        E10  LC_ALL=C and a class path directory with a name outside ASCII (a JVM under LC_ALL=C cannot name it)
#        E11  CLASSPATH and LD_LIBRARY_PATH naming other directories
#        E12  everything at once: the above, JAVA_HOME and a PATH whose java is a stub that exits 97, JAVA_TOOL_OPTIONS,
#             _JAVA_OPTIONS, JDK_JAVA_OPTIONS, JAVA_OPTS and ACHATES_OPTS each with an option that changes or stops a JVM,
#             ACHATES_CACHE, TMPDIR, NO_COLOR, COLUMNS, TERM
#        E13  `extract @<file>`: an argument file after the command word (the CLI expands it; the launcher has routed already)
#        E14  `-V -h extract`: options before the command word (isolated: the JVM starts although JDK_JAVA_OPTIONS would stop it)
#   R  the routing (2 checks): a form that the CLI runs as `extract` and the launcher cannot tell apart from it.
#        R1   `bin/achates @<file>`, the file holding `extract` and its arguments (picocli expands argument files, on by
#             default): from a caller with LC_ALL=C and JAVA_TOOL_OPTIONS it must be the control's run
#        R2   `bin/achates @<empty file> extract ...` from the control's caller: the same
#   N  the other commands (2 checks): the caller's environment still reaches them.
#        N1   `--version` under JAVA_TOOL_OPTIONS: exit 0, the version, the JVM says it picked the variable up
#        N2   `-- extract ...` is not `extract` to the CLI (exit 2, no document) and stays on the start script (the same)
#   H  the recorded home (3 checks, round 3): the launcher's reading of the record, on a planted install (a scratch root
#      holding this bin/achates and an install whose start script is a stub with the record lines under test; the recorded
#      home's bin/java is a stub that writes the environment it was started in and its arguments), from a polluted caller.
#        H1   a home whose path holds a space, `*`, a quote, `$(id)`, a backslash, a letter outside ASCII and more, and
#             arguments that hold an empty word, `*`, `$HOME`, `k=v`: the java of that home starts in exactly the three
#             variables with the arguments word for word
#        H2   a home whose path holds `=` (env reads the java's path as an assignment: O7 of the review): nothing starts
#             outside the three variables (today nothing starts at all, exit 127)
#        H3   the refusals: no record, two records, three lines that are near the record's form, an empty home, a relative
#             home, a java that is not executable: exit 2 with the launcher's message, nothing started
#   D  --deep only (9 checks; Gradle builds of a copy of the checkout, about 90 s and 1.6 GB of scratch): the JVM of
#      `extract` when the install is built in the caller's environment, by bin/achates's rebuild (D1 to D4, D7 to D9) or by
#      a Gradle run that the launcher did not start (D5, D6).
#        D1   no install, the caller's JAVA_HOME names another directory holding a JDK (a copy whose bin/java logs its
#             arguments): the run starts no `extract` on the caller's JDK, and a document it writes is the golden's
#        D2   then a caller with the pinned JDK's JAVA_HOME: exit 0, the golden's bytes
#        D3   then a source file touched (the install stale) and the same caller: exit 0, the golden's bytes (the rebuild on
#             the pinned JDK decides the JVM, not the build before it)
#        D4   then the caller of D1 again, the install current: exit 0, the golden's bytes, no `extract` on the caller's JDK
#        D5   then, the install current and stamped, `./gradlew :frontend:cli:installDist` run in the copy itself from D1's
#             caller: whatever that build does, the install does not record the caller's JDK
#        D6   then a caller with the pinned JDK's JAVA_HOME (its start rebuilds only a stale install): exit 0, the golden's
#             bytes, no `extract` on the caller's JDK
#        D7   then a source file touched and the same caller: the rebuild after the build that failed restores the install
#             (exit 0, the golden's bytes)
#        D8   then a source file touched and D1's caller (the launcher's own rebuild, over a stamped install): no `extract`
#             on the caller's JDK, and a document it writes is the golden's
#        D9   then a caller with the pinned JDK's JAVA_HOME and ACHATES_NO_REBUILD=1 (the install as D8's build left it, as
#             every gate step after the install step starts it): exit 0, the golden's bytes, no `extract` on the caller's JDK
#
#   tests/fixtures/review/M12-T2d/run.sh [--deep] [<repo root>]   (default: the current directory); exit 0 when every check passes.
# Needs java and javac of the pinned JDK (versions.toml [java]) on PATH, bin/achates with its install, mkfifo, /proc.
# reads: cli, the AlgoPopCount fixture and its golden IR; --deep: the build's sources.
set -euo pipefail
deep=0
if [ "${1:-}" = --deep ]; then deep=1; shift; fi
root="$(cd "${1:-.}" && pwd)"
achates="$root/bin/achates"
fixture="$root/tests/fixtures/java/tricky/AlgoPopCount.java"
golden="$root/tests/fixtures/expected/ir/javac/java/tricky/AlgoPopCount.ir.json"
entries=('tricky.AlgoPopCount#popKernighan(I)I' 'tricky.AlgoPopCount#popLong(J)I' 'tricky.AlgoPopCount#popLongTricks(J)I'
         'tricky.AlgoPopCount#popLoop(I)I' 'tricky.AlgoPopCount#popTricks(I)I' 'tricky.AlgoPopCount#sameCount(II)Z')

[ -f "$fixture" ] || { echo "FAIL no fixture $fixture"; exit 1; }
[ -f "$golden" ] || { echo "FAIL no golden $golden"; exit 1; }
command -v java > /dev/null && command -v javac > /dev/null || { echo "FAIL no java and javac on PATH"; exit 1; }
# The pinned JDK's home, as this session's java names it (real path): what JAVA_HOME must name in the tool's JVM.
pinned="$(dirname "$(dirname "$(readlink -f "$(command -v java)")")")"

mkdir -p "$root/build"
tmp="$(mktemp -d "$root/build/rv-m12t2d.XXXXXX")"
trap 'chmod -R u+w "$tmp" 2> /dev/null; rm -rf "$tmp"' EXIT
mkdir -p "$tmp/home" "$tmp/stub/bin" "$tmp/other"
printf '#!/bin/sh\nexit 97\n' > "$tmp/stub/bin/java"; chmod +x "$tmp/stub/bin/java"

fail=0; checks=0
ok() { checks=$((checks + 1)); echo "ok   $1"; }
bad() { checks=$((checks + 1)); echo "FAIL $1"; fail=1; }

# The fixture's classes, compiled as `achates fixtures build` compiles them for the golden (frontend/fixture, Compilers: the
# pinned javac, --release 21 -g -proc:none -encoding UTF-8); the control's document equal to the golden says they are the same.
classes="$tmp/cls"; mkdir -p "$classes"
javac -J-XX:TieredStopAtLevel=1 -J-XX:+UseSerialGC --release 21 -g -proc:none -encoding UTF-8 -d "$classes" "$fixture" \
  || { echo "FAIL javac $fixture"; exit 1; }
mkdir -p "$tmp/clsé"; cp -r "$classes/." "$tmp/clsé/"

extract_args() {   # extract_args <class path>: the arguments after the command word, into the array args
  local e
  args=(--compiler javac --classpath "$1" --out doc.json)
  for e in "${entries[@]}"; do args+=(--entry "$e"); done
}
expected_env="$(printf 'JAVA_HOME=%s\nLANG=C.UTF-8\nTZ=UTC' "$pinned")"

# go <name> <launcher>: start <launcher> with the arguments of the array cargs, in $tmp/<name>.d, from a caller whose
# environment is the array cenv (and nothing else; `inherit` as its first word: this session's environment and the rest).
# Sets: code (the exit status), seen (the environment of the process once it is a java, sorted; empty when it never was one).
# Leaves $tmp/<name>.out, .err and, when something was written to doc.json, $tmp/<name>.json.
go() {
  local name="$1" launcher="$2" dir="$tmp/$1.d" pid reader exe i
  local -a start=(env -i)
  if [ "${cenv[0]:-}" = inherit ]; then start=(env); cenv=("${cenv[@]:1}"); fi
  mkdir -p "$dir"; mkfifo "$dir/doc.json"
  ( cd "$dir" && exec "${start[@]}" "${cenv[@]}" "$launcher" "${cargs[@]}" > "$tmp/$name.out" 2> "$tmp/$name.err" ) &
  pid=$!
  seen=""
  for ((i = 0; i < 6000; i++)); do
    exe="$(readlink "/proc/$pid/exe" 2> /dev/null || true)"
    case "$exe" in
      */bin/java) seen="$(tr '\0' '\n' < "/proc/$pid/environ" 2> /dev/null | LC_ALL=C sort)"; break ;;
    esac
    # gone, or ended (a zombie until the wait below)
    if [ ! -r "/proc/$pid/status" ] || grep -q '^State:[[:space:]]*Z' "/proc/$pid/status" 2> /dev/null; then break; fi
    sleep 0.01
  done
  cat "$dir/doc.json" > "$tmp/$name.fifo" &
  reader=$!
  wait "$pid" && code=0 || code=$?
  # A run that ended without opening doc.json leaves the reader waiting in its open: be a writer until the reader holds the
  # FIFO (or has ended), then close, which ends its read.
  exec 7<> "$dir/doc.json"
  for ((i = 0; i < 6000; i++)); do
    case "$(readlink "/proc/$reader/fd/3" 2> /dev/null || true)" in */doc.json) break ;; esac
    if [ ! -r "/proc/$reader/status" ] || grep -q '^State:[[:space:]]*Z' "/proc/$reader/status" 2> /dev/null; then break; fi
    sleep 0.01
  done
  exec 7>&-
  wait "$reader" || true
  rm -f "$tmp/$name.json"
  if [ -s "$tmp/$name.fifo" ]; then mv "$tmp/$name.fifo" "$tmp/$name.json"; fi
}

# same <name> <label>: the run <name> is the control's (c0): the three variables and no other, exit 0, the golden's bytes,
# the control's stdout and stderr.
same() {
  local name="$1" why=""
  [ "$code" = 0 ] || why="$why exit $code;"
  if [ "$seen" != "$expected_env" ]; then
    if [ -z "$seen" ]; then why="$why no JVM seen;"
    else why="$why the JVM's environment is not the three: $(printf '%s\n' "$seen" | cut -d= -f1 | tr '\n' ' ' | cut -c1-200);"
      case $'\n'"$seen"$'\n' in *$'\n'"JAVA_HOME=$pinned"$'\n'*) ;; *) why="$why JAVA_HOME is not $pinned;" ;; esac
    fi
  fi
  if [ ! -f "$tmp/$name.json" ]; then why="$why no document;"
  elif ! cmp -s "$golden" "$tmp/$name.json"; then why="$why the document is not the golden's bytes;"; fi
  if [ "$name" != c0 ]; then
    cmp -s "$tmp/c0.out" "$tmp/$name.out" || why="$why stdout is not the control's: $(head -1 "$tmp/$name.out" | cut -c1-120);"
    # The launcher's own shell warns of a locale that the system does not have (as it did before M12-T2d): not the run's words.
    { grep -v ': warning: setlocale: ' "$tmp/$name.err" || true; } > "$tmp/$name.said"
    cmp -s "$tmp/c0.err" "$tmp/$name.said" || why="$why stderr is not the control's: $(head -1 "$tmp/$name.said" | cut -c1-160);"
  fi
  if [ -z "$why" ]; then ok "$2"; else bad "$2:$why"; fi
}

control=(PATH=/usr/bin:/bin HOME="$tmp/home" ACHATES_NO_REBUILD=1)
extract_args "$classes"; plain=("${args[@]}")

# E0: the control. Its stdout is the one line of the document's name and counts; nothing on stderr.
cenv=("${control[@]}"); cargs=(extract "${plain[@]}"); go c0 "$achates"
same c0 "E0 the control: PATH without java, no LANG, TZ or JAVA_HOME"
if ! grep -q '^doc.json: 6 method(s), 0 refused, compiler javac$' "$tmp/c0.out" || [ -s "$tmp/c0.err" ]; then
  echo "FAIL the control's own output: $(head -1 "$tmp/c0.out" | cut -c1-120) / $(head -1 "$tmp/c0.err" | cut -c1-160)"; fail=1
fi

e() {   # e <name> <label> <VAR=value>...: `extract` with the plain arguments from the control's caller and these variables
  local name="$1" label="$2"; shift 2
  cenv=("${control[@]}" "$@"); cargs=(extract "${plain[@]}"); go "$name" "$achates"
  same "$name" "$label"
}

cenv=(ACHATES_NO_REBUILD=1); cargs=(extract "${plain[@]}"); go e1 "$achates"
same e1 "E1 a caller with no environment (no PATH)"
cenv=(inherit ACHATES_NO_REBUILD=1); cargs=(extract "${plain[@]}"); go e2 "$achates"
same e2 "E2 the session's own environment"
e e3 "E3 LC_ALL=C (promise-m12-second F9)" LC_ALL=C
e e4 "E4 LC_ALL=C.utf8 (promise-m12-second F9)" LC_ALL=C.utf8
e e5 "E5 LANG=C (promise-m12 O1)" LANG=C
e e6 "E6 locales of other languages" LANG=tr_TR.UTF-8 LC_ALL=tr_TR.UTF-8 LANGUAGE=tr:de LC_CTYPE=POSIX LC_MESSAGES=de_DE.ISO-8859-1
e e7 "E7 TZ=Asia/Kathmandu" TZ=Asia/Kathmandu
e e8 "E8 TZ of no zone" TZ=:/nonexistent/zone
e e9 "E9 _JAVA_LAUNCHER_DEBUG=1" _JAVA_LAUNCHER_DEBUG=1
extract_args "$tmp/clsé"
cenv=("${control[@]}" LC_ALL=C); cargs=(extract "${args[@]}"); go e10 "$achates"
same e10 "E10 LC_ALL=C and a class path directory named outside ASCII"
e e11 "E11 CLASSPATH and LD_LIBRARY_PATH" CLASSPATH="$tmp/other" LD_LIBRARY_PATH="$tmp/other"
polluted=(LANG=tr_TR.UTF-8 LC_ALL=C LANGUAGE=tr TZ=Asia/Kathmandu _JAVA_LAUNCHER_DEBUG=1 CLASSPATH="$tmp/other"
          LD_LIBRARY_PATH="$tmp/other" JAVA_HOME="$tmp/stub" PATH="$tmp/stub/bin:/usr/bin:/bin"
          JAVA_TOOL_OPTIONS=-Dfile.encoding=ISO-8859-1\ -Duser.language=tr _JAVA_OPTIONS=-XX:AchatesReviewPlant=1
          JDK_JAVA_OPTIONS=--achates-review-plant JAVA_OPTS=--add-opens=java.base/java.lang=ALL-UNNAMED
          ACHATES_OPTS=-Xshare:dump ACHATES_CACHE="$tmp/other/cache" TMPDIR=/nonexistent NO_COLOR=1 COLUMNS=20 TERM=dumb)
e e12 "E12 everything at once" "${polluted[@]}"
{ printf '%s\n' --compiler javac --classpath "$classes" --out doc.json
  for entry in "${entries[@]}"; do printf -- '--entry\n"%s"\n' "$entry"; done; } > "$tmp/options.args"
cenv=("${control[@]}" JAVA_TOOL_OPTIONS=-Dachates.review=1); cargs=(extract "@$tmp/options.args"); go e13 "$achates"
same e13 "E13 extract @<file>: an argument file after the command word"
cenv=("${control[@]}" JDK_JAVA_OPTIONS=--achates-review-plant); cargs=(-V -h extract "${plain[@]}"); go e14 "$achates"
if [ "$code" = 0 ] && [ "$seen" = "$expected_env" ] && [ ! -s "$tmp/e14.err" ] && grep -q '^Usage: achates ' "$tmp/e14.out"; then
  ok "E14 -V -h extract: options before the command word, the environment is the three"
else
  bad "E14 -V -h extract (exit $code): $(printf '%s' "$seen" | cut -d= -f1 | tr '\n' ' ' | cut -c1-120) / $(head -1 "$tmp/e14.err" | cut -c1-160)"
fi

# R: forms that the CLI runs as `extract` (picocli expands an argument file wherever it stands).
{ echo extract; cat "$tmp/options.args"; } > "$tmp/all.args"
: > "$tmp/empty.args"
cenv=("${control[@]}" JAVA_HOME="$pinned" LC_ALL=C JAVA_TOOL_OPTIONS=-Dachates.review=1); cargs=("@$tmp/all.args"); go r1 "$achates"
same r1 "R1 @<file> holding extract and its arguments, from LC_ALL=C and JAVA_TOOL_OPTIONS"
cenv=("${control[@]}" JAVA_HOME="$pinned"); cargs=("@$tmp/empty.args" extract "${plain[@]}"); go r2 "$achates"
same r2 "R2 @<empty file> extract ..."

# N: the other commands start as before.
cenv=("${control[@]}" JAVA_HOME="$pinned" JAVA_TOOL_OPTIONS=-Dachates.review=1); cargs=(--version); go n1 "$achates"
if [ "$code" = 0 ] && grep -q '^achates ' "$tmp/n1.out" && grep -q '^Picked up JAVA_TOOL_OPTIONS: -Dachates.review=1$' "$tmp/n1.err"; then
  ok "N1 --version: the caller's environment reaches the JVM of another command"
else
  bad "N1 --version (exit $code): $(head -1 "$tmp/n1.out" | cut -c1-80) / $(head -1 "$tmp/n1.err" | cut -c1-160)"
fi
cenv=("${control[@]}" JAVA_HOME="$pinned" JAVA_TOOL_OPTIONS=-Dachates.review=1); cargs=(-- extract "${plain[@]}"); go n2 "$achates"
if [ "$code" = 2 ] && [ ! -f "$tmp/n2.json" ] && grep -q '^Picked up JAVA_TOOL_OPTIONS: -Dachates.review=1$' "$tmp/n2.err" \
    && grep -q "Unmatched arguments from index 1: 'extract'" "$tmp/n2.err"; then
  ok "N2 -- extract: not extract to the CLI (exit 2, no document); it stays on the start script"
else
  bad "N2 -- extract (exit $code, doc=$( [ -f "$tmp/n2.json" ] && echo yes || echo no )): $(tail -n +2 "$tmp/n2.err" | head -1 | cut -c1-160)"
fi

# H: the launcher's reading of the recorded home, on a planted install.
hroot() {   # hroot <name> <line>...: the root $tmp/<name>; its install's start script is a stub holding these lines
  local r="$tmp/$1"; shift
  mkdir -p "$r/bin" "$r/frontend/cli/build/install/achates/bin" "$r/frontend/cli/build/install/achates/lib"
  cp "$root/bin/achates" "$r/bin/achates"
  { printf '#!/bin/sh\necho start-script >> "%s"\n' "$r/started"; [ "$#" = 0 ] || printf '%s\n' "$@"; } \
    > "$r/frontend/cli/build/install/achates/bin/achates"
  chmod +x "$r/bin/achates" "$r/frontend/cli/build/install/achates/bin/achates"
  touch "$r/frontend/cli/build/install/.built"
}
hjava() {   # hjava <home> <log>: <home>/bin/java, a stub that writes the environment it was started in and its arguments
  mkdir -p "$1/bin"
  printf '#!/bin/sh\n{ tr "\\0" "\\n" < /proc/$$/environ | LC_ALL=C sort; for a in "$@"; do printf "[%%s]\\n" "$a"; done; } > "%s"\n' "$2" \
    > "$1/bin/java"
  chmod +x "$1/bin/java"
}
hrun() {   # hrun <name> <argument>...: the planted root's launcher from a polluted caller. Sets code.
  local name="$1"; shift
  ( cd "$tmp/$name" && exec env -i PATH="$tmp/stub/bin:/usr/bin:/bin" HOME="$tmp/home" ACHATES_NO_REBUILD=1 LC_ALL=C TZ=Asia/Kathmandu \
      JAVA_HOME="$tmp/stub" JAVA_TOOL_OPTIONS=-Dachates.review=1 JAVA_OPTS=--achates-review-plant X=1 "$tmp/$name/bin/achates" "$@" ) \
    > "$tmp/$name.out" 2> "$tmp/$name.err" && code=0 || code=$?
}

odd="$tmp/h1/h o*m'e \$(id) \\ é ? [a] ~ #x ;&| \"d\" %s -i/jdk"
hroot h1 "# ACHATES_BUILD_JAVA_HOME=$odd"; hjava "$odd" "$tmp/h1.log"
hrun h1 -h extract 'a b' '' '*' '$HOME' é -- @x k=v
want="$(printf 'JAVA_HOME=%s\nLANG=C.UTF-8\nTZ=UTC\n[-classpath]\n[%s]\n[achates.cli.Main]\n[-h]\n[extract]\n[a b]\n[]\n[*]\n[$HOME]\n[é]\n[--]\n[@x]\n[k=v]' \
  "$odd" "$(readlink -f "$tmp/h1")/frontend/cli/build/install/achates/lib/*")"
if [ "$code" = 0 ] && [ -f "$tmp/h1.log" ] && [ "$(cat "$tmp/h1.log")" = "$want" ] && [ ! -e "$tmp/h1/started" ] && [ ! -s "$tmp/h1.err" ]; then
  ok "H1 a recorded home and arguments of unusual characters: that home's java, the three variables, the arguments word for word"
else
  bad "H1 a recorded home and arguments of unusual characters (exit $code): $(head -1 "$tmp/h1.err" | cut -c1-160) / $( [ -f "$tmp/h1.log" ] && diff <(printf '%s\n' "$want") "$tmp/h1.log" | head -4 | tr '\n' ' ' | cut -c1-300 || echo 'no java started')"
fi

eq="$tmp/h2/a=b/jdk"
hroot h2 "# ACHATES_BUILD_JAVA_HOME=$eq"; hjava "$eq" "$tmp/h2.log"
hrun h2 extract x
if [ ! -e "$tmp/h2/started" ] && [ ! -s "$tmp/h2.out" ] \
    && { { [ "$code" != 0 ] && [ ! -e "$tmp/h2.log" ]; } \
         || { [ -f "$tmp/h2.log" ] && [ "$(head -3 "$tmp/h2.log")" = "$(printf 'JAVA_HOME=%s\nLANG=C.UTF-8\nTZ=UTC' "$eq")" ]; }; }; then
  ok "H2 a recorded home holding =: nothing starts outside the three variables (exit $code, $( [ -e "$tmp/h2.log" ] && echo 'that java started' || echo 'nothing started'))"
else
  bad "H2 a recorded home holding = (exit $code): $(head -1 "$tmp/h2.err" | cut -c1-160) / $(head -3 "$tmp/h2.log" 2> /dev/null | cut -d= -f1 | tr '\n' ' ')"
fi

good="$tmp/h3home"; hjava "$good" "$tmp/h3.log"
mkdir -p "$tmp/h3noexec/bin"; : > "$tmp/h3noexec/bin/java"
h3why=""
refused() {   # refused <name> <words of the message> <line>...: exit 2, the launcher's message, nothing started
  local name="$1" words="$2"; shift 2
  hroot "$name" "$@"
  mkdir -p "$tmp/$name/jdk/bin"; cp "$good/bin/java" "$tmp/$name/jdk/bin/java"   # what a relative home would name
  hrun "$name" extract x
  if [ "$code" != 2 ] || [ -e "$tmp/h3.log" ] || [ -e "$tmp/$name/started" ] || [ -s "$tmp/$name.out" ] \
      || ! grep -q "^achates: .*$words" "$tmp/$name.err"; then
    h3why="$h3why $name (exit $code: $(head -1 "$tmp/$name.err" | cut -c1-100));"
  fi
}
refused h3a 'has 0 recorded JDK homes'
refused h3b 'has 2 recorded JDK homes' "# ACHATES_BUILD_JAVA_HOME=$good" "# ACHATES_BUILD_JAVA_HOME=$good"
refused h3c 'has 0 recorded JDK homes' "#ACHATES_BUILD_JAVA_HOME=$good" " # ACHATES_BUILD_JAVA_HOME=$good" "# ACHATES_BUILD_JAVA_HOME $good"
refused h3d 'invalid JDK home' "# ACHATES_BUILD_JAVA_HOME="
refused h3e 'invalid JDK home' "# ACHATES_BUILD_JAVA_HOME=jdk"
refused h3f 'java is not executable' "# ACHATES_BUILD_JAVA_HOME=$tmp/h3noexec"
if [ -z "$h3why" ]; then ok "H3 the refusals (no record, two, near forms, an empty home, a relative home, no executable java): exit 2, nothing started"
else bad "H3 the refusals:$h3why"; fi

if [ "$deep" = 1 ]; then
  # D: a copy of the checkout's build (no build output, no install), and a copy of the pinned JDK in another directory whose
  # bin/java writes its arguments to a log and runs the real one.
  world="$tmp/world"; jdk="$tmp/jdk"; log="$tmp/jdk.log"
  mkdir -p "$world" "$jdk"
  tar -C "$root" --exclude=build --exclude=.gradle --exclude=.gradle-user -cf - bin gradlew gradle build-logic frontend generator mutation \
      build.gradle.kts settings.gradle.kts gradle.properties versions.toml scripts | tar -x -C "$world"
  cp -a "$pinned/." "$jdk/"
  chmod u+w "$jdk/bin"; mv "$jdk/bin/java" "$jdk/bin/java.real"
  printf '#!/bin/sh\nprintf "%%s\\n" "$*" >> "%s"\nexec "%s/bin/java.real" "$@"\n' "$log" "$jdk" > "$jdk/bin/java"; chmod +x "$jdk/bin/java"
  : > "$log"
  # The caller of a build: Gradle's own places as this session names them, no daemon left behind, nothing else.
  gradle=(PATH=/usr/bin:/bin HOME="${HOME:-$tmp/home}" GRADLE_OPTS=-Dorg.gradle.daemon=false)
  for v in GRADLE_USER_HOME ACHATES_GRADLE_SHARED_HOME GRADLE_RO_DEP_CACHE ACHATES_IN_CONTAINER ACHATES_GRADLE_SHARED; do
    [ -z "${!v:-}" ] || gradle+=("$v=${!v}")
  done
  case "${GRADLE_USER_HOME:-}" in "$root/.gradle-user") gradle+=("GRADLE_USER_HOME=${ACHATES_GRADLE_SHARED_HOME:-$HOME/.gradle}") ;; esac
  d() {   # d <name> <JAVA_HOME>: `extract` through the copy's launcher, which rebuilds when its install is stale
    cenv=("${gradle[@]}" JAVA_HOME="$2"); cargs=(extract "${plain[@]}"); go "$1" "$world/bin/achates"
  }
  on_callers_jdk() { grep -c 'achates\.cli\.Main .*extract' "$log" || true; }
  golden_or_none() { [ ! -f "$tmp/$1.json" ] || cmp -s "$golden" "$tmp/$1.json"; }

  # D1 is judged only when the run got as far as the tool or said why not in words about the caller's JDK: the tool started
  # on that JDK (the log), or stderr names that JDK, or the run wrote a document. A build of the copy that ends for another
  # reason (a Gradle failure of the host's) judges nothing and would let D2 to D4 pass for no reason: it is run once more,
  # and fails D1 when it ends so again.
  judged() {
    grep -q 'achates\.cli\.Main' "$log" || grep -qF "$jdk" "$tmp/$1.err" || { [ "$code" = 0 ] && [ -f "$tmp/$1.json" ]; }
  }
  first=d1
  d d1 "$jdk"
  if ! judged d1; then
    echo "note D1: the copy's build ended for a reason of its own, once more: $(grep -v '^$' "$tmp/d1.err" | sed -n 2,4p | tr '\n' ' ' | cut -c1-400)"
    first=d1b
    d d1b "$jdk"
  fi
  if ! judged "$first"; then
    bad "D1 no install, JAVA_HOME names another JDK: the copy's build did not reach the tool (exit $code): $(grep -v '^$' "$tmp/$first.err" | sed -n 2,4p | tr '\n' ' ' | cut -c1-400)"
  elif [ "$(on_callers_jdk)" = 0 ] && golden_or_none "$first"; then
    ok "D1 no install, JAVA_HOME names another JDK: no extract on the caller's JDK (exit $code)"
  else
    bad "D1 no install, JAVA_HOME names another JDK: the caller's JAVA_HOME chose the JVM of extract (exit $code): $(grep -v '^$' "$tmp/$first.err" | tail -1 | cut -c1-200)"
  fi
  before="$(on_callers_jdk)"
  d d2 "$pinned"
  same d2 "D2 then a caller with the pinned JDK's JAVA_HOME"
  touch "$world/frontend/cli/src/main/java/achates/cli/Main.java"
  d d3 "$pinned"
  same d3 "D3 then the install stale and rebuilt on the pinned JDK"
  d d4 "$jdk"
  if [ "$(on_callers_jdk)" = "$before" ]; then same d4 "D4 then the caller of D1, the install current"
  else bad "D4 then the caller of D1, the install current: extract ran on the caller's JDK"; fi

  # D5, D6: a build of the install that the launcher did not start. The install is current and stamped (D4); Gradle is run
  # in the copy itself, from D1's caller. Whatever that build does (it may fail, it may refuse the JDK), the install must
  # not carry the caller's JDK as its record: the launcher finds a stamped install current and rebuilds nothing, so the
  # record would be the JVM of every later extract. D5 is judged only when the build reached the install's tasks (it ended
  # well, or it failed in one of them, or it named the caller's JDK); a build that ends for a reason of the host's is run
  # once more, as D1's is.
  direct() {   # direct <name>: `./gradlew -q :frontend:cli:installDist` in the copy, from D1's caller. Sets code.
    ( cd "$world" && exec env -i "${gradle[@]}" JAVA_HOME="$jdk" ./gradlew -q :frontend:cli:installDist ) > "$tmp/$1.out" 2> "$tmp/$1.err" \
      && code=0 || code=$?
  }
  reached() {
    [ "$code" = 0 ] || grep -qF "$jdk" "$tmp/$1.err" \
      || grep -q "Execution failed for task ':frontend:cli:\(startScripts\|installDist\)'" "$tmp/$1.err"
  }
  built=d5
  direct d5
  if ! reached d5; then
    echo "note D5: the copy's build ended for a reason of its own, once more: $(grep -v '^$' "$tmp/d5.err" | sed -n 2,4p | tr '\n' ' ' | cut -c1-400)"
    built=d5b
    direct d5b
  fi
  recorded="$(grep -cF "# ACHATES_BUILD_JAVA_HOME=$jdk" "$world/frontend/cli/build/install/achates/bin/achates" 2> /dev/null || true)"
  if ! reached "$built"; then
    bad "D5 then Gradle itself on the caller's JDK, the install current: the build did not reach the install's tasks (exit $code): $(grep -v '^$' "$tmp/$built.err" | sed -n 2,4p | tr '\n' ' ' | cut -c1-400)"
  elif [ "${recorded:-0}" = 0 ]; then
    ok "D5 then Gradle itself on the caller's JDK, the install current: the install does not record that JDK (the build's exit $code)"
  else
    bad "D5 then Gradle itself on the caller's JDK, the install current: the stamped install records the caller's JDK (the build's exit $code)"
  fi
  before="$(on_callers_jdk)"
  d d6 "$pinned"
  if [ "$(on_callers_jdk)" = "$before" ]; then same d6 "D6 then a caller with the pinned JDK's JAVA_HOME"
  else bad "D6 then a caller with the pinned JDK's JAVA_HOME: extract ran on the JDK of the build before it (exit $code): $(grep -v '^$' "$tmp/d6.err" | tail -1 | cut -c1-200)"; fi

  # D7 to D9: the launcher's own rebuild over a stamped install (round 2, F4, instance (c)). D7: after the build of D5,
  # which may have failed, a rebuild on the pinned JDK gives the install its record again. D8: the install stale, D1's
  # caller: the launcher's build may fail, and no extract may start on the caller's JDK. D9: a start with
  # ACHATES_NO_REBUILD=1 uses the install as D8 left it; it must not find the caller's JDK recorded there. D8 is judged
  # as D5 is (only when its build reached the install's tasks), and run once more otherwise.
  touch "$world/frontend/cli/src/main/java/achates/cli/Main.java"
  d d7 "$pinned"
  same d7 "D7 then the install stale and rebuilt on the pinned JDK, after the build of D5"
  touch "$world/frontend/cli/src/main/java/achates/cli/Main.java"
  before="$(on_callers_jdk)"
  tried=d8
  d d8 "$jdk"
  if ! reached d8; then
    echo "note D8: the copy's build ended for a reason of its own, once more: $(grep -v '^$' "$tmp/d8.err" | sed -n 2,4p | tr '\n' ' ' | cut -c1-400)"
    tried=d8b
    d d8b "$jdk"
  fi
  if ! reached "$tried"; then
    bad "D8 then the install stale and D1's caller: the build did not reach the install's tasks (exit $code): $(grep -v '^$' "$tmp/$tried.err" | sed -n 2,4p | tr '\n' ' ' | cut -c1-400)"
  elif [ "$(on_callers_jdk)" = "$before" ] && golden_or_none "$tried"; then
    ok "D8 then the install stale and D1's caller: no extract on the caller's JDK (exit $code)"
  else
    bad "D8 then the install stale and D1's caller: the caller's JAVA_HOME chose the JVM of extract (exit $code): $(grep -v '^$' "$tmp/$tried.err" | tail -1 | cut -c1-200)"
  fi
  before="$(on_callers_jdk)"
  cenv=("${gradle[@]}" JAVA_HOME="$pinned" ACHATES_NO_REBUILD=1); cargs=(extract "${plain[@]}"); go d9 "$world/bin/achates"
  if [ "$(on_callers_jdk)" = "$before" ]; then same d9 "D9 then a caller with ACHATES_NO_REBUILD=1: the install as D8's build left it"
  else bad "D9 then a caller with ACHATES_NO_REBUILD=1: extract ran on the JDK of the build that failed (exit $code): $(grep -v '^$' "$tmp/d9.err" | tail -1 | cut -c1-200)"; fi
fi

if [ "$fail" = 0 ]; then echo "PASS M12-T2d: $checks checks"; else echo "FAILED M12-T2d ($checks checks)"; fi
exit "$fail"
