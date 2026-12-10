#!/usr/bin/env bash
# M6-G3, reviewer step 0, round 1 (docs/reviews/M6-G3.md): the note's probes Q1 to Q8 and the attacks, on the design of
# docs/notes/m6-g3.md (SF1 to SF6, RW1 to RW4). Not a review set: there is no run.sh, and the gate does not run this.
#   tests/fixtures/review/M6-G3/step0/probe.sh <repo root> <scratch dir under the repo, e.g. build/g3-step0>
# Needs java and javac (the pinned JDK 21), python3, git, and the CLI's install (frontend/cli/build/install/achates/lib).
# About a minute. Writes nothing outside the scratch directory; the records it prints are in records/.
#
#  0. the tools compile against the install (with review/M5-T1-f2's tools/Raw.java, the class-file writer from JVMS 4);
#  1. tools/G3Gen.java and tools/G3Callee.java write the cases: class paths, each with its header's class, rule and entries;
#  2. Q1 and Q4 as processes: bin/achates extract over (a) to (d) and a wrong entry;
#  3. the plants: each of the seven entries' patches and the nine other patches that touch ClassFiles, World, ClassPath or Lifter
#     (mutation/patches, applied with git apply to copies, compiled first on the class path, as review/M5-T1-f2's plants.py does);
#  4. tools/G3Run.java (package achates.cli): SF2's judge in process through Main.commandLine(), with its handler wrapped, and
#     SF3/SF4 as the note writes them, on the control and under each plant; beside it, GoldenIr.unit's reading of the same
#     class path today; tools/matrix.py tabulates;
#  5. Q3: the assembler on a listing with .field twice and an ldc of the field's name; javap -v;
#  6. a scratch root with one listing whose class declares a field twice: fixtures build, then fixtures dump with the control
#     CLI and with lift-cf2-off planted (RunCatalog.onePatch reads a dump that exits non-zero as a harness error);
#  7. picocli and an Error thrown by a command (tools/ErrEscape.java).
set -u
root="$(cd "${1:?usage: probe.sh <repo root> <scratch>}" && pwd)"
mkdir -p "${2:?usage: probe.sh <repo root> <scratch>}"
s="$(cd "$2" && pwd -P)"
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
lib="$root/frontend/cli/build/install/achates/lib"
jvm=(-XX:ActiveProcessorCount=1 -XX:+UseSerialGC -Xss16m)
export ACHATES_NO_REBUILD=1
case "$s/" in "$(cd "$root" && pwd -P)/"*) ;; *) echo "probe.sh: the scratch directory must be inside the repo (git apply --directory)" >&2; exit 2 ;; esac
rel="${s#"$(cd "$root" && pwd -P)/"}"

