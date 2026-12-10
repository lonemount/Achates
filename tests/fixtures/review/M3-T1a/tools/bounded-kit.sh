# Sourced by the run.sh of the sets that run the kit's JVM comparison (docs/notes/ir-spec-check-m3/src/achates/lift/Harness.java):
# review/M3-T1a, review/M3-T1c and review/M6-flake8. C2-T1zs: the comparison draws each argument inside the range that the
# method's header states (tools/Bounds.java). The kit is not the reviewer's to edit, so the sets compile a copy of Harness.java
# with one line changed: the inputs that `compare` has drawn for a method pass through Bounds.within. Nothing else of the kit changes.
#
#   bounded_kit <kit dir> <scratch dir>     sets the array kitsrc: the kit's sources, the changed Harness.java in place of the kit's.
#                                           Returns 1 when the line is not there exactly once (the kit changed: read Bounds.java again).
bounded_kit() {
  local kit="$1" out="$2" f
  local old='for (Object[] in : inputs(pt, rnd, limit, bound, cache)) {'
  local new='for (Object[] in : Bounds.within(id, pt, inputs(pt, rnd, limit, bound, cache))) {'
  kitsrc=()
  [ "$(grep -cF "$old" "$kit/Harness.java")" = 1 ] || return 1
  mkdir -p "$out" || return 1
  # one line differs, and it is the new one
  awk -v old="$old" -v new="$new" '{ i = index($0, old); if (i) $0 = substr($0, 1, i - 1) new substr($0, i + length(old)); print }' "$kit/Harness.java" > "$out/Harness.java" || return 1
  [ "$(diff "$kit/Harness.java" "$out/Harness.java" | grep -c '^[<>]')" = 2 ] && [ "$(grep -cF "$new" "$out/Harness.java")" = 1 ] || return 1
  for f in "$kit"/*.java; do
    [ "${f##*/}" = Harness.java ] || kitsrc+=("$f")
  done
  kitsrc+=("$out/Harness.java")
}
