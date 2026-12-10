#!/bin/sh
# The scratch prototype of docs/ownership.md for M4 (M4-T3a). From the repository root, in the agent image:
#   sh docs/notes/ownership-m4/run.sh            the cases, then 300 random documents (about 15 s), then the same under the leaf profile (M4-T16c)
#   sh docs/notes/ownership-m4/run.sh faults     the 22 planted faults of M4-T3a on 400 random documents each (about 6 min)
#   sh docs/notes/ownership-m4/run.sh leaf       the 7 planted faults of M4-T16c, on the cases and on 300 documents of the leaf profile (about 1 min)
# It needs python3 only; it writes nothing.
export PYTHONDONTWRITEBYTECODE=1
cd "$(dirname "$0")" || exit 1
if [ "$1" = leaf ]; then
  # a fault is found when the cases differ or the random documents give a finding; docs/notes/ownership-leaf.md says which harness finds which
  for mut in leafext leafsuper nocwfield nocwctor nocwlocal nocwcallee nocwdeep; do
    printf '%-12s cases: %-34s random: ' "$mut" "$(OWN_MUT=$mut python3 run_cases.py | tail -1)"
    OWN_MUT=$mut GEN_PROFILE=leaf python3 fuzz.py 1 300 8 2>&1 | grep '^findings\|Error' | tr '\n' ' '; echo
  done
  exit 0
fi
if [ "$1" = faults ]; then
  for mut in noaliasstore noaliasreturn norewrite nomovewrite nojoin nomaybenull nokillmove noindexok coverexact nokillassign \
             noctorexit noctorread noleak noaliasargs nowrittenclause nocallkill nocallwrite nofieldnull daunion nosccfix noleft nobase; do
    printf '%-16s' "$mut"; OWN_MUT=$mut python3 fuzz.py 1 400 8 2>&1 | grep '^findings\|Error' | tr '\n' ' '; echo
  done
  exit 0
fi
python3 run_cases.py && python3 fuzz.py "${1:-1}" "${2:-300}" "${3:-8}" && GEN_PROFILE=leaf python3 fuzz.py "${1:-1}" "${2:-300}" "${3:-8}"
