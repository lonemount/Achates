#!/usr/bin/env bash
# Reviewer fixtures for M1-T1d (docs/ir-spec.md: the depth rule, 3.4, L13, V-SYN-4, section 9). Usage, from anywhere:
#   tests/fixtures/review/M1-T1d/run.sh [<repo root>]     (default: the current directory)
# Exit 0 when all pass. `achates evidence` does not exist before M3; the gate runs this script
# (scripts/gate.sh, review_fixtures). Needs javac and java (the pinned JDK 21) and bin/achates (validate-ir).
#
# 1. tools/Depth.java `expected` derives, from L1-L13 alone, the documents a lifter writes for Deep.java and
#    DeepDiv.java; they must equal expected/*.ir.json byte for byte (the committed goldens are the derivation).
# 2. Each expected document is valid under `achates validate-ir` (V-SYN-4 and V-DIV-1 included) and nests at
#    most 70 levels; the M1-T1a reviewer's Canon checks it is canonical (section 9), passes its 26 rules, that
#    every `line` is the declaration's, and that the interpreter of section 4 agrees with the JVM on the compiled
#    source over the edge values of each parameter type.
# 3. tools/Depth.java `docs` writes the validator cases (depth 64 valid in every statement kind and 65 not, at the
#    member's pointer; the order of L13's store and L4's check under V-DIV-1; nesting 256 read and 257 refused
#    alone with `-`); each is judged by `achates validate-ir` and its output matched as cases.tsv says.
# 4. When `achates extract` exists (M1-T2b), its output for each fixture, with the class's static methods as
#    entries, must equal expected/<Name>.ir.json byte for byte.
set -u
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
root="$(cd "${1:-.}" && pwd)"
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT
# M5-T10b (R3): the JVMs this set starts write the gate's class-loading log as well, the trace that cuts its install (`cli loaded`):
# a `java` first on PATH that adds JAVA_OPTS' -Xlog:class+load option and no other.
mkdir -p "$tmp/jvm" && printf '#!/bin/sh\nlog=""; for o in ${JAVA_OPTS:-}; do case "$o" in -Xlog:class+load*) log="$log $o" ;; esac; done\nexec "%s" $log "$@"\n' \
  "$(command -v java)" > "$tmp/jvm/java" && chmod +x "$tmp/jvm/java" && PATH="$tmp/jvm:$PATH"
fail=0
achates="$root/bin/achates"
canon="$here/../M1-T1a/tools"

ok()   { echo "ok   $*"; }
bad()  { echo "FAIL $*" >&2; fail=1; }

