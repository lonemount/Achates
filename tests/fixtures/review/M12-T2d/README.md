# Reviewer set: M12-T2d, the launcher sets the launch's environment

Review of `bin/achates` and `frontend/cli/build.gradle.kts` (`docs/reviews/M12-T2d.md`; the task's entry is `plan/M12-tasks.md`,
"M12-T2d").

## The property

Every run of `extract` that `bin/achates` starts runs in an environment that holds exactly `LANG=C.UTF-8`, `TZ=UTC` and
`JAVA_HOME` naming the pinned JDK, whatever environment `bin/achates` is started in, so its document is the golden's bytes from
any caller environment. The JVM is chosen by a rule that reads nothing of the caller's environment. A form that the launcher
cannot tell apart from `extract` as the CLI dispatches it starts in that environment too. Every other command starts as before.

## How it is tested

`run.sh` compiles `tests/fixtures/java/tricky/AlgoPopCount.java` with the pinned `javac` as `achates fixtures build` does and
runs `bin/achates` on its six judged methods from callers of its own choosing. Each run names its document `doc.json` in a
directory of its own; `doc.json` is a FIFO, so the tool's JVM waits at it while the set reads `/proc/<pid>/environ` of that JVM
(the launcher's `exec` chain keeps one pid), then the set reads the document. A run "is the control's" when the JVM's environment
is exactly the three variables (`JAVA_HOME` the real path of this session's JDK), the exit status is 0, the document is the
bytes of `tests/fixtures/expected/ir/javac/java/tricky/AlgoPopCount.ir.json`, and stdout and stderr are the control's bytes (a
`setlocale` warning of the launcher's own shell, for a locale that the system does not have, is left out of the comparison).

| Checks | The caller, or the form | Expected |
|---|---|---|
| E0 | the control: `PATH=/usr/bin:/bin` (no `java` on it), `HOME`, no `LANG`, `TZ` or `JAVA_HOME` | the three variables, exit 0, the golden's bytes |
| E1 | no environment at all (no `PATH`) | the control's run |
| E2 | the session's own environment | the control's run |
| E3, E4, E5 | `LC_ALL=C`, `LC_ALL=C.utf8`, `LANG=C` (round 1's plants: `promise-m12-second.md` F9, `promise-m12.md` O1, on `M12-T7`) | the control's run |
| E6 | locales of other languages in `LANG`, `LC_ALL`, `LANGUAGE`, `LC_CTYPE`, `LC_MESSAGES` | the control's run |
| E7, E8 | `TZ=Asia/Kathmandu`; a `TZ` of no zone | the control's run |
| E9 | `_JAVA_LAUNCHER_DEBUG=1` (the java launcher's trace on stdout) | the control's run |
| E10 | `LC_ALL=C` and a class path directory named outside ASCII | the control's run |
| E11 | `CLASSPATH`, `LD_LIBRARY_PATH` | the control's run |
| E12 | everything at once, with `JAVA_HOME` and a `PATH` whose `java` exits 97, the five option variables each with an option that changes or stops a JVM, `ACHATES_CACHE`, `TMPDIR`, `NO_COLOR`, `COLUMNS`, `TERM` | the control's run |
| E13 | `extract @<file>` (an argument file after the command word) under `JAVA_TOOL_OPTIONS` | the control's run |
| E14 | `-V -h extract` under a `JDK_JAVA_OPTIONS` that stops a JVM | the three variables, exit 0, the usage, nothing on stderr |
| R1 | `bin/achates @<file>`, the file holding `extract` and its arguments, under `LC_ALL=C` and `JAVA_TOOL_OPTIONS` | the control's run |
| R2 | `bin/achates @<empty file> extract ...` | the control's run |
| N1 | `--version` under `JAVA_TOOL_OPTIONS` | exit 0, the version, the JVM picked the variable up (another command starts as before) |
| N2 | `-- extract ...` under `JAVA_TOOL_OPTIONS` | exit 2, no document (not `extract` to the CLI), the JVM picked the variable up |
| H1 | a planted install (a scratch root holding this `bin/achates`; the install's start script a stub with the record) whose recorded home's path holds a space, `*`, a quote, `$(id)`, a backslash, a letter outside ASCII and more; the arguments hold an empty word, `*`, `$HOME`, `k=v`; a polluted caller | that home's `bin/java` (a stub) starts in exactly the three variables, the arguments word for word; the start script is not started |
| H2 | the same with a recorded home whose path holds `=` (`env` reads the java's path as an assignment: the review's O7) | nothing starts outside the three variables (today nothing starts: exit 127) |
| H3 | the launcher's refusals: no record, two records, three lines near the record's form, an empty home, a relative home, a `bin/java` that is not executable | exit 2 with the launcher's message, nothing started |
| D1 (`--deep`) | a copy of the build with no install; the caller's `JAVA_HOME` names a copy of the JDK whose `bin/java` logs its arguments | no `extract` on the caller's JDK; a document, if any, is the golden's |
| D2 (`--deep`) | then a caller with the pinned JDK's `JAVA_HOME` | the control's run |
| D3 (`--deep`) | then a source file touched and the same caller (the rebuild runs on the pinned JDK) | the control's run |
| D4 (`--deep`) | then D1's caller again, the install current | the control's run, no `extract` on the caller's JDK |
| D5 (`--deep`) | then, the install current and stamped, `./gradlew -q :frontend:cli:installDist` run in the copy itself from D1's caller (a build that the launcher did not start) | whatever that build does, the install does not record the caller's JDK |
| D6 (`--deep`) | then a caller with the pinned JDK's `JAVA_HOME` (the launcher rebuilds only a stale install) | the control's run, no `extract` on the caller's JDK |
| D7 (`--deep`) | then a source file touched and the same caller (the rebuild after D5's build) | the control's run |
| D8 (`--deep`) | then a source file touched and D1's caller (the launcher's own rebuild, over a stamped install) | no `extract` on the caller's JDK; a document, if any, is the golden's |
| D9 (`--deep`) | then a caller with the pinned JDK's `JAVA_HOME` and `ACHATES_NO_REBUILD=1` (the install as D8's build left it) | the control's run, no `extract` on the caller's JDK |

`--deep` builds the copy with its own Gradle runs (no daemon left; about 100 CPU seconds and 1.6 GB of scratch under `build/`,
removed at exit), so D1 to D9 are not in the gate's run. D1 is judged only when its run reached the tool, named the caller's
JDK on stderr or wrote a document; a build of the copy that ends for a reason of its own (seen once in five runs at round 1,
a Gradle configuration-cache error on a loaded host; at round 2 once in three runs, `NoSuchMethodException: ...
MethodHandle.linkToStatic` in the build's compiler, the daemon's code cache) is run once more, and fails D1 when it ends so
again. D5 and D8 are judged the same way: only when the build ended well, failed in `startScripts` or
`installDist`, or named the caller's JDK.

## At round 1 (branch `M12-T2d`, `18052c92a`)

19 checks, 23 with `--deep`. **R1, R2** fail (F1: an argument file before the command word reaches the start script, so the
caller's environment reaches `extract`), **D1, D2, D4** fail (F2: a rebuild that the launcher starts records the caller's JDK as
the JVM of every later `extract`) and **D3** fails (F3: the record is read when the build is configured, and the configuration
cache gives the first value to every later build). The rest pass. With `main`'s launcher in place of the branch's (a scratch
root holding `git show main:bin/achates` and links to the install and to `tests`) every E check fails by name and N1, N2 pass.
With the review's repairs applied to a copy of the build, all 23 pass.

## At round 2 (branch `M12-T2d`, `318b60060`)

25 checks with `--deep` (D5, D6 new), 19 in the gate's run. The 23 of round 1 pass: F1 to F3 are repaired. **D5, D6** fail
(F4, a gap of round 1's own repair): `installDist` copies the start script into the install before its closing check runs, so a
Gradle build on another JDK that the launcher did not start fails, as it should, but leaves its record in an install that
is already stamped; the launcher finds that install current, and every later `extract` starts on the refused JDK
(`JDK_IMAGE_MISMATCH` or `JDK_IMAGE_WRITABLE`, exit 2, from a caller whose environment is in order). With the round's
repair applied to a copy of the build (the check moved into `startScripts`, before the record is written), all 25 pass.

## At round 3 (branch `M12-T2d`, `ceec0e44d`)

31 checks with `--deep`, 22 in the gate's run; all pass: F4 is repaired (D5, D6). New in this round, none failing on the
branch: **H1 to H3** (the launcher's reading of the record, on a planted install: unusual characters in the home and in the
arguments, a home holding `=`, the six refusals) and **D7 to D9** (round 2's instance (c) of F4, which round 2 tried by
hand: the launcher's own rebuild failing over a stamped install, then a start with `ACHATES_NO_REBUILD=1`). Power: with
`main`'s launcher H1 to H3 fail by name (it starts the start script); on a copy of the build with round 2's
`frontend/cli/build.gradle.kts` (`318b60060`) D5, D6 and D9 fail and D7, D8 pass. H2 pins what holds today for a home with
`=` (no start outside the three variables) and stays true if such a home is later served or refused in words (O7).

## Files

| File | What |
|---|---|
| `run.sh` | the driver: `run.sh [--deep] [<repo root>]`, exit 0 when every check passes |
| `reads` | what the set reads: the CLI, the fixture, its golden IR; for `--deep` the build's sources |

No file here carries the `// achates-fixture` marker: the judged program is the test writer's `AlgoPopCount`.
