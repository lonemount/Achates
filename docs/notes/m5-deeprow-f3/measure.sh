#!/usr/bin/env bash
# Run from the worktree root. Each differential command is foreground and selects one method.
set -u
phase=${1:?before or after}
case "$phase" in before|after) ;; *) exit 2 ;; esac
failed=0
log="docs/notes/m5-deeprow-f3/$phase.log"
: > "$log"
measure() {
  local source=$1 method=$2 profile
  for profile in quick deep; do
    printf '\ncommand: bin/achates diff --method %s --profile %s --seed 20260930 --generated 0 %s\n' "$method" "$profile" "$source" >> "$log"
    TIMEFORMAT='time: wall=%R user=%U system=%S'
    { time bin/achates diff --method "$method" --profile "$profile" --seed 20260930 --generated 0 "$source"; } >> "$log" 2>&1
    local result=$?
    printf 'exit: %s\n' "$result" >> "$log"
    printf '%s %s %s exit=%s\n' "$phase" "$method" "$profile" "$result"
    if [ "$result" != 0 ]; then failed=1; fi
  done
}
for lang in java kotlin; do
  owner=RecursionArray
  ext=java
  if [ "$lang" = kotlin ]; then owner=RecursionArrayKt; ext=kt; fi
  source="tests/fixtures/$lang/tricky/RecursionArray.$ext"
  for sig in 'fill([III)V' 'sumFrom([II)I' 'reverse([III)V' 'sumRange([III)I' 'ping([II)V' 'pong([II)V' 'copyRec([I[II)V'; do
    measure "$source" "tricky.$owner#$sig"
  done
done
measure tests/fixtures/review/M4-T1c/Casts.java 'review.Casts#rows([[I)I'
measure tests/fixtures/review/M4-T3a/Paths.java 'review.Paths#moveThenWrite([[I)V'
measure tests/fixtures/review/M4-T3a/Calls.java 'review.Calls#fillRec([II)V'
for sig in 'viaIndexLocal([[II)V' 'moveThenCall([[II)V' 'twoLevels([[[III)V'; do
  measure tests/fixtures/review/M4-T3a/WriteBackIndex.java "review.WriteBackIndex#$sig"
done
exit "$failed"
