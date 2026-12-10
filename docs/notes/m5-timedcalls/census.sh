#!/usr/bin/env bash
# The census of decision "M5-timedcalls": every site in the files the tiers run where code can end, fail or judge work by
# elapsed time. Run from the repository root: `bash docs/notes/m5-timedcalls/census.sh > census.txt`. Read-only.
#
# Files: the tracked files that a tier (t0, the gate, deep) compiles, runs or reads as a program: the Gradle modules and
# their tests, the generator, the mutation runner, the scripts, the build logic and Gradle's settings, the Lean packages,
# the conformance runner, the CLI launcher, the Makefile, and the programs of the review sets (the gate runs every
# tests/fixtures/review/*/run.sh). Not: ops/ (the operator's, on the host), containers/ (the person's trial), demo/, docs/
# (code quoted in notes), and the fixtures under test (tests/fixtures/{java,kotlin,public}: programs that are the subject).
#
# Forms: every primitive through which code in these languages waits with a limit, measures a duration, or reads a clock.
#   java/kotlin  a timed Process.waitFor, Thread.join, BlockingQueue.poll, latch/condition await, Future.get with a unit,
#                awaitTermination, orTimeout, completeOnTimeout, tryAcquire with a unit, parkNanos/parkUntil, Object.wait
#                with a count, a scheduler or Timer, JUnit's @Timeout and assertTimeout*, and every clock read
#                (System.nanoTime, System.currentTimeMillis, Instant.now, Clock.system*, ThreadMXBean CPU readings)
#   bash/sh      the timeout command, read -t, $SECONDS, EPOCHREALTIME, date +%s, and a sleep on a line that also kills
#   python       a timeout= argument, signal.alarm, time.time/monotonic/perf_counter
#   lean         IO.monoMsNow, IO.monoNanosNow, IO.sleep, maxHeartbeats
#   gradle       a timeout or Duration in a build file or a properties file
# A form that matches only the word (a string, a comment, a record field, Outcome.Timeout) is listed too: the note
# classifies each line, so that nothing is left out by a pattern that is too narrow.
set -u
cd "$(git rev-parse --show-toplevel)" || exit 2

files() {
  git ls-files -- 'frontend/*' 'generator/*' 'mutation/*' 'scripts/*' 'build-logic/*' 'lean/*' 'conformance/*' 'bin/*' \
      'Makefile' '*.gradle.kts' 'gradle.properties' 'gradle/wrapper/*' 'tests/fixtures/review/*' \
    | grep -v -E '\.(json|case|tsv|txt|md|asm|values|ndjson|exprs|sha256|pyc|patch|diff|tbl|apparmor|jar)$' \
    | grep -v -E '^lean/.*/\.lake/' \
    | while IFS= read -r f; do [ -f "$f" ] && printf '%s\n' "$f"; done
}

JAVA='waitFor\([^)]|\.join\([[:space:]]*[0-9]|\.join\([[:space:]]*[A-Z_]{3,}\)|\.join\([[:space:]]*[a-z][A-Za-z]*(ms|Ms|Millis|millis|Timeout|timeout|Seconds|seconds)\)|\.poll\([^)]+\)|\.await\([^)]+\)|\.get\([^)]*TimeUnit|awaitTermination|orTimeout|completeOnTimeout|tryAcquire\([^)]*TimeUnit|parkNanos|parkUntil|\.wait\([[:space:]]*[0-9A-Za-z]|ScheduledExecutor|\.schedule\(|new Timer\(|@Timeout|assertTimeout|nanoTime\(|currentTimeMillis\(|Instant\.now\(|Clock\.system|CpuTime\(|totalCpuDuration'
SHELL_RE='(^|[^A-Za-z0-9_./-])timeout([[:space:]]|$)|/usr/bin/timeout|read[[:space:]]+(-[a-zA-Z]+[[:space:]]+)*-t[[:space:]]|\$SECONDS|SECONDS=|EPOCHREALTIME|date \+%s|sleep.*kill|kill.*sleep'
PY='timeout[[:space:]]*=|signal\.alarm|time\.(time|monotonic|perf_counter)\('
LEAN='IO\.monoMsNow|IO\.monoNanosNow|IO\.sleep|maxHeartbeats'
GRADLE='[Tt]imeout|Duration'

files | while IFS= read -r f; do
  case "$f" in
    *.java|*.kt|*.kts) grep -n -H -E "$JAVA" "$f" ;;
    *.sh|Makefile|bin/*) grep -n -H -E "$SHELL_RE" "$f" ;;
    *.py) grep -n -H -E "$PY" "$f" ;;
    *.lean) grep -n -H -E "$LEAN" "$f" ;;
    *.gradle|*.properties|*.toml) grep -n -H -E "$GRADLE" "$f" ;;
  esac
  # a Gradle Kotlin script is also read for its Gradle forms
  case "$f" in *.kts) grep -n -H -E "$GRADLE" "$f" ;; esac
done | sort -t: -k1,1 -k2,2n -u | cut -c1-240

# Part 2, the closure: the helpers among the sites above that take their limit as an argument, and every call of each.
# A helper is found by reading the sites of part 1 (docs/notes/m5-timedcalls.md, section 1.2); its calls carry the constants.
echo "== part 2: calls of the helpers that take a limit"
HELPERS='LeanScratch\.(run|build|attempt)\(|\.serve(OnStack|Raw)?\(|scratch\.list\(|BatchProcess\.run\(|\.request\("|PREPARE_TIMEOUT_MS|DEFAULT_TIMEOUT_MS|runner\(\)\.run\(|runner\.run\(|new JvmRunner\(|names = "--(timeout|timeout-ms|startup-timeout)"|timeoutMillis = |new Harness\.Config\(|new Diff\.Config\(|DiffUnits\.config\(|[^A-Za-z]run\((root|dir|tree|lean|cwd)[^)]*, (Map\.of\(\)|env|Map\.of\("ACHATES_NO_REBUILD", "1"\)), [0-9]+\)|run_bounded [0-9]|now_us\)" - start|-lt [0-9]{6,}|-ge [0-9]{6,}|CPU_BUDGET_NANOS|WALL_BACKSTOP_MILLIS|timeoutSeconds\)|TIMEOUT_MS'
{
  files | grep -E '\.(java|kt|sh)$' | while IFS= read -r f; do grep -n -H -E "$HELPERS" "$f"; done
  # a file that defines its own run(..., int timeoutSeconds): every call of it that ends with a constant of seconds
  files | grep -E '\.java$' | while IFS= read -r f; do
    grep -q -E 'run\([^)]*int timeoutSeconds\)' "$f" && grep -n -H -E '(^|[^A-Za-z.])run\(.*, [0-9]+\)|, [0-9]+\);$' "$f"
  done
} | sort -t: -k1,1 -k2,2n -u | cut -c1-240
