#!/usr/bin/env bash
# Reviewer fixtures for M4-T15a (objects in achates-value/0.1: frontend/value, docs/value-format.md sections 2, 5, 6 and 9; the trusted
# change is commit b1a38404, three default branches in frontend/emit/src/test/java/achates/emit/ArrayHarness.java). Usage, from anywhere:
#   tests/fixtures/review/M4-T15a/run.sh [--deep | --plants] [<repo root>]     (default: the current directory)
# Exit 0 when all pass. The gate runs it without a flag (scripts/gate.sh, review_fixtures; `cli loaded`: in its world, M5-T10b). Needs
# javac, java, python3 and the CLI's install (its ir and value jars). README.md says what each check is for
# and what the review found. Since M5-T10b the harness is compiled here from frontend/emit's test sources against the install's jars
# (the same sources Gradle compiles; no Gradle output of a module is read).
#
#   1. pins: the harness on every type it had before (six primitives, arrays of 1 to 30 dimensions): javaClass, valueType, toJava with the
#      runtime classes, fromJava back, the rows it makes and 352 real JVM calls through jvmMethod and jvm. expected/pins.txt is the output
#      on the base of the branch (24323088, before the default branches and the codec); the branch must print the same bytes.
#   2. loud: on the object types and data the codec gained, every way into the harness throws an AssertionError, never gives a value.
#   3. probes: probes.jsonl, hand-written cases with the verdict the text gives (sections 2, 5, 9), through the product codec.
#   4. random: tools/codec2.py, a second reading of sections 2, 5 and 9 written from the text, against the product codec on seeded class
#      tables and lines (codable or not per class; OK with the canonical line, or the error id, per line).
#   5. depth: the codec's writer throws exactly where its reader says syntax (section 9), for chains of objects in args, ok and post;
#      the depths are pinned in expected/depth.txt (a chain of 30 objects in an argument fits, 31 does not, as section 9 says).
#   6. vectors: the second reading passes the three vector files (a check of the reading: if it fails, the reading or a vector moved).
# --deep: check 4 at five seeds of 2,000 tables (400,000 lines; about 40 CPU s). --plants: the power of the checks (README.md, "Plants").
set -u
mode=gate
case "${1:-}" in --deep) mode=deep; shift ;; --plants) mode=plants; shift ;; esac
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
root="$(cd "${1:-.}" && pwd)"
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT
# M5-T10b (R3): the JVMs this set starts write the gate's class-loading log as well, the trace that cuts its install (`cli loaded`):
# a `java` first on PATH that adds JAVA_OPTS' -Xlog:class+load option and no other.
mkdir -p "$tmp/jvm" && printf '#!/bin/sh\nlog=""; for o in ${JAVA_OPTS:-}; do case "$o" in -Xlog:class+load*) log="$log $o" ;; esac; done\nexec "%s" $log "$@"\n' \
  "$(command -v java)" > "$tmp/jvm/java" && chmod +x "$tmp/jvm/java" && PATH="$tmp/jvm:$PATH"
fails=0
fail() { echo "FAIL $1"; fails=$((fails + 1)); }
ok() { echo "ok   $1"; }

for t in java javac python3; do command -v "$t" > /dev/null || { echo "M4-T15a review: FAIL $t is not on PATH" >&2; exit 1; }; done
[ -f "$root/frontend/emit/src/test/java/achates/emit/ArrayHarness.java" ] || { echo "M4-T15a review: FAIL no ArrayHarness.java" >&2; exit 1; }

