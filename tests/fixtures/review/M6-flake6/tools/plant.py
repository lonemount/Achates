#!/usr/bin/python3
"""A helper of run.sh --fixed (not a fixture): sketch repairs of F1 to F5 in a copy of the files the checks read, so that each
check is shown to ask for something that the harness can do. Usage: plant.py <copy root>. Each repair is an exact replacement of
text of the branch: F1 to F3 of round 1 (812b08c44), F4 and F5 of round 2 (5783f689e, where F1 to F3 are repaired). The copy's
round is read from scripts/gradle-env.sh (round 2 defines achates_gradle_locked_run) and scripts/gate.sh (round 3, where F4 and F5
are repaired in 8b1f57cfe, defines bg_print_output), and only that round's repairs are applied, each to a text that must be in the
copy exactly once; otherwise it is an error (the copy is then not the branch's, and --fixed says so). Round 3 found nothing, so a
round-3 copy gets no repair; plant.py only asks that the texts of round 2's two repairs are there, once each.
These are sketches for the check's power, not the repair the builder must write.
  F1  scripts/gate.sh's gradle_build and scripts/deep-verdict.sh take the checkout's lock through achates_gradle_serialize (the
      bounded wait that names the holder) instead of an unbounded `flock -o`.
  F2  bg_end's cancel path and bg_cleanup print the slot's saved stall diagnostic before the step's row.
  F3  _achates_gradle_lock_holder, when /proc/locks names no live holder, finds the open file description that holds the lock
      from the `lock:` lines of /proc/<pid>/fdinfo/<fd>, and names that process.
  F4  scripts/deep-verdict.sh runs itself again through achates_gradle_locked_run with ACHATES_GRADLE_LOCKED=1, so whichever way
      achates_gradle_locked_run goes (lock taken, held already, no flock) the second run goes to the verdict.
  F5  bg_end's ordinary route marks the saved dump printed only when the log it just printed still holds as many dumps as the
      .diagnostic; otherwise it prints the .diagnostic (bg_diagnostic).
"""
import pathlib
import sys

