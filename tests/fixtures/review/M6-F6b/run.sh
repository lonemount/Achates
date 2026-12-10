#!/usr/bin/env bash
# Reviewer set for M6-F6b (plan/M6-tasks.md, M6-F6b, item 5: the reviewer checks each java-patch of the four lift entries held from
# M6-F6 against its entry; decision "M3-mutkinds", items 1, 4 and 5; docs/reviews/M6-F6b.md). Usage, from anywhere:
#   tests/fixtures/review/M6-F6b/run.sh [--deep] [<repo root>]     (default: the current directory)
# Exit 0 when every check passes. Nothing is rewritten by a tool: expected/reading.txt is the reviewer's reading of the texts.
#
# The property (decision "M3-mutkinds", item 5): each patch plants its entry's `bug` in `lift` and nothing else. A plant is judged
# against the text with the entry's one defect, method by method, never against the product's own output alone.
#
#   1. Each of the four patches is applied strictly (git apply, outside any repository) to a copy of the one file it touches; the four
#      files are compiled against the install's jars, and each variant is the install with its lift jar's classes of that one file
#      replaced (tools/variant.py). The control is the install itself.
#   2. tools/Gen6b.java writes the probe classes of package r6b (KD2's companions, KD3's marker forms, KS1's trees, KS3's casts and the
#      clauses next to each that the patches keep). Each variant runs `achates extract --closure` and `achates check` on three
#      documents: d0 (every probe whose document stays valid under every variant), d1 (the tests of KS1's four open trees) and d3
#      (KS3's three casts that no test dominates); a document that a variant's lifter cannot write is one line, its validation rule,
#      and then each of its entries is lifted alone, one line each.
#   3. The lines (the IR's form of each method with its reasons, the manifest's status and reasons, the extracted constants) must be
#      expected/reading.txt's: the control's lines, and for each patch exactly the lines its entry's bug changes (every other line is
#      the control's).
#   --deep: the product's launch, `bin/achates mutate --check-patches --with-waiting --keep --only <the four ids>` with a new empty
#      result store, and the dumps (tools/dumps6b.py): the three entries that no fixture reaches change no part, and every part that
#      lift-ks3-cast-without-must-analysis changes is one whose control refuses a tree cast that the must-analysis does not prove,
#      written now as that narrowing (the lifter's own validation, V-NARROW-1) or with that cast's reason gone.
#
# No fixture marker: the files are drivers and probes, judged here. About 25 CPU s; --deep about 5 min. Needs python3, java, javac,
# git and the CLI's install (asm and kotlin-stdlib in its lib).
set -u
deep=0
[ "${1:-}" = "--deep" ] && { deep=1; shift; }
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
root="$(cd "${1:-.}" && pwd)"
tmp="$(mktemp -d)" || { echo "M6-F6b review: FAIL mktemp" >&2; exit 1; }
[ -n "$tmp" ] && [ -d "$tmp" ] || { echo "M6-F6b review: FAIL mktemp" >&2; exit 1; }
trap 'chmod -R u+w "$tmp" 2> /dev/null; rm -rf "$tmp"' EXIT
export PYTHONDONTWRITEBYTECODE=1
for t in python3 java javac git; do command -v "$t" > /dev/null || { echo "M6-F6b review: FAIL $t is not on PATH" >&2; exit 1; }; done
"$root/bin/achates" --version > /dev/null 2>&1 || { echo "M6-F6b review: FAIL bin/achates does not run" >&2; exit 1; }
export ACHATES_NO_REBUILD=1
install="$root/frontend/cli/build/install/achates"
lib="$install/lib"
one() { ls "$lib"/$1-[0-9]*.jar 2> /dev/null | head -1; }
stdlib="$(one kotlin-stdlib)"
asm="$(one asm):$(one asm-tree)"
[ -n "$stdlib" ] && [ -f "$lib/lift-0.1.0.jar" ] && [ -n "$(one asm-tree)" ] || { echo "M6-F6b review: FAIL the install's lib lacks lift, asm or kotlin-stdlib" >&2; exit 1; }
jvm=(-XX:ActiveProcessorCount=1 -XX:TieredStopAtLevel=1 -XX:+UseSerialGC -XX:-UsePerfData)
ids=(lift-kd2-marker-ctor-body-unchecked lift-kd3-marker-slot-read-allowed lift-ks1-final-check-dropped lift-ks3-cast-without-must-analysis)
short=(kd2 kd3 ks1 ks3)
fails=0

