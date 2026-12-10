# A helper of run.sh --fixed (not a fixture): writes a copy of scripts/gate.sh whose supervised prelude records the row of a failed
# processes check or probe check when it decides it (M5-cpubudget-f1, finding F1: TL1, "No row lives only in bash's memory"), in
# place of run_tier's add_row of INIT_FAILURE. The record is the one add_row writes (a count, then ROW and the four fields, each
# ended by NUL), written with the printf builtin, since record and add_row are defined after the prelude.
#   python3 fixed-prelude.py <gate.sh> <out.sh>
# Fails when a pattern is missing (gate.sh changed: then --fixed has nothing to show). A gate.sh whose prelude already records both
# rows and whose run_tier no longer adds INIT_FAILURE's (the builder's round-2 repair, b74249ba) is copied unchanged.
import sys

src = open(sys.argv[1]).read()
if (all("INIT_FAILURE=%s; printf '%%s\\0' 5 ROW %s FAILED - - >> \"$CONTROL/records\"" % (c, c) in src for c in ("processes", "probe"))
        and 'add_row "$INIT_FAILURE"' not in src):
    open(sys.argv[2], "w").write(src)
    sys.exit(0)


def edit(old, new):
    global src
    if src.count(old) != 1:
        sys.exit("fixed-prelude.py: the pattern is not in gate.sh exactly once: " + old.strip()[:70])
    src = src.replace(old, new)


row = "printf '%s\\0' 5 ROW {0} FAILED - - >> \"$CONTROL/records\""
edit("  processes_check || INIT_FAILURE=processes\n",
     "  processes_check || { INIT_FAILURE=processes; " + row.format("processes") + "; }\n")
edit('    probe_check && probe_reading "$PROBE_LOG" boundary || INIT_FAILURE=probe\n',
     '    probe_check && probe_reading "$PROBE_LOG" boundary || { INIT_FAILURE=probe; ' + row.format("probe") + "; }\n")
edit('    FAILED=1; add_row "$INIT_FAILURE" FAILED - -\n', "    FAILED=1     # its row was recorded when the prelude decided it\n")
open(sys.argv[2], "w").write(src)
