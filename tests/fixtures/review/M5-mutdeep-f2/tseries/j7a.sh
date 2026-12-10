#!/usr/bin/env bash
# Reviewer step 2 (M5-mutdeep-f2): J7 (a), a case's root moved to another mount. In MutationDomainTest's
# tempGrantAndReadableLowerCannotBeWrittenRenamedLinkedOrTruncated, the denied store is made beneath /dev/shm (tmpfs) in place of the
# case's directory beneath /var/tmp; the test's one-store assertion (the third note of 2026-10-14, J7's class) must fail it. One Gradle
# run of that class with --no-build-cache, then the test restored and `git status` clean.
#   bash tests/fixtures/review/M5-mutdeep-f2/tseries/j7a.sh <output directory>      (from the worktree's root)
set -uo pipefail
CO=$(pwd -P); OUT=${1:?output directory}; mkdir -p "$OUT"
F=$CO/frontend/cli/src/test/java/achates/cli/MutationDomainTest.java
status() { git status --short -- . ':!tests/fixtures/review/M5-mutdeep-f2'; }
[ -z "$(status)" ] || { echo "the worktree is not clean"; status; exit 2; }
before=$(sha256sum < "$F")
trap 'git -C "$CO" checkout -q -- "$F"' EXIT
python3 - "$F" <<'EOF'
import sys
p = sys.argv[1]
t = open(p).read()
old = 'Path owner = Files.createDirectory(scratch.resolve("owner")), store = Files.createDirectory(scratch.resolve("store")), lower = Files.createDirectory(scratch.resolve("lower"));'
new = 'Path owner = Files.createDirectory(scratch.resolve("owner")), store = Files.createTempDirectory(Path.of("/dev/shm"), "rv2-J7a-store-"), lower = Files.createDirectory(scratch.resolve("lower"));'
assert t.count(old) == 1, "the case's roots line"
open(p, "w").write(t.replace(old, new))
EOF
./gradlew :frontend:cli:test --tests 'achates.cli.MutationDomainTest' --no-build-cache --console=plain > "$OUT/j7a.log" 2>&1; x=$?
git -C "$CO" checkout -q -- "$F"; trap - EXIT
after=$(sha256sum < "$F")
cp "$CO"/frontend/cli/build/test-results/test/TEST-achates.cli.MutationDomainTest.xml "$OUT/" 2>/dev/null
echo "gradle exit $x"
grep -E 'tempGrantAndReadable.*FAILED|MutationDomainTest > .* FAILED|BUILD (SUCCESSFUL|FAILED)' "$OUT/j7a.log" | head -5
grep -o 'AssertionFailedError: expected: <[^>]*> but was: <[^>]*>' "$OUT/TEST-achates.cli.MutationDomainTest.xml" 2>/dev/null | head -2
python3 -c 'import glob, shutil; [shutil.rmtree(p) for p in glob.glob("/dev/shm/rv2-J7a-store-*")]'
[ "$before" = "$after" ] && [ -z "$(status)" ] && echo "restored" || { echo "NOT restored"; status; }
