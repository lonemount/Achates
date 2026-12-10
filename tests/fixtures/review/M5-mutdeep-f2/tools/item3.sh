#!/usr/bin/env bash
# Reviewer step 2 (M5-mutdeep-f2, step2.sh section item3): item 3, evidence's closing line on an artifact or resolver failure with
# every judged method passing. A stand-in root with one fixture, a REJECT for FLOAT whose part says `evidence: none` (judged with no
# result: no differential run), the checkout's lean/lean-toolchain beside it (the key reads it), built and judged by the branch's install with --mutation-rows, a private store each, in four states:
#   missing   the fixture of M1 (an earlier milestone) with no expected evidence file: MISSING, one artifact unit in error
#   current   the same fixture of the current milestone (M5) with none: "listed, not failing" (N54), the line pass
#   differs   the expected file present with other bytes: DIFFERS, one artifact unit in error
#   resolver  a second part whose selector matches no method: a resolver failure, one selector unit in error
# Prints each state's exit and closing line.   bash tools/item3.sh <install> <new scratch directory> <lean/lean-toolchain>
set -u
INSTALL=$1; S=$2; LEANTC=${3:?lean-toolchain file}; mkdir -p "$S"
JDK=/opt/java/openjdk
run() {   # run <state> <milestone> [extra header lines]
  local st=$1 ms=$2 extra=${3:-} r=$S/$1
  mkdir -p "$r/root/tests/fixtures/java/spec" "$r/home" "$r/tmp" "$r/store"
  printf '**Milestone:** M5 (rv2 stand-in)\n' > "$r/root/STATUS.md"
  : > "$r/root/versions.toml"; mkdir -p "$r/root/lean"; cp "$LEANTC" "$r/root/lean/lean-toolchain"
  { printf '// achates-fixture\n// source: jvm-spec\n// feature: UnsupFloatParam\n// compilers: javac\n// milestone: M%s\n// verdict: REJECT\n// reason: FLOAT\n// evidence: none\n' "$ms"
    [ -z "$extra" ] || printf '%s\n' "$extra"
    printf '\npackage spec;\n\npublic final class Rv2Ev {\n    static float pass(float x) { return x; }\n}\n'; } > "$r/root/tests/fixtures/java/spec/Rv2Ev.java"
  if [ "$st" = differs ]; then mkdir -p "$r/root/tests/fixtures/expected/evidence/javac/java/spec"; printf '{"rv2": "other bytes"}\n' > "$r/root/tests/fixtures/expected/evidence/javac/java/spec/Rv2Ev.evidence.json"; fi
  local envs=(env -i PATH="$JDK/bin:/usr/bin:/bin" JAVA_HOME="$JDK" HOME="$r/home" TMPDIR="$r/tmp" ACHATES_NO_REBUILD=1 ACHATES_CACHE="$r/store" LANG=C.UTF-8)
  ( cd "$r/root" && "${envs[@]}" "$INSTALL/bin/achates" fixtures build --root "$r/root" --out "$r/root/build/fixtures" ) > "$r/build.out" 2> "$r/build.err"; local b=$?
  ( cd "$r/root" && "${envs[@]}" "$INSTALL/bin/achates" evidence --mutation-rows --root "$r/root" --built "$r/root/build/fixtures" tests/fixtures/java/spec/Rv2Ev.java ) > "$r/ev.out" 2> "$r/ev.err"; local x=$?
  printf '%s\tbuild=%s\tevidence=%s\t%s\tunits=%s\n' "$st" "$b" "$x" "$(grep '^mutation-close' "$r/ev.out" | tail -n 1 | tr '\t' ' ')" \
    "$(grep -c '^mutation-unit' "$r/ev.err")"
}
run missing 1
run current 5
run differs 1
run resolver 1 '// method: nosuch(F)F'