echo "== 0. tools"
mkdir -p "$s/cls"
javac -J-XX:ActiveProcessorCount=1 -nowarn -proc:none -cp "$lib/*" -d "$s/cls" \
  "$root/tests/fixtures/review/M5-T1-f2/tools/Raw.java" "$here"/tools/*.java || exit 1

echo "== 1. cases"
java "${jvm[@]}" -cp "$s/cls:$lib/*" review.G3Gen "$s/cases" && java "${jvm[@]}" -cp "$s/cls:$lib/*" review.G3Callee "$s/cases" || exit 1

echo "== 2. Q1 and Q4 as processes"
for c in 'q1a-dupfield-unrelated|p.Entry#f()I' 'q1b-overlong-unused-47|p.Entry#f()I' 'q1b-overlong-unused-52|p.Entry#f()I' \
         'q1c-smt49-in-code|p.Entry#f()I' 'q1d-dupfield-entry-class|p.Bad#f()I' 'q4-wrong-entry|p.Entry#g()I'; do
  n="${c%%|*}"; e="${c#*|}"; d="$s/q1proc/$n"; mkdir -p "$d"
  "$root/bin/achates" extract --classpath "$s/cases/$n/cp" --compiler assembler --closure --entry "$e" --out "$d/x/y.json" > "$d/out" 2> "$d/err"
  x=$?
  echo "$n: exit $x, out $(wc -l < "$d/out") line(s), err $(wc -l < "$d/err") line(s), x/ $([ -e "$d/x" ] && echo EXISTS || echo absent): $(head -1 "$d/err")"
done

echo "== 3. plants"
seven=(lift-cf1-compare-decoded-only lift-cf1-unused-entries-skipped lift-cf2-off lift-cf4-off lift-cf4-nesthost-threshold-56
       lift-cf4-code-attributes-unchecked lift-cf3-checks-used-classes-only)
others=(lift-cf2-name-only lift-const-d4-all-fields-not-fixed lift-const-d2-writer-scan-reachable-only lift-jdk-arraycopy-merge-typed-linked
        lift-jdk-arraycopy-unequal-types-linked lift-jdk-link-unlisted-same-class lift-jdk-narrow-arg-range-unchecked
        lift-jdk-link-interface-methodref lift-jdk-range-fill-linked)
for id in "${seven[@]}" "${others[@]}"; do
  d="$s/plant/$id"; mkdir -p "$d/cls"; srcs=()
  for f in $(grep '^+++ b/' "$root/mutation/patches/$id.patch" | sed 's#^+++ b/##'); do
    mkdir -p "$d/src/$(dirname "$f")"; cp "$root/$f" "$d/src/$f"; srcs+=("$d/src/$f")
  done
  (cd "$root" && git apply --unsafe-paths --directory="$rel/plant/$id/src" "mutation/patches/$id.patch") || { echo "FAIL $id does not apply"; continue; }
  javac -J-XX:ActiveProcessorCount=1 -nowarn -proc:none -cp "$lib/*" -d "$d/cls" "${srcs[@]}" || { echo "FAIL $id does not compile"; continue; }
  echo "planted $id (${#srcs[@]} file(s))"
done

echo "== 4. SF2 to SF4 in process: the control and each plant"
mkdir -p "$s/runs"
java "${jvm[@]}" -cp "$s/cls:$lib/*" achates.cli.G3Run "$s/cases" "$s/runs/control" > "$s/control.txt" 2>&1
for id in "${seven[@]}" "${others[@]}"; do
  java "${jvm[@]}" -cp "$s/plant/$id/cls:$s/cls:$lib/*" achates.cli.G3Run "$s/cases" "$s/runs/$id" > "$s/$id.txt" 2>&1
done
python3 "$here/tools/matrix.py" "$s" control "${seven[@]}" > "$s/matrix.txt"
python3 "$here/tools/matrix.py" "$s" control "${others[@]}" > "$s/matrix-others.txt"
cat "$s/matrix.txt"
echo "-- the nine other patches: cases whose cell differs from the control's"
python3 - "$s/matrix-others.txt" <<'PY'
import sys
lines = [l.rstrip("\n").split(" | ") for l in open(sys.argv[1])]
head, rows = [c.strip() for c in lines[0]], lines[1:]
moved = [f"{r[0].strip()}: {head[i]} {r[i].strip()} (control {r[1].strip()})" for r in rows for i in range(2, len(r)) if r[i].strip() != r[1].strip()]
print("\n".join(moved) if moved else "none")
quiet = [h for i, h in enumerate(head) if i >= 2 and not any(r[i].strip() != r[1].strip() for r in rows)]
print("patches that move no case: " + " ".join(quiet))
PY
echo "== 5. Q3: the assembler today"
mkdir -p "$s/q3/out"
printf '.class spec/Q3 52\n.field public static x I\n.field public static x I\n.method public static f ()Ljava/lang/String;\n  ldc "x"\n  areturn\n.end\n' > "$s/q3/Q3.asm"
java "${jvm[@]}" -cp "$s/cls:$lib/*" review.Q3 "$s/q3/Q3.asm" "$s/q3/out"
javap -v "$s/q3/out/spec/Q3.class" | grep -E "minor version|major version|fields:|= Utf8|= String|^  public static|StackMapTable|SourceFile"

echo "== 6. fixtures dump on a scratch root: a class that declares a field twice, control and lift-cf2-off"
r1="$s/root1"; mkdir -p "$r1/tests/fixtures/java/spec"; cp "$root/versions.toml" "$r1/"; printf '# scratch\n' > "$r1/STATUS.md"
{ printf '// achates-%s\n' fixture
  printf '// source: jvm-spec\n// feature: DupF\n// compilers: assembler\n// milestone: M3\n// verdict: ACCEPT\n// evidence: diff+monitor\n\n'
  printf '.class spec/DupF 52\n.field public static x I\n.field public static x I\n.method public static f ()I\n  iconst_1\n  ireturn\n.end\n'
} > "$r1/tests/fixtures/java/spec/DupF.asm"
for id in control lift-cf2-off; do
  pc=""; [ "$id" = control ] || pc="$s/plant/$id/cls:"
  java "${jvm[@]}" -cp "$pc$lib/*" achates.cli.Main fixtures build --root "$r1" --milestone M6 --out "$r1/build/fixtures-$id" > "$r1/build-$id.log" 2>&1
  java "${jvm[@]}" -cp "$pc$lib/*" achates.cli.Main fixtures dump --root "$r1" --milestone M6 --built "$r1/build/fixtures-$id" \
    --generated 1 --gen-chunk 1 --out "$r1/dump-$id" > "$r1/dump-$id.log" 2>&1
  x=$?
  echo "$id: fixtures dump exit $x; $(grep -m1 -E '^[0-9]+ document|pipeline aborted' "$r1/dump-$id.log")"
  for f in $(find "$r1/dump-$id" -name '*.error' 2>/dev/null); do echo "   ${f#"$r1/"}: $(head -c 160 "$f")"; done
done

echo "== 7. picocli and an Error"
java "${jvm[@]}" -cp "$s/cls:$lib/*" review.ErrEscape 2>&1 | tail -1
