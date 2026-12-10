#!/usr/bin/env bash
# jar-complete.sh <jar | classes directory> <source directory>... : refuse a build output that lacks classes its sources declare (M3-T13d).
#   scripts/jar-complete.sh frontend/lift/build/libs/lift-0.1.0.jar frontend/lift/src/main/java
#   scripts/jar-complete.sh --self-test
# Why: two Gradle builds at once in one checkout stored, under the key of a whole module, a compile output with only some of its classes
# (docs/notes/build-cache-incident.md), and a fresh worktree restored it: its jar held the inner classes of BlockForm and nothing else, and every
# set that compiled against it failed with "package BlockForm does not exist". A build that finishes with such an output must fail, not go on.
# Checks, on the jar or the directory of class files:
#   1. every .java file of the source directories (but package-info and module-info) that declares a type of its own name has its class file
#      <package>/<Name>.class (a file that declares no type of its name is skipped: a package-private type of another name is legal);
#   2. no class file is an orphan: each Outer$Inner.class has Outer.class beside it.
# It reads file names and the lines of the sources that start a type or a package; it does not compile anything. Exit 0 when complete, 1 with the
# missing and orphaned classes on stderr, 2 on a usage error.
set -uo pipefail

# complete <jar | dir> <source dir>...: the check; prints what is wrong on stderr.
complete() {
  local target="$1" listing expected missing orphans bad=0 dir
  shift
  if [ -d "$target" ]; then
    listing="$(cd "$target" && find . -name '*.class' | sed 's|^\./||' | sort)"
  elif [ -f "$target" ]; then
    listing="$(unzip -Z1 "$target" 2> /dev/null | grep '\.class$' | sort)" || true
    unzip -tq "$target" > /dev/null 2>&1 || { echo "jar-complete: $target is not a readable archive" >&2; return 1; }
  else
    echo "jar-complete: $target is neither a jar nor a directory" >&2; return 1
  fi
  expected=""
  for dir in "$@"; do
    [ -d "$dir" ] || continue
    expected+="$(find "$dir" -name '*.java' ! -name package-info.java ! -name module-info.java -print0 | sort -z | xargs -0 -r awk '
      function flush() { if (file != "" && declared) print (pkg == "" ? "" : pkg) stem ".class" }
      FNR == 1 {
        flush(); file = FILENAME; pkg = ""; declared = 0
        stem = FILENAME; sub(/.*\//, "", stem); sub(/\.java$/, "", stem)
      }
      /^[ \t]*(\/\/|\/\*|\*)/ { next }
      /^package[ \t]+[A-Za-z0-9_.]+[ \t]*;/ { p = $0; sub(/^package[ \t]+/, "", p); sub(/[ \t]*;.*/, "", p); gsub(/\./, "/", p); pkg = p "/" }
      !declared && match($0, "(^|[^A-Za-z0-9_$.])(class|interface|enum|record|@interface)[ \t]+" stem "([^A-Za-z0-9_$]|$)") { declared = 1 }
      END { flush() }
    ')"$'\n'
  done
  expected="$(printf '%s' "$expected" | grep . | sort -u)" || true
  missing="$(comm -23 <(printf '%s\n' "$expected" | grep .) <(printf '%s\n' "$listing" | grep .) | sed 's/\.class$//')" || true
  if [ -n "$missing" ]; then
    echo "jar-complete: $target lacks $(printf '%s\n' "$missing" | grep -c .) class(es) that its sources declare, among them:" >&2
    printf '%s\n' "$missing" | head -5 | sed 's/^/  /' >&2
    bad=1
  fi
  orphans="$(printf '%s\n' "$listing" | awk '{ all[$0] = 1; names[NR] = $0 }
    END { for (i = 1; i <= NR; i++) { n = names[i]; if (index(n, "$")) { o = n; sub(/\$.*/, "", o); if (!((o ".class") in all)) print n } } }')" || true
  if [ -n "$orphans" ]; then
    echo "jar-complete: $target has inner classes without their outer class, among them:" >&2
    printf '%s\n' "$orphans" | head -5 | sed 's/^/  /' >&2
    bad=1
  fi
  return "$bad"
}

self_test() {
  local t fails=0
  t="$(mktemp -d)"; trap 'rm -rf "$t"' RETURN
  mkdir -p "$t/src/p/q" "$t/classes/p/q" "$t/classes/p"
  printf 'package p.q;\n\npublic final class A {\n  record R() {}\n}\n' > "$t/src/p/q/A.java"
  printf 'package p.q;\n\ninterface B {}\n' > "$t/src/p/q/B.java"
  printf '/** class C is in a comment */\npackage p;\n\nclass Other {}\n' > "$t/src/p/C.java"   # declares no type named C: skipped
  printf 'package p;\n' > "$t/src/p/package-info.java"
  : > "$t/classes/p/q/A.class"; : > "$t/classes/p/q/A\$R.class"; : > "$t/classes/p/q/B.class"; : > "$t/classes/p/Other.class"
  ok() { if "$@" 2> /dev/null; then echo "  ok: $LABEL"; else echo "  FAIL: $LABEL"; fails=$((fails + 1)); fi; }
  no() { if "$@" 2> /dev/null; then echo "  FAIL: $LABEL"; fails=$((fails + 1)); else echo "  ok: $LABEL"; fi; }
  LABEL="a complete directory passes"; ok complete "$t/classes" "$t/src"
  rm "$t/classes/p/q/B.class"
  LABEL="a class file that a source declares is missing"; no complete "$t/classes" "$t/src"
  : > "$t/classes/p/q/B.class"; rm "$t/classes/p/q/A.class"
  LABEL="only the inner classes of A are there (the incident)"; no complete "$t/classes" "$t/src"
  LABEL="an orphan inner class is refused even when the sources are not given"; no complete "$t/classes"
  : > "$t/classes/p/q/A.class"
  ( cd "$t/classes" && zip -qr "$t/good.jar" . )
  LABEL="a complete jar passes"; ok complete "$t/good.jar" "$t/src"
  ( cd "$t/classes" && zip -qr "$t/part.jar" 'p/q/A$R.class' )
  LABEL="a jar with the inner class alone is refused"; no complete "$t/part.jar" "$t/src"
  head -c 100 "$t/good.jar" > "$t/cut.jar"
  LABEL="a truncated jar is refused"; no complete "$t/cut.jar" "$t/src"
  LABEL="a missing target is refused"; no complete "$t/none.jar" "$t/src"
  [ "$fails" = 0 ]
}

case "${1:-}" in
  --self-test) self_test; exit $? ;;
  ''|-h|--help) echo "usage: scripts/jar-complete.sh <jar | classes directory> <source directory>...  |  --self-test" >&2; exit 2 ;;
  *) complete "$@" ;;
esac
