#!/usr/bin/env bash
set -euo pipefail
methods=(
  BatchProcessTest.fourSeparatedFailuresStopAtTheFourthFailureAndLeaveSixRowsNotRun
  BatchProcessTest.everyLineGetsItsAnswerInOrder
  BatchProcessTest.aRowWithNoAnswerInTimeIsATimeoutAndTheRestRunInAFreshProcess
  BatchProcessTest.aProcessThatDiesOnARowGetsACrashForIt
  BatchProcessTest.aBatchGivesUpAfterTheFailuresItAllows
  BatchProcessTest.threeFailuresThenPassesRunEveryRow
  BatchProcessTest.oneRowHasAnOutcomeAndNoUnrunSuffix
  BatchProcessTest.theUncappedRunContinuesAfterFourFailures
  BatchProcessTest.theFourthFailureOnTheLastRowStillRecordsTheCapStop
  HarnessTest.cappedBatchesKeepUnrunRowsApartOnEitherSide
  HarnessTest.aModelThatDoesNotAnswerInTimeIsNeverAPass
)
for method in "${methods[@]}"; do
  for round in 1 2 3; do
    printf 'round=%s method=%s load=%s\n' "$round" "$method" "$(< /proc/loadavg)"
    TIMEFORMAT='wall=%R user=%U sys=%S'
    time ./gradlew -q -Pachates.t0=true :frontend:conformance:test --rerun --tests "achates.conformance.$method"
    report="frontend/conformance/build/test-results/test/TEST-achates.conformance.${method%%.*}.xml"
    grep '<testsuite ' "$report"
    grep -q 'tests="1" skipped="0" failures="0" errors="0"' "$report"
  done
done
