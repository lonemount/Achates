#!/usr/bin/env bash
# The thirty-first note's probe (architect, 2026-10-17): K5's planted lines, a unit row beside its detail rows.
# Compiles the head's mutation/ classes as MutationKDriverTest does, with N31Probe.java beside them, and runs it on
# copies of the kept records (docs/notes/m5-mutdeep-f2-domain-data): part 1, every kept K5 line read by the head's
# K5.unplantedFailure, by the note's accounting and by N55's failingPlantLimit; part 2, planted copies of K5a's kept
# lines 1 and 2 (b23) and of the method-form stand-in; part 3, Б2's other readers on every kept full K (d) record.
# Its scratch is beneath /var/tmp (K0 requires it). Nothing in the checkout is written.
#   bash docs/notes/m5-mutdeep-f2-n31/probe.sh > docs/notes/m5-mutdeep-f2-n31/probe.out     (from the checkout; under a minute)
set -u
co=$(pwd -P); here=$co/docs/notes/m5-mutdeep-f2-n31
W=$(mktemp -d /var/tmp/n31-k5.XXXXXXXX)
JAVA=/opt/java/openjdk/bin
names="B2Cases CodeCacheCases CodeCacheReading GradleReading CompareTestReads KRuleCases KPass MutationAcceptance KSteps KPlants K5 K0 K0Cases KLines RunCatalog GateListing FixtureSelection CliModel StoreWalk KRows KReads KStores NativeDomain NativeTrace TraceRecord TraceKinds"
mkdir -p "$W/classes" "$W/empty" "$W/run"
files=(); for n in $names; do files+=("$co/mutation/$n.java"); done
"$JAVA/javac" --release 21 --enable-preview -Xlint:-preview -nowarn --class-path "$W/empty" --source-path "$W/empty" -d "$W/classes" \
    "${files[@]}" "$here/N31Probe.java" 2>"$W/javac.err" || { echo "compile failed"; sed -n 1,10p "$W/javac.err"; exit 2; }
echo "head: $(git -C "$co" rev-parse --short HEAD)"
(cd "$W/run" && "$JAVA/java" -Dstdout.encoding=UTF-8 --enable-preview --enable-native-access=ALL-UNNAMED -XX:-UsePerfData --class-path "$W/classes" \
    N31Probe "$co" "$W/run" "$W/classes" "${1:-all}")
echo "exit: $?"
echo "scratch: <scratch>"