if [ "$deep" = 1 ]; then
  echo "== --deep: bin/achates mutate --check-patches --with-waiting --keep --only the four (a new empty store)"
  mkdir -p "$tmp/cache"
  only="$(IFS=,; echo "${ids[*]}")"
  ( cd "$root" && ACHATES_CACHE="$tmp/cache" "$root/bin/achates" mutate --check-patches --with-waiting --keep --only "$only" \
      --scratch "$(cd "$tmp" && pwd -P)/scratch" --root "$root" ) > "$tmp/mutate.out" 2> "$tmp/mutate.err"
  echo "exit $?" >> "$tmp/mutate.out"
  cat "$tmp/mutate.out"
  python3 "$here/tools/dumps6b.py" "$tmp/mutate.out" "$tmp/scratch" || fails=1
  [ "$fails" = 0 ] && echo "M6-F6b review (--deep): all ok" || echo "M6-F6b review (--deep): FAILED" >&2
  exit $fails
fi

echo "== the four patches, each applied strictly to a copy of its one file"
srcs=()
for i in "${!ids[@]}"; do
  id="${ids[$i]}"; p="$root/mutation/patches/$id.patch"
  [ -f "$p" ] || { echo "FAIL $id: no patch"; fails=1; continue; }
  file="$(sed -n 's|^+++ b/||p' "$p")"
  [ "$(printf '%s\n' "$file" | wc -l)" = 1 ] && [ -n "$file" ] || { echo "FAIL $id: the patch touches $(printf '%s\n' "$file" | wc -l) files, not one"; fails=1; continue; }
  case "$file" in frontend/lift/src/main/java/achates/lift/*.java) ;; *) echo "FAIL $id: touches $file, outside achates.lift"; fails=1; continue ;; esac
  mkdir -p "$tmp/src/$id/$(dirname "$file")"
  cp "$root/$file" "$tmp/src/$id/$file"
  if ! GIT_CEILING_DIRECTORIES="$tmp/src" git -C "$tmp/src/$id" apply -p1 "$p" 2> "$tmp/apply.txt"; then
    echo "FAIL $id: the patch does not apply strictly: $(head -1 "$tmp/apply.txt")"; fails=1; continue
  fi
  srcs+=("$tmp/src/$id/$file")
  echo "${short[$i]} $(basename "$file" .java)" >> "$tmp/stems.txt"
done
[ "$fails" = 0 ] || { echo "M6-F6b review: FAILED (the patches)" >&2; exit 1; }
if ! javac -J-XX:ActiveProcessorCount=1 -J-XX:TieredStopAtLevel=1 -nowarn -proc:none -cp "$lib/*" -d "$tmp/pcls" "${srcs[@]}" > "$tmp/javac.txt" 2>&1; then
  tail -20 "$tmp/javac.txt"; echo "M6-F6b review: FAIL the patched files do not compile" >&2; exit 1
fi
if ! python3 "$here/tools/variant.py" "$install" "$tmp/pcls" "$tmp/stems.txt" "$tmp/v"; then
  echo "M6-F6b review: FAIL the variants" >&2; exit 1
fi

echo "== the probe classes (tools/Gen6b.java)"
mkdir -p "$tmp/gcls" "$tmp/out"
javac -J-XX:ActiveProcessorCount=1 -J-XX:TieredStopAtLevel=1 -nowarn -cp "$asm" -d "$tmp/gcls" "$here/tools/Gen6b.java" > "$tmp/gjavac.txt" 2>&1 \
  || { cat "$tmp/gjavac.txt"; echo "M6-F6b review: FAIL tools/Gen6b.java does not compile" >&2; exit 1; }
java "${jvm[@]}" -cp "$tmp/gcls:$asm" review.Gen6b "$tmp/out" > "$tmp/gen.txt" 2>&1 || { cat "$tmp/gen.txt"; echo "M6-F6b review: FAIL Gen6b" >&2; exit 1; }
tail -1 "$tmp/gen.txt"

d0=(r6b.K1#at\(I\)I r6b.K2#at\(I\)I r6b.K3#at\(I\)I r6b.K4#at\(I\)I r6b.K5#at\(I\)I r6b.K6#at\(I\)I r6b.K7#at\(I\)I r6b.K8#at\(I\)I
    r6b.K9#at\(I\)I r6b.K10#at\(I\)I r6b.K11#at\(I\)I r6b.K12#at\(I\)I r6b.K13#at\(I\)I
    r6b.M#callOk\(I\)I r6b.M#callRd\(I\)I r6b.M#callSt\(I\)I r6b.M#callIi\(I\)I r6b.M#callFw\(I\)I r6b.M#callNs\(I\)I r6b.M#callStr\(I\)I
    r6b.M#callLw\(J\)J r6b.M#mk\(I\)Lr6b/B\; r6b.M#mkSt\(I\)Lr6b/B\; r6b.M#mkRd\(J\)Lr6b/B\;
    "r6b.P#sl(Lr6b/SA;Lr6b/SB;I)I" "r6b.P#ti(Lr6b/TA;Lr6b/TB;I)I" "r6b.P#c1(Lr6b/SA;Lr6b/SB;I)I" "r6b.P#c2(Lr6b/SA;Lr6b/SB;I)I")
d1=("r6b.P#tl(Lr6b/TA;Lr6b/TB;I)I" "r6b.P#ul(Lr6b/UA;Lr6b/UB;I)I" "r6b.P#wl(Lr6b/WA;Lr6b/WC;I)I" "r6b.P#xl(Lr6b/X;)I")
d3=("r6b.P#bare(Lr6b/SA;Lr6b/SB;I)I" "r6b.P#one(Lr6b/SA;Lr6b/SB;I)I" "r6b.P#sib(Lr6b/SA;Lr6b/SB;I)I")

# <variant> <doc> <entries...>: extract and check; the lines go to $tmp/lines.txt. Returns 1 when extract wrote no document.
run_doc() {
  local v="$1" doc="$2"; shift 2
  local cli="$install/bin/achates"
  [ "$v" != control ] && cli="$tmp/v/$v/bin/achates"
  local w="$tmp/w/$v/$doc"; mkdir -p "$w" "$tmp/cache-$v"
  local args=(); for e in "$@"; do args+=("--entry=$e"); done
  if ! ACHATES_CACHE="$tmp/cache-$v" "$cli" extract --compiler=assembler --classpath="$tmp/out:$stdlib" --closure --out="$w/ir.json" "${args[@]}" > "$w/extract.txt" 2>&1; then
    python3 "$here/tools/lines.py" fail "$v" "$doc" "$w/extract.txt" >> "$tmp/lines.txt"
    return 1
  fi
  if ! ACHATES_CACHE="$tmp/cache-$v" "$cli" check --out="$w/manifest.json" "$w/ir.json" > "$w/check.txt" 2>&1; then
    echo "$v $doc check failed: $(tail -1 "$w/check.txt")" >> "$tmp/lines.txt"; return 0
  fi
  python3 "$here/tools/lines.py" doc "$v" "$doc" "$w/ir.json" "$w/manifest.json" >> "$tmp/lines.txt"
}

# A document that a variant cannot write: each of its entries alone (the label d1:<method name>).
alone() { local v="$1" doc="$2"; shift 2; local e n; for e in "$@"; do n="${e#r6b.P#}"; run_doc "$v" "$doc:${n%%(*}" "$e"; done; }

echo "== each variant on the three documents"
: > "$tmp/lines.txt"
for v in control "${short[@]}"; do
  run_doc "$v" d0 "${d0[@]}"
  run_doc "$v" d1 "${d1[@]}" || alone "$v" d1 "${d1[@]}"
  run_doc "$v" d3 "${d3[@]}" || alone "$v" d3 "${d3[@]}"
done
if python3 "$here/tools/lines.py" compare "$here/expected/reading.txt" "$tmp/lines.txt"; then :; else fails=1; fi
[ "$fails" = 0 ] && echo "M6-F6b review: all ok" || echo "M6-F6b review: FAILED" >&2
exit $fails
