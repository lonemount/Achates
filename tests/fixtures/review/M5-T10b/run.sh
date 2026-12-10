#!/usr/bin/env bash
# Reviewer checks for M5-T10b, the reducer (scripts/review-reads.sh, scripts/review-loaded.sh, scripts/review-loaded-run.sh,
# scripts/ReviewInstall.java, scripts/gate.sh; builder, untrusted; the task's text is `git show M5-T7d:plan/M5-tasks.md`, section
# M5-T10b). The verdict is docs/reviews/M5-T10b.md; README.md says what each check reads. Usage:
#   tests/fixtures/review/M5-T10b/run.sh [<repo root>]     (default: the current directory)
# Exit 0 when all pass. Each check plants a repository of its own (tools/plant.sh: the root's scripts/ and bin/achates, a three-jar
# install built from the reviewer's sources, a set, a memo store of its own) and drives the reducer's functions as the gate, deep and
# the proof call them:
#   1. F1 (tools/r6.sh): R6 compares the cut whose pass the gate keeps, under the gate's settings, as `make deep` runs it, and in
#      `gate.sh --prove-reads`.
#   2. F2 (tools/utf8.sh): a set whose JVM loads a class named with a lone surrogate passes as `cli loaded` (its trace is collected).
#   3. F3 (tools/source.sh, round 2): sets whose JVM logs a class named `achates.cli.T source: file:x`, or a class from the URL
#      `file:<dir>/a b/` (a space, unescaped), pass as `cli loaded` (their traces are collected); round 3: a set whose JVM logs 13
#      unusable code-source URLs passes, and its stored traces are exactly the install classes it loaded.
#   4. F3 by class (tools/collect.sh, round 3): ReviewInstall.collect on planted logs (every rejected source form, unusable names and
#      sources that spell the install's jars, 3000 seeded random lines): nothing thrown, no valid record lost.
#   5. F4 (tools/limit.sh, the port to main): main's supervisor (M5-cpubudget-f1) prints the table at a wall-clock limit and with no
#      verdict, with a row for each step that ended unreported; a `cli loaded` set that ended before review_end must have its row and
#      the total line, as an ordinary set does (the control), with the gate's own review_begin, q_run and bg_wait (tools/tier5.sh);
#      at every end its row has no cap columns and the control's has the review cap's three (the repair's review, d631ef03).
# About 40 CPU s, 70 to 200 s of wall (about forty short JVMs, and a 40 s limit waited for). Needs bash 5, git, java, javac and jar (the pinned JDK 21).
set -u
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
root="$(cd "${1:-.}" && pwd)"
fails=0
echo "== 1. F1: R6 compares the cut the gate keeps (deep, --prove-reads)"
bash "$here/tools/r6.sh" "$root" || fails=$((fails + 1))
echo "== 2. F2: a passing run whose class-loading log is not UTF-8"
bash "$here/tools/utf8.sh" "$root" || fails=$((fails + 1))
echo "== 3. F3: a passing run whose class-loading log holds a source that is not a file URI"
bash "$here/tools/source.sh" "$root" || fails=$((fails + 1))
echo "== 4. F3 by class: no line a JVM can log makes collect throw or drop a valid record"
bash "$here/tools/collect.sh" "$root" || fails=$((fails + 1))
echo "== 5. F4 (the port to main): the table at an abnormal end holds a cli loaded set that ended unreported"
bash "$here/tools/limit.sh" "$root" || fails=$((fails + 1))
if [ "$fails" = 0 ]; then echo "M5-T10b review fixtures: all ok"; exit 0; fi
echo "M5-T10b review fixtures: FAILED ($fails of 5)" >&2
exit 1
