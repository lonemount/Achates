#!/usr/bin/env bash
# The thirtieth note's probe (architect, 2026-10-16): Б2 (a)'s strict first line against the protected stand-ins
# KRuleCases `sha` (ш0's equal empty stderr; the changed-stderr case) and CodeCacheCases `ch` (ч17; and ч22, which
# shares ч17's A side). Each variant copies the checkout's mutation/ sources, applies variants.py's knobs, compiles
# as MutationKDriverTest does and runs the two kinds as it does. A run's own scratch is beneath /var/tmp (K0 requires it).
#   bash docs/notes/m5-mutdeep-f2-n30/probe.sh > docs/notes/m5-mutdeep-f2-n30/probe.out     (from the checkout; about a minute)
set -u
co=$(pwd -P); here=$co/docs/notes/m5-mutdeep-f2-n30
W=$(mktemp -d /var/tmp/n30-b2a.XXXXXXXX)
JAVA=/opt/java/openjdk/bin
names="CodeCacheCases CodeCacheReading GradleReading CompareTestReads KRuleCases KPass MutationAcceptance KSteps KPlants K5 K0 K0Cases KLines RunCatalog GateListing FixtureSelection CliModel StoreWalk KRows KReads KStores NativeDomain NativeTrace TraceRecord TraceKinds"
variant() {
    local id=$1; shift
    local src=$W/$id/src cls=$W/$id/classes empty=$W/$id/empty
    mkdir -p "$src" "$cls" "$empty"
    for n in $names; do cp "$co/mutation/$n.java" "$src/"; done
    python3 "$here/variants.py" "$src" "$@" || { echo "$id: variant not applied"; return; }
    local files=(); for n in $names; do files+=("$src/$n.java"); done
    (cd "$W/$id" && "$JAVA/javac" --release 21 --enable-preview -Xlint:-preview -nowarn --class-path "$empty" --source-path "$empty" -d "$cls" "${files[@]}" 2>"$W/$id/javac.err") \
        || { echo "$id: compile failed"; sed -n 1,5p "$W/$id/javac.err"; return; }
    for kind in sha ch; do
        local root; root=$(mktemp -d "/var/tmp/n30-b2a-$id-$kind.XXXXXXXX")
        (cd "$root" && "$JAVA/java" --enable-preview --enable-native-access=ALL-UNNAMED -XX:-UsePerfData --class-path "$cls" \
            KRuleCases "$co" "$root" "$cls" "$kind" >"$W/$id/$kind.out" 2>"$W/$id/$kind.err")
        local exit=$?
        printf '%s\t%s\texit %s\t%s\n' "$id [$*]" "$kind" "$exit" \
            "$( { grep -E ': PASS$' "$W/$id/$kind.out" || true; grep -E '^STOP' "$W/$id/$kind.err" || true; } | tail -n 1 | sed -E 's#/var/tmp/[^ ]*#<p>#g')"
        # The causes CodeCacheReading wrapped on the coverage stand-ins (ч17, ч22): which check made each failure.
        if [ "$kind" = ch ]; then
            awk -F'\t' '$1=="probe-wrapped" && ($3 ~ /domain helper/ || $3 ~ /765 of 765/ || $3 ~ /extra/) {print "    wrapped: " $3}' "$W/$id/$kind.out" \
                | sed -E 's#/var/tmp/[^ ]*#<p>#g' | sort | uniq -c
        fi
    done
}
variant v0
variant v1 proto
variant v1b proto setup17
variant v2 proto setup
variant p1 proto setup nolater
variant p2 proto setup ch17extra
variant p3 proto setup ch22unmoved
variant p4 proto setup stderrequal
variant v3 setup
echo "scratch: $W"
