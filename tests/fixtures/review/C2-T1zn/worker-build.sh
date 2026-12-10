#!/usr/bin/env bash
# Forward preparation and every worker call through the checkout's checked Lake route.
set -eu
[[ $1 == --root ]]
shift 2
if [[ -n ${C2_REVIEW_COVER_LOCK:-} && ${1:-} == -C && ${3:-} == build && $2 == */worker-*/javac/d0000 ]]; then
    live="${2%/worker-*}/packages/javac/d0000"
    "$C2_REVIEW_CHECKOUT/scripts/lake.sh" --root "$C2_REVIEW_CHECKOUT" -C "$live" env true
fi
if [[ ${1:-} == -C && ${3:-} == build && ${2##*/} == c0002 && ${2%/*} == */javac ]]; then
    if [[ -n ${C2_REVIEW_REWRITE:-} ]]; then
        cp "$C2_REVIEW_REWRITE" "$C2_REVIEW_CHANGING_UNIT/Funs.lean"
    elif [[ -n ${C2_REVIEW_FIRST_LOCK:-} ]]; then
        # Build the same live unit through stock Lake while its snapshot is being validated.
        "$C2_REVIEW_CHECKOUT/scripts/lake.sh" --root "$C2_REVIEW_CHECKOUT" -C "$C2_REVIEW_CHANGING_UNIT" build Types
    fi
fi
exec "$C2_REVIEW_CHECKOUT/scripts/lake.sh" --root "$C2_REVIEW_CHECKOUT" "$@"
