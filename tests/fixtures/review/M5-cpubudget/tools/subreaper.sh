#!/usr/bin/bash
# A helper of reviewer step 0, round 3 (not a fixture): F9's load-bearing mechanic, measured in this container.
#
# Revision 3's B0/B4 say a tier runs under a SUPERVISOR that is a child subreaper (a separate process, with a pipe for the verdict),
# and that the tier's bash finds its processes as "the SUPERVISOR's descendants".  This script checks that claim against the kernel:
#   * a "step" (a child bash) setsid's a long sleeper into its own session and EXITS, orphaning the sleeper;
#   * the tier then reads the sleeper's new parent and walks the process tree from the supervisor and from itself.
# It runs the real design shape (supervisor forks the tier bash as a SEPARATE child) and, for contrast, a plain bash tier with no
# supervisor.  The architect's docs/notes/plan-change-3-r3.md section 6 used python execv (supervisor == tier bash); this runs the
# fork shape, which is what B4's "one way" describes.
#
#   bash tools/subreaper.sh
#
# Expected (expected/step0-r3.txt):
#   * with the supervisor: the orphan reparents to the SUPERVISOR; the walk from the supervisor FINDS it; the walk from the tier
#     bash MISSES it (so the builder must root the walk at the supervisor, not the tier -- a check for the reviewer step on the diff);
#   * without a supervisor: the orphan reparents to PID 1 (tini) and both walks MISS it (today's gap, which F9 closes).
set -u
d="$(mktemp -d)"; trap 'kill $(cat "$d"/*.pid 2>/dev/null) 2>/dev/null; rm -rf "$d"' EXIT

cat > "$d/step.sh" <<'STEP'
#!/usr/bin/bash
setsid /usr/bin/bash -c 'echo $$ > "$1"; exec /usr/bin/sleep 4321' _ "$1" >/dev/null 2>&1 </dev/null &
exit 0
STEP

cat > "$d/tier.sh" <<'TIER'
#!/usr/bin/bash
sup=$PPID; me=$$; pf="$1"; rm -f "$pf"
/usr/bin/bash "$(dirname "$0")/step.sh" "$pf"
for i in $(seq 1 30); do [ -s "$pf" ] && break; /usr/bin/sleep 0.1; done
read -r sleeper < "$pf"; /usr/bin/sleep 0.4
read -r _ _ _ spar _ < <(sed -E 's/\([^)]*\)/X/' "/proc/$sleeper/stat")
echo "  sleeper=$sleeper parent=$spar  supervisor=$sup  tier=$me  (parent==supervisor: $([ "$spar" = "$sup" ] && echo yes || echo no))"
declare -A par
for p in /proc/[0-9]*; do pid=${p#/proc/}; st=$(sed -E 's/\([^)]*\)/X/' "$p/stat" 2>/dev/null) || continue; set -- $st; par[$pid]=$4; done
walk(){ local seen=" $1 " grew=1 pid; while [ $grew = 1 ]; do grew=0; for pid in "${!par[@]}"; do [[ $seen == *" ${par[$pid]} "* && $seen != *" $pid "* ]] && { seen+="$pid "; grew=1; }; done; done; [[ $seen == *" $sleeper "* ]] && echo FOUND || echo MISSED; }
echo "  walk from supervisor: $(walk "$sup")   walk from tier: $(walk "$me")"
kill "$sleeper" 2>/dev/null
TIER

echo "== with the supervisor (python3 -I -S, prctl PR_SET_CHILD_SUBREAPER=36, forks the tier bash as a separate child):"
/usr/bin/python3 -I -S -c '
import ctypes, os, sys
libc = ctypes.CDLL(None, use_errno=True)
assert libc.prctl(36, 1, 0, 0, 0) == 0
pid = os.fork()
if pid == 0:
    os.execv("/usr/bin/bash", ["bash", "--noprofile", "--norc", sys.argv[1], sys.argv[2]])
os.waitpid(pid, 0)' "$d/tier.sh" "$d/a.pid"

echo "== without a supervisor (a plain bash tier):"
/usr/bin/bash --noprofile --norc "$d/tier.sh" "$d/b.pid"
echo "  (PID 1 is $(tr '\0' ' ' < /proc/1/cmdline))"