root = pathlib.Path(sys.argv[1])
round2 = "achates_gradle_locked_run()" in (root / "scripts/gradle-env.sh").read_text()
round3 = round2 and "bg_print_output() {" in (root / "scripts/gate.sh").read_text()
build_cmd = "./gradlew -q build && bash scripts/gate.sh --check-gradle-reads"
plants_r1 = [
    ("scripts/gate.sh",
     "gradle_build=(flock -o . env ACHATES_GRADLE_LOCKED=1 bash -c '%s')" % build_cmd,
     "gradle_build=(sh -c '. scripts/gradle-env.sh && achates_gradle_serialize \"$PWD\" bash -c \"%s\"; exec bash -c \"%s\"')"
     % (build_cmd, build_cmd)),
    ("scripts/deep-verdict.sh",
     '  exec flock -o "$project" env ACHATES_GRADLE_LOCKED=1 bash "$root/scripts/deep-verdict.sh" --project "$project" "$@"\n',
     '  . "$root/scripts/gradle-env.sh"; achates_gradle_serialize "$project" bash "$root/scripts/deep-verdict.sh" --project "$project" "$@"\n'
     '  exec env ACHATES_GRADLE_LOCKED=1 bash "$root/scripts/deep-verdict.sh" --project "$project" "$@"\n'),
    ("scripts/gate.sh",
     '      kill_tree "$pid"; wait "$pid" 2>/dev/null\n      add_row "$name" "cancelled" "-" "-"; return 0\n',
     '      kill_tree "$pid"; wait "$pid" 2>/dev/null\n'
     '      [ ! -f "$slot.diagnostic" ] || { echo "== $name (cancelled; its stall diagnostic)"; cat "$slot.diagnostic"; }\n'
     '      add_row "$name" "cancelled" "-" "-"; return 0\n'),
    ("scripts/gate.sh",
     '      [ -f "${f%.pid}.done" ] || { read -r p < "$f"; kill_tree "$p"; wait "$p" 2>/dev/null; }\n',
     '      [ -f "${f%.pid}.done" ] || { read -r p < "$f"; kill_tree "$p"; wait "$p" 2>/dev/null;'
     ' [ ! -f "${f%.pid}.diagnostic" ] || cat "${f%.pid}.diagnostic"; }\n'),
    ("scripts/gradle-env.sh",
     "  fi\n  printf '%s\\n' 'pid unavailable command unavailable'\n}\n",
     "  fi\n"
     "  if [ -n \"$_agl_identity\" ]; then\n"
     "    for _agl_info in $(grep -l -s -E \"^lock:.*:$_agl_inode \" /proc/[0-9]*/fdinfo/* 2> /dev/null); do\n"
     "      _agl_pid=${_agl_info#/proc/}; _agl_pid=${_agl_pid%%/*}; _agl_fd=${_agl_info##*/}\n"
     "      [ \"$(stat -Lc '%d:%i' /proc/\"$_agl_pid\"/fd/\"$_agl_fd\" 2> /dev/null)\" = \"$_agl_identity\" ] || continue\n"
     "      _agl_command=$(tr '\\000\\n\\r' '   ' < /proc/\"$_agl_pid\"/cmdline 2> /dev/null)\n"
     "      printf 'pid %s command %s\\n' \"$_agl_pid\" \"${_agl_command:-unavailable}\"\n"
     "      return 0\n"
     "    done\n"
     "  fi\n"
     "  printf '%s\\n' 'pid unavailable command unavailable'\n}\n"),
]
marker = "'===== ACHATES STEP STALL DIAGNOSTIC ====='"
plants_r2 = [
    ("scripts/deep-verdict.sh",
     'achates_gradle_locked_run "$p" bash "$r/scripts/deep-verdict.sh"',
     'achates_gradle_locked_run "$p" env ACHATES_GRADLE_LOCKED=1 bash "$r/scripts/deep-verdict.sh"'),
    ("scripts/gate.sh",
     '  [ ! -f "$slot.diagnostic" ] || : > "$slot.diagnostic-printed"     # the dump is in the output just printed\n',
     '  if [ -f "$slot.diagnostic" ]; then\n'
     '    if [ "$(grep -cxF %s "$slot.out")" -ge "$(grep -cxF %s "$slot.diagnostic")" ]; then : > "$slot.diagnostic-printed"\n'
     '    else bg_diagnostic "$slot"; fi\n'
     '  fi\n' % (marker, marker)),
]
# round 3: the repairs of F4 and F5 (8b1f57cfe), which must be in the copy as the request states them; nothing is replaced
held_r3 = [
    ("scripts/deep-verdict.sh",
     'achates_gradle_locked_run "$p" env ACHATES_GRADLE_LOCKED=1 bash "$r/scripts/deep-verdict.sh"'),
    ("scripts/deep-verdict.sh", 'if [[ -z ${ACHATES_GRADLE_LOCKED:-} ]]; then'),
    ("scripts/gate.sh", 'echo "== $name (ran in the background)"; bg_print_output "$slot" "$name"\n'),
]
if round3:
    print("plant.py: a round-3 tree: no sketch repair (round 3 found nothing); the texts of round 2's repairs are there")
    for name, text in held_r3:
        if (root / name).read_text().count(text) != 1:
            sys.exit("plant.py: the repaired text is not in %s exactly once: %r" % (name, text[:80]))
    sys.exit(0)
print("plant.py: a round-%d tree: the sketch repairs of %s" % (2 if round2 else 1, "F4 and F5" if round2 else "F1 to F3"))
for name, old, new in (plants_r2 if round2 else plants_r1):
    path = root / name
    text = path.read_text()
    if text.count(old) != 1:
        sys.exit("plant.py: the text to replace is not in %s exactly once: %r" % (name, old[:80]))
    path.write_text(text.replace(old, new))