lib="$root/frontend/cli/build/install/achates/lib"
value="$(ls "$lib"/value-*.jar 2> /dev/null | head -1)"; ir="$(ls "$lib"/ir-*.jar 2> /dev/null | head -1)"
[ -n "$value" ] && [ -n "$ir" ] || { echo "M4-T15a review: FAIL no value or ir jar in the CLI's install ($lib)" >&2; exit 1; }
jvm=(-XX:TieredStopAtLevel=1 -XX:+UseSerialGC -XX:-UsePerfData -XX:ActiveProcessorCount=1)
jc=(); for o in "${jvm[@]}"; do jc+=("-J$o"); done
echo "== compiling ArrayHarness (frontend/emit's test sources) against the install's ir and value jars"
classes="$tmp/emit-test"
javac "${jc[@]}" -nowarn -proc:none -implicit:class -sourcepath "$root/frontend/emit/src/test/java" -cp "$value:$ir" -d "$classes" \
  "$root/frontend/emit/src/test/java/achates/emit/ArrayHarness.java" > "$tmp/javac0.txt" 2>&1 \
  || { cat "$tmp/javac0.txt" >&2; echo "M4-T15a review: FAIL ArrayHarness does not compile against the install" >&2; exit 1; }
cp="$classes:$value:$ir"
javac "${jc[@]}" -cp "$cp" -d "$tmp/tools" "$here/tools/Review15a.java" "$here/tools/Review15aSubjects.java" > "$tmp/javac.txt" 2>&1 \
  || { cat "$tmp/javac.txt" >&2; echo "M4-T15a review: FAIL tools/Review15a.java does not compile" >&2; exit 1; }
javac "${jc[@]}" -cp "$value" -d "$tmp/judge" "$here/tools/CodecJudge.java" > "$tmp/javac2.txt" 2>&1 \
  || { cat "$tmp/javac2.txt" >&2; echo "M4-T15a review: FAIL tools/CodecJudge.java does not compile" >&2; exit 1; }
codec2() { python3 "$here/tools/codec2.py" "$@"; }

# harness <classpath ahead of cp> <mode> <out>: prints the exit code
harness() { java "${jvm[@]}" -cp "$tmp/tools:$1$cp" achates.emit.Review15a "$2" > "$3" 2>&1; echo $?; }
# judge <classes of the codec> <args...>
judge() { local c="$1"; shift; java "${jvm[@]}" -cp "$tmp/judge:$c" CodecJudge "$@"; }

# the random cases of check 4 (made once; the plants reuse them)
mkdir -p "$tmp/gen" "$tmp/probes"
codec2 gen 20261006 300 40 "$tmp/gen" || fail "codec2.py gen"
codec2 probes "$here/probes.jsonl" "$tmp/probes" > "$tmp/probes/reading.txt" || { cat "$tmp/probes/reading.txt"; fail "the second reading differs from the probes' written verdicts"; }

# checks <codec classes> <label>: 3, 4 and 5 against a codec; prints one line per check and the number that failed
checks() {
  local c="$1" label="$2" bad=0
  judge "$c" cases "$tmp/probes/tables.tsv" "$tmp/probes/cases.tsv" > "$tmp/probes/java.txt" 2>&1
  if diff "$tmp/probes/want.txt" "$tmp/probes/java.txt" > "$tmp/probes/diff.txt"; then
    ok "$label probes: $(grep -c '^case' "$tmp/probes/java.txt") lines and $(grep -c '^table' "$tmp/probes/java.txt") classes, the text's verdicts"
  else
    sed -n 's/^> /    codec:   /p; s/^< /    text:    /p' "$tmp/probes/diff.txt" | head -24
    fail "$label probes: $(grep -c '^>' "$tmp/probes/diff.txt") verdicts differ from the text's (above)"; bad=$((bad + 1))
  fi
  judge "$c" cases "$tmp/gen/tables.tsv" "$tmp/gen/cases.tsv" > "$tmp/gen/java.txt" 2>&1
  if diff "$tmp/gen/expected.txt" "$tmp/gen/java.txt" > "$tmp/gen/diff.txt"; then
    ok "$label random (seed 20261006): $(grep -c '^case' "$tmp/gen/java.txt") lines ($(grep -c '^case .* OK' "$tmp/gen/java.txt") read), $(grep -c '^table' "$tmp/gen/java.txt") classes ($(grep -c 'codable$' "$tmp/gen/java.txt") codable): the second reading's verdicts"
  else
    head -6 "$tmp/gen/diff.txt"
    fail "$label random: $(grep -c '^>' "$tmp/gen/diff.txt") verdicts differ from the second reading"; bad=$((bad + 1))
  fi
  judge "$c" depth > "$tmp/depth.txt" 2>&1; local rc=$?
  if [ "$rc" = 0 ] && grep -v '^FAIL' "$tmp/depth.txt" | diff "$here/expected/depth.txt" - > /dev/null; then
    ok "$label depth: the writer throws exactly where the reader says syntax, at the pinned depths ($(wc -l < "$tmp/depth.txt") shapes and places)"
  else
    grep '^FAIL' "$tmp/depth.txt" | head -4 | sed 's/^/    /'; grep -v '^FAIL' "$tmp/depth.txt" | diff "$here/expected/depth.txt" - | head -4 | sed 's/^/    /'
    fail "$label depth (exit $rc)"; bad=$((bad + 1))
  fi
  return $bad
}

