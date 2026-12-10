#!/usr/bin/bash
# A helper of run.sh check 8 (b) and (c) (not a fixture): a bash between the supervisor and gate.sh. The supervisor starts it as it
# starts gate.sh (`wrap.sh --supervised <control> <tier>`, after sourcing the environment file, which sets M5CB_GATE); it runs
# M5CB_GATE as its child, not by exec. gate.sh's parent is then this bash, so the orphan of gate.sh's processes check is adopted by
# the supervisor, not by the parent that the check looks for: the real processes check fails, and the prelude decides the row
# `processes FAILED`.
/usr/bin/bash --noprofile --norc "$M5CB_GATE" "$@"