[ -x "$achates" ] || { echo "run: $achates is missing" >&2; exit 1; }
[ -f "$canon/Canon.java" ] || { echo "run: the M1-T1a reviewer's Canon.java is missing ($canon)" >&2; exit 1; }
javac -d "$tmp/tools" "$here"/tools/*.java "$canon"/*.java > "$tmp/javac.txt" 2>&1 || { cat "$tmp/javac.txt" >&2; echo "run: tools do not compile" >&2; exit 1; }   # its notes name the world (M5-T10b R6)

echo "== 1. the derivation of expected/*.ir.json from L1-L13"
java -cp "$tmp/tools" Depth expected "$here" "$tmp/exp" || bad "Depth expected"
for f in Deep DeepDiv; do
  if cmp -s "$tmp/exp/$f.ir.json" "$here/expected/$f.ir.json"; then ok "expected/$f.ir.json is the derivation, byte for byte"
  else bad "expected/$f.ir.json differs from the derivation:"; diff "$here/expected/$f.ir.json" "$tmp/exp/$f.ir.json" | head -20 >&2; fi
done

echo "== 2. the expected documents: validate-ir, nesting, Canon (canonical, rules, lines, the JVM)"
for f in Deep DeepDiv; do
  if "$achates" validate-ir "$here/expected/$f.ir.json" > "$tmp/v-$f.txt" 2>&1; then ok "validate-ir accepts expected/$f.ir.json"
  else bad "validate-ir rejects expected/$f.ir.json:"; cat "$tmp/v-$f.txt" >&2; fi
  n="$(java -cp "$tmp/tools" Depth nesting "$here/expected/$f.ir.json")"
  if [ "$n" -le 70 ]; then ok "expected/$f.ir.json nests $n levels (at most 70, 3.4)"; else bad "expected/$f.ir.json nests $n levels"; fi
  java -cp "$tmp/tools" Canon fixture "$here/$f.java" "$here/expected/$f.ir.json" "$tmp/fx-$f" > "$tmp/canon-$f.txt" 2>&1
  rc=$?
  if [ "$rc" = 0 ]; then ok "Canon: $f.java against expected/$f.ir.json ($(grep -c '^ok' "$tmp/canon-$f.txt") checks)"
  else bad "Canon on $f:"; grep -v '^ok' "$tmp/canon-$f.txt" >&2; fi
done

echo "== 3. validator cases (achates validate-ir)"
java -cp "$tmp/tools" Depth docs "$tmp/docs" > /dev/null || bad "Depth docs"
while IFS=$'\t' read -r file nesting verdict errors contains; do
  [ -n "$file" ] || continue
  "$achates" validate-ir "$tmp/docs/$file" > "$tmp/docs/$file.out" 2>&1
  rc=$?
  out="$tmp/docs/$file.out"
  problem=""
  if [ "$verdict" = valid ]; then
    [ "$rc" = 0 ] || problem="exit $rc, expected valid"
    [ "$nesting" -le 70 ] || problem="$problem; a valid case nests $nesting levels"
  else
    [ "$rc" = 1 ] || problem="exit $rc, expected invalid (1)"
    if [ "$errors" -ge 0 ]; then
      got="$(grep -o '[0-9]* error(s)' "$out" | awk '{print $1}')"
      [ "$got" = "$errors" ] || problem="$problem; $got errors, expected $errors"
    fi
  fi
  IFS='|' read -r -a subs <<< "$contains"
  for s in "${subs[@]}"; do
    [ -n "$s" ] || continue
    case "$s" in
      !*) grep -qF -- "${s#!}" "$out" && problem="$problem; output contains ${s#!}" ;;
      *)  grep -qF -- "$s" "$out" || problem="$problem; output lacks '$s'" ;;
    esac
  done
  if [ -z "$problem" ]; then ok "$file (nesting $nesting): $verdict$( [ "$verdict" = invalid ] && echo ", $(grep -o '[0-9]* error(s)' "$out")")"
  else bad "$file: $problem"; cat "$out" >&2; fi
done < "$tmp/docs/cases.tsv"

echo "== 4. achates extract against the expected documents"
if "$achates" --help 2>/dev/null | grep -q '^  extract'; then
  mkdir -p "$tmp/classes"
  javac -g --release 21 -d "$tmp/classes" "$here/Deep.java" "$here/DeepDiv.java" || bad "javac of the fixtures"
  for f in Deep DeepDiv; do
    entries=()
    while read -r id; do entries+=(--entry "$id"); done < <(grep -o '"id": "[^"]*"' "$here/expected/$f.ir.json" | sed 's/"id": "\(.*\)"/\1/')
    if "$achates" extract --compiler javac --classpath "$tmp/classes" "${entries[@]}" --out "$tmp/extract-$f.json" > "$tmp/extract-$f.txt" 2>&1 \
       && cmp -s "$tmp/extract-$f.json" "$here/expected/$f.ir.json"; then
      ok "extract of $f.java equals expected/$f.ir.json byte for byte"
    else
      bad "extract of $f.java differs from expected/$f.ir.json (or did not run):"
      cat "$tmp/extract-$f.txt" >&2; diff "$here/expected/$f.ir.json" "$tmp/extract-$f.json" 2>/dev/null | head -20 >&2
    fi
  done
else
  echo "skip achates extract does not exist yet (M1-T2b); the expected documents are what it must write"
fi

if [ "$fail" = 0 ]; then echo "M1-T1d review fixtures: all ok"; else echo "M1-T1d review fixtures: FAILED" >&2; fi
exit "$fail"