if [ "$mode" = plants ]; then
  echo "== plants: each must make a check fail"
  src="$root/frontend/emit/src/test/java/achates/emit/ArrayHarness.java"
  hplant() {   # hplant <name> <check: pins|loud> <count> <old> <new>
    local d="$tmp/plant-$1"; mkdir -p "$d/src" "$d/classes"
    python3 "$here/tools/plant.py" "$src" "$d/src/ArrayHarness.java" "$3" "$4" "$5" || { fail "plant $1 does not apply"; return; }
    javac "${jc[@]}" -cp "$cp" -d "$d/classes" "$d/src/ArrayHarness.java" > "$d/javac.txt" 2>&1 || { cat "$d/javac.txt"; fail "plant $1 does not compile"; return; }
    local rc; rc="$(harness "$d/classes:" "$2" "$d/out.txt")"
    if [ "$2" = pins ]; then
      if [ "$rc" = 0 ] && cmp -s "$here/expected/pins.txt" "$d/out.txt"; then fail "plant $1: the pins did not see it"
      else ok "plant $1: caught by the pins (exit $rc, $(diff "$here/expected/pins.txt" "$d/out.txt" | grep -c '^>') lines differ)"; fi
    else
      if [ "$rc" = 0 ]; then fail "plant $1: the object checks did not see it"
      else ok "plant $1: caught by the object checks ($(grep -c '^FAIL' "$d/out.txt") fail)"; fi
    fi
  }
  hplant H1-javaClass-default-gives-Object loud 1 'default -> throw new AssertionError("not an array harness type: " + t);
        };
    }

    /** The JVM method' 'default -> Object.class;
        };
    }

    /** The JVM method'
  hplant H2-toJava-default-gives-null loud 1 'default -> throw new AssertionError("not an array harness value: " + d);' 'default -> null;'
  hplant H3-fromJava-default-gives-NULL loud 1 'default -> throw new AssertionError("not an array harness type: " + t);
        };
    }

    /**
     * Runs' 'default -> Datum.NULL;
        };
    }

    /**
     * Runs'
  hplant H4-char-as-short pins 1 'case CHAR -> (Object) (char) n.value();' 'case CHAR -> (Object) (short) n.value();'
  hplant H5-fromJava-char-signed pins 1 'case Character c -> new Value.Int(c);' 'case Character c -> new Value.Int((short) c.charValue());'
  vsrc="$root/frontend/value/src/main/java/achates/value"
  cplant() {   # cplant <name> <file> <count> <old> <new>
    local d="$tmp/plant-$1"; mkdir -p "$d/src" "$d/classes"
    cp "$vsrc"/*.java "$d/src/"
    python3 "$here/tools/plant.py" "$vsrc/$2" "$d/src/$2" "$3" "$4" "$5" || { fail "plant $1 does not apply"; return; }
    javac "${jc[@]}" -d "$d/classes" "$d/src"/*.java > "$d/javac.txt" 2>&1 || { cat "$d/javac.txt"; fail "plant $1 does not compile"; return; }
    # in a subshell: the plant's own failures are expected and stay out of the count; only "not caught" counts
    local n; n="$(checks "$d/classes" "  [$1]" | tee "$d/checks.txt" | grep -c '^FAIL')"
    if [ "$n" -gt 0 ]; then ok "plant $1: caught ($(grep '^FAIL' "$d/checks.txt" | sed 's/^FAIL *\[[^]]*\] //; s/:.*//' | paste -sd, -))"
    else fail "plant $1: no check saw it"; fi
  }
  cplant C1-codable-one-pass ClassTable.java 1 '            changed = true;\n            break;' '            break;'
  cplant C2-no-unknown-member ValueCodec.java 1 'if (fields.stream().noneMatch(f -> f.name().equals(k))) {' 'if (false) {'
  cplant C3-writer-one-level-deeper ValueCodec.java 2 'if (depth > Json.MAX_DEPTH) {' 'if (depth > Json.MAX_DEPTH + 1) {'
  cplant C4-kind-class-refused ClassTable.java 1 'Kind.ABSTRACT || c.kind() == Kind.INTERFACE' 'Kind.ABSTRACT || c.kind() == Kind.INTERFACE || c.kind() == Kind.CLASS'
  cplant C5-missing-member-unchecked ValueCodec.java 1 'if (!o.members().containsKey(f.name())) {' 'if (false) {'
  cplant C6-null-prim-field-read ValueCodec.java 1 '    if (type instanceof ValueType.Array array) {' '    if (node instanceof Json.Null) {\n      return Datum.NULL;\n    }\n    if (type instanceof ValueType.Array array) {'
  # round 2: each half of the repair of the finding undone alone (a dot in a signature's class name; in a field's)
  cplant C7-signature-dots-read ValueType.java 1 "if (internalName.indexOf('.') >= 0) {" 'if (false) {'
  cplant C8-field-dots-read ClassTable.java 1 " && base.indexOf('.') < 0) {" ') {'
  echo "M4-T15a review --plants: $fails not caught"
  [ "$fails" = 0 ] && exit 0 || exit 1
