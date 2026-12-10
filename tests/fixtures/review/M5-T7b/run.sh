#!/usr/bin/env bash
# Reviewer check for M5-T7b, the security review of the container change (containers/). The review file M5-T7-container.md has the
# verdict; README.md says what the set reads. Usage:
#   tests/fixtures/review/M5-T7b/run.sh [<repo root>]     (default: the current directory)
# The property: the perimeter AppArmor profile allows every mount request that the perimeter check makes (the amendment's exact
# unshare line, util-linux 2.39.3, and the check's helper) and stays refused for every other form the README says it refuses.
# tools/mounts.py asks the pinned parser's own rule expressions (expected/exprs/<sha256 of the profile>.exprs) what Linux 6.14's
# AppArmor asks them; it never reads the profile's rules. Finding F1 (the propagation change of "/" is refused) is OPEN for the
# reviewed profile text only: the person decides to change the profiles or to decline them. Any other profile text must pass every
# request, and needs a pin (tools/fetch-parser.sh, then tools/pin.sh). Python only, well under a CPU second.
# With ACHATES_APPARMOR_PARSER set (a directory made by tools/fetch-parser.sh), every pin is also compared with the parser's output,
# and a profile text without a pin is judged with the live parser (and still fails until the reviewer pins it).
set -u
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
root="$(cd "${1:-.}" && pwd)"
command -v python3 > /dev/null || { echo "M5-T7b review: FAIL python3 is not on PATH" >&2; exit 1; }
[ -f "$root/containers/apparmor-perimeter" ] || { echo "M5-T7b review: FAIL no containers/apparmor-perimeter under $root" >&2; exit 1; }
rc=0
python3 "$here/tools/mounts.py" selftest "$here" || rc=1
profile="$root/containers/apparmor-perimeter"
if [ -n "${ACHATES_APPARMOR_PARSER:-}" ] && [ ! -f "$here/expected/exprs/$(sha256sum "$profile" | cut -d' ' -f1).exprs" ]; then
  # A text not yet pinned (a builder's fix): judge it with the live parser, write nothing here, and still fail: the reviewer pins it.
  live="$(mktemp -d)"; trap 'rm -rf "$live"' EXIT
  bash "$here/tools/pin.sh" --into "$live" "$root" && python3 "$here/tools/mounts.py" check "$profile" "$live"
  echo "FAIL no pin for this profile text (judged above with the live parser): the reviewer pins it in the next round"; rc=1
else
  python3 "$here/tools/mounts.py" check "$profile" "$here/expected/exprs" || rc=1
  if [ -n "${ACHATES_APPARMOR_PARSER:-}" ]; then bash "$here/tools/pin.sh" --compare "$root" || rc=1; fi
fi
if [ "$rc" = 0 ]; then echo "M5-T7b review: ok"; else echo "M5-T7b review: FAIL"; fi
exit "$rc"
