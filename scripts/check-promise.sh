#!/usr/bin/env bash
# Verifies docs/promise/*.md against docs/promise/APPROVED.lock. Warns while the lock is absent (before the M3
# approval); fails when a promise file differs from what a person approved.
set -euo pipefail
lock="docs/promise/APPROVED.lock"
if [ ! -f "$lock" ]; then echo "WARN: $lock absent; promise package not yet approved (expected before M3)"; exit 0; fi
fail=0
for f in docs/promise/*.md; do
  want=$(grep -E "^[0-9a-f]{64}  $f$" "$lock" | cut -d' ' -f1 || true)
  have=$(sha256sum "$f" | cut -d' ' -f1)
  if [ -z "$want" ]; then echo "FAIL: $f is not in the lock (needs a person's approval)"; fail=1
  elif [ "$want" != "$have" ]; then echo "FAIL: $f changed since approval (needs a person's approval)"; fail=1; fi
done
grep -q '^Approved-By:' "$lock" || { echo "FAIL: the lock has no Approved-By line"; fail=1; }
exit $fail
