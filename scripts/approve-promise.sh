#!/usr/bin/env bash
# PEOPLE ONLY. Records your approval of the promise package in docs/promise/APPROVED.lock, after you have read
# docs/promise/*.md and both reviews of them. Agents must never run this.
set -euo pipefail
[ -z "${ACHATES_IN_CONTAINER:-}" ] || { echo "run this on the host, not in the agent image" >&2; exit 1; }
drafts="$(grep -l '^DRAFT' docs/promise/*.md 2>/dev/null || true)"
if [ -n "$drafts" ]; then
  printf 'Still marked DRAFT:\n%s\n' "$drafts"
  read -r -p "Approve anyway (e.g. proof-templates.md before M8)? [y/N] " ok
  [ "$ok" = y ] || [ "$ok" = Y ] || exit 1
fi
read -r -p "Your name (recorded as approver): " who
{ for f in docs/promise/*.md; do sha256sum "$f"; done; echo "Approved-By: $who"; echo "Approved-On: $(date -u +%F)"; } > docs/promise/APPROVED.lock
echo "Wrote docs/promise/APPROVED.lock. Commit it with the trailer: Role: human"
