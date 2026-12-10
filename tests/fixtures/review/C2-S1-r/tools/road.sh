#!/usr/bin/env bash
# road.sh: PLAN section 14's road of milestone tokens, for the review sets that are shell or Python (C2-S1-r).
#
# A review set orders milestone tokens by the road (M0 to M8, then M12, M10, M11, M14, M13, M9), never by number
# (docs/fixture-format.md section 3.1). The road is written once, in the tool: the ROAD list of
# frontend/fixture/src/main/java/achates/fixture/Milestone.java (C2-T7a). This file holds no copy of it: road_load reads that line.
# A Java tool with the install on its class path calls achates.fixture.Milestone itself (review/M2-T6a's M2Goldens).
#
# The format states the same order in words, and the two must agree: road_load also reads the sentence of section 3.1 of
# docs/fixture-format.md ("The tokens are ordered `M0`, ..., `M9`, PLAN ...") and refuses a tool whose list is not the format's, so
# a set that follows the tool's road does not follow a wrong one. A set that reads the road here names three paths in its `reads`:
# this directory, frontend/fixture/src/main/java/achates/fixture/Milestone.java and docs/fixture-format.md.
#
# Sourced:
#   road_load <repo root>   reads the list into ROAD (the numbers, in the road's order); 1 and a line on stderr when either
#                           file is missing, the list cannot be read or repeats a number, or it is not the format's
#   road_on <n>             0 when M<n> is a token on the road (n as Milestone.parse takes it: 0, or digits with no leading zero)
#   road_pos <n>            prints the position of M<n>, from 0; 1 and nothing when it is off the road
#   road_before <a> <b>     0 when M<a> is before M<b> on the road; 1 when it is not
#   road_at_most <a> <b>    0 when M<a> is M<b> or before it; 1 when it is not
# road_before and road_at_most return 2, with a line on stderr, when either token is off the road or road_load has not run: a
# caller that reads the status as yes or no checks road_on first, so that a token off the road is refused (as Milestone refuses
# it) and never read as "later".
#
# Run: `bash road.sh <repo root>` prints the numbers on one line (review/M4-T3b's index3b.py reads it so).

ROAD=()

road_load() {
  local root="${1:-.}" src doc line list n seen=" " docline doclist
  src="$root/frontend/fixture/src/main/java/achates/fixture/Milestone.java"
  ROAD=()
  [ -f "$src" ] || { echo "road: no $src (the one place the road is written)" >&2; return 1; }
  line="$(LC_ALL=C grep -E '^[[:space:]]*private static final List<Integer> ROAD = List\.of\([0-9, ]+\);[[:space:]]*$' "$src")"
  [ -n "$line" ] && [ "$(printf '%s\n' "$line" | wc -l)" = 1 ] \
    || { echo "road: $src has no single line 'private static final List<Integer> ROAD = List.of(<numbers>);'" >&2; return 1; }
  list="${line#*List.of(}"; list="${list%%)*}"
  for n in ${list//,/ }; do
    [[ "$n" =~ ^(0|[1-9][0-9]{0,5})$ ]] || { echo "road: '$n' in the ROAD list of $src is not a token's number" >&2; ROAD=(); return 1; }
    [[ "$seen" != *" $n "* ]] || { echo "road: the ROAD list of $src names M$n twice" >&2; ROAD=(); return 1; }
    seen="$seen$n "; ROAD+=("$n")
  done
  [ "${#ROAD[@]}" -gt 0 ] || { echo "road: the ROAD list of $src is empty" >&2; return 1; }
  doc="$root/docs/fixture-format.md"
  [ -f "$doc" ] || { echo "road: no $doc (section 3.1 states the road)" >&2; ROAD=(); return 1; }
  docline="$(LC_ALL=C grep -m 1 -F 'The tokens are ordered `M' "$doc")"
  doclist="${docline#*The tokens are ordered }"; doclist="${doclist%%PLAN*}"
  doclist="$(printf '%s' "$doclist" | LC_ALL=C grep -oE '`M[0-9]+`' | tr -d '`M' | paste -sd ' ')"
  [ -n "$docline" ] && [ "$doclist" = "${ROAD[*]}" ] \
    || { echo "road: the tool's road (${ROAD[*]}) is not the one $doc states in section 3.1 (${doclist:-no 'The tokens are ordered' sentence})" >&2; ROAD=(); return 1; }
}

road_pos() {
  local i
  [[ "${1:-}" =~ ^(0|[1-9][0-9]{0,5})$ ]] || return 1
  for i in "${!ROAD[@]}"; do [ "${ROAD[$i]}" = "$1" ] && { echo "$i"; return 0; }; done
  return 1
}

road_on() { road_pos "${1:-}" > /dev/null; }

road_before() {
  local a b
  a="$(road_pos "${1:-}")" && b="$(road_pos "${2:-}")" || { echo "road: M${1:-} or M${2:-} is not a token on the road (${ROAD[*]})" >&2; return 2; }
  [ "$a" -lt "$b" ]
}

road_at_most() {
  local a b
  a="$(road_pos "${1:-}")" && b="$(road_pos "${2:-}")" || { echo "road: M${1:-} or M${2:-} is not a token on the road (${ROAD[*]})" >&2; return 2; }
  [ "$a" -le "$b" ]
}

if [ "${BASH_SOURCE[0]}" = "$0" ]; then
  road_load "${1:-.}" || exit 1
  echo "${ROAD[*]}"
fi
