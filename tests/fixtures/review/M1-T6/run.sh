#!/usr/bin/env bash
# Reviewer fixtures for M1-T6 (frontend/emit: the Lean emitter; Java.checkDivisor; Bridge.serve).
# Usage, from anywhere:
#   tests/fixtures/review/M1-T6/run.sh [<repo root>]     (default: the current directory)
# Exit 0 when all pass. `achates evidence` does not exist before M3; the gate runs this script
# (scripts/gate.sh, review_fixtures). Needs java, javac and lake on PATH (the agent image has all three), and
# Gradle for the emitter's jar (about 10 s warm; the private Gradle home of scripts/gradle-env.sh when it applies).
#
# Each directory under cases/ is one IR document with the outcome the JVM gives for a list of calls (tools/Driver.java
# says the format). The property: the emitted model answers every call as the JVM does, or the emitter refuses the
# document; it never writes a model that builds and answers differently. Cases:
#   good            straight-line semantics, names, constants, overloads, the argument product, the protocol edges
#                   (must be emitted, build with no warning and agree)
#   bridge-capture  a class p.p.A next to p.A: inside `def p.A.add.«#call»` the name `p.A.add` resolves in the
#                   namespace `p` first, to `p.p.A.add` (refusal allowed, a wrong model is not)
#   java-capture    a class a.Java with a method `idiv`: `Java.idiv` inside `def a.Java.z` is the class's method
#   hyg             a method named `_hyg`: Lean's macro-scope marker, a panic in `expandDeclNamespace?`
#   reserved        a class n.f with a method eq_1 next to n#f: `n.f.eq_1` is a reserved name of Lean
#   fold            U+017F and U+0131 in the ids of refused methods reach a comment (decision M1-T6 item 5)
#   clash, clash2   two names the emitter would spell the same (must be refused)
# Round 2:
#   names2          a package Java with a class Java and a method idiv, classes _root_, p._hyg, p._root_, the
#                   overloads n#f next to a class n.f with eq_1, eight parameters named like Lean's components
#                   (must be emitted, build with no warning and agree)
#   private         a class _private and a package _private: Lean prints the functions as `private def`; they
#                   build and answer (refusal allowed)
#   registry-reserved  classes `registry` and `main` with a method eq_1: Lean cannot then declare the package's
#                   own `registry` and `main` (refusal allowed, a build that fails is not)
# Round 3 (all four pass; evidence for the rule that refuses every function under `registry` or `main`):
#   own-names       look-alikes of the two names the emitter writes itself (`Main#main`, `Registry#registry`,
#                   `registry2#eq_1`, `p.main#eq_1`, `MAIN`, ...), the module, library and package names as
#                   classes, and refused methods on classes `registry` and `main` (must be emitted and agree)
#   main-alone      plain methods on classes `main` and `registry`: refused by the rule, or built and right
#   all-refused     every method refused: Funs holds comments only, the registry is `[]` (must build)
#   punct           punctuation the id grammar allows (`--`, `'`, a backquote, `,`, `:`, `|`, `{}`, `=`, `$`, ...)
#                   inside guillemets, in method and class names, first and last (must be emitted and agree)
set -uo pipefail
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
root="$(cd "${1:-.}" && pwd)"
bash "$root/scripts/lake.sh" --root "$root" --check || exit 1
tmp="$(mktemp -d)"; trap 'rm -rf "$tmp"' EXIT
fail=0

for t in java javac lake; do
  command -v "$t" > /dev/null || { echo "M1-T6 review: FAIL $t is not on PATH" >&2; exit 1; }
done

# 0. The emitter's jar and the IR reader's (with its JSON dependency, from the CLI's install), and the runtime.
(
  cd "$root"
  if [ -z "${GRADLE_USER_HOME:-}" ] && [ -f scripts/gradle-env.sh ]; then
    # shellcheck source=/dev/null
    . scripts/gradle-env.sh; achates_gradle_env "$root"
  fi
  ./gradlew -q :frontend:emit:jar :frontend:cli:installDist
) > "$tmp/gradle.txt" 2>&1 || { echo "M1-T6 review: FAIL gradle:" >&2; cat "$tmp/gradle.txt" >&2; exit 1; }
emitjar="$(ls "$root"/frontend/emit/build/libs/emit-*.jar 2>/dev/null | head -1)"
[ -n "$emitjar" ] || { echo "M1-T6 review: FAIL no emit jar under frontend/emit/build/libs" >&2; exit 1; }
cp="$emitjar:$root/frontend/cli/build/install/achates/lib/*"
if ! ( cd "$root/lean" && lake build AchatesExec ) > "$tmp/build.txt" 2>&1; then
  echo "M1-T6 review: FAIL lake build AchatesExec" >&2; cat "$tmp/build.txt" >&2; exit 1
fi
javac -cp "$cp" -d "$tmp/tools" "$here"/tools/*.java > "$tmp/javac.txt" 2>&1 \
  || { echo "M1-T6 review: FAIL the driver does not compile:" >&2; cat "$tmp/javac.txt" >&2; exit 1; }

# 1. The cases, each in its own scratch package.
for c in "$here"/cases/*/; do
  name="$(basename "$c")"
  if java -cp "$tmp/tools:$cp" Driver "$c" "$root/lean" "$tmp/pkg-$name" > "$tmp/$name.txt" 2>&1; then
    echo "M1-T6 review: $name ok ($(grep -c '^ok ' "$tmp/$name.txt") checks)"
  else
    echo "M1-T6 review: FAIL $name:" >&2; grep -v '^ok ' "$tmp/$name.txt" | head -40 >&2; fail=1
  fi
done

if [ "$fail" = 0 ]; then
  echo "M1-T6 review fixtures: all ok"
else
  echo "M1-T6 review fixtures: FAILED" >&2
fi
exit "$fail"