fi

echo "== 1. pins: the harness on the types it had, as on the base of the branch"
rc="$(harness "" pins "$tmp/pins.txt")"
if [ "$rc" = 0 ] && cmp -s "$here/expected/pins.txt" "$tmp/pins.txt"; then ok "$(tail -1 "$tmp/pins.txt"): the base's bytes"
else diff "$here/expected/pins.txt" "$tmp/pins.txt" | head -10; fail "the harness's results on the old types changed (exit $rc)"; fi

echo "== 2. loud: the harness on objects"
rc="$(harness "" loud "$tmp/loud.txt")"
n="$(grep -c '^ok' "$tmp/loud.txt")"
if [ "$rc" = 0 ] && [ "$n" = 16 ]; then ok "16 ways into the harness with an object throw an AssertionError"
else grep -v '^ok' "$tmp/loud.txt" | head -10; fail "the object checks: exit $rc, $n of 16 ok"; fi

echo "== 3 to 5. the codec: probes, random, depth"
checks "$value" ""

if [ "$mode" = deep ]; then
  echo "== 4 (deep). random at five seeds of 2,000 tables"
  for seed in 11 12 13 14 15; do
    mkdir -p "$tmp/deep$seed"
    codec2 gen "$seed" 2000 40 "$tmp/deep$seed"
    judge "$value" cases "$tmp/deep$seed/tables.tsv" "$tmp/deep$seed/cases.tsv" > "$tmp/deep$seed/java.txt" 2>&1
    if diff -q "$tmp/deep$seed/expected.txt" "$tmp/deep$seed/java.txt" > /dev/null; then ok "seed $seed: $(grep -c '^case' "$tmp/deep$seed/java.txt") lines"
    else fail "seed $seed: $(diff "$tmp/deep$seed/expected.txt" "$tmp/deep$seed/java.txt" | grep -c '^>') verdicts differ"; fi
  done
fi

echo "== 6. the second reading on the vector files"
for f in achates-value-0.1.ndjson achates-value-0.1-m3.ndjson achates-value-0.1-m4.ndjson; do
  if out="$(codec2 vectors "$root/tests/values/$f")"; then ok "$(echo "$out" | tail -1)"; else echo "$out" | head -5; fail "the second reading on $f"; fi
done

if [ "$fails" = 0 ]; then echo "M4-T15a review fixtures: all ok"; exit 0; fi
echo "M4-T15a review fixtures: $fails failed"; exit 1
