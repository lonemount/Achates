#!/usr/bin/env bash
# M12-T9 review set, a helper (it judges nothing): scripts/tv-check.sh's stand-in on the deep worker's
# TV_VALIDATION seam. It accepts, and each call is one line of the file RVM_CALLS. With RVM_FAIL_UNIT set it
# refuses the package of that unit (the case `memo2`).
echo "tv-check $*" >> "$RVM_CALLS"
case " $* " in *"/${RVM_FAIL_UNIT:-no-such-unit}.manifest.json "*) printf 'refused\t<package>\tkernel\tstand-in\n'; exit 1 ;; esac
printf 'ok\tp.A#a()I\ntv-check: 1 accepted, 1 validated, 0 uncovered\n'
