# M6-T1c: lane-T prerequisite stop, continuation 4

Builder-trusted, 2026-10-21. Starting HEAD
`6c99c427a368356f85e0ea2382a421b8c0b7423c`, clean on entry. This session
is limited to the person's lane-T checks before round 1 and repairs no
finding. It stops at the prerequisite check; the overall task stays in
progress.

## Owner handoffs and the additional unresolved finding

Every explicitly enumerated owner step is committed and an ancestor of HEAD:

| Step | Commit |
|---|---|
| Builder-trusted F1 repair | `45a19b77f` |
| Builder F3 rebase | `e8afd2a6a` |
| Triage evidence after F1 | `99ca50bde` |
| Reviewer re-pins | `3a8caeff9` |
| Builder-trusted F4 repair | `da5f0e096` |
| Post-C1-N1 merge step (1), record | `73d14e371`, `bd3e09bc1` |
| Post-C1-N1 merge step (2), record | `2c015f04b`, `5fcc7c8ab` |
| Post-C1-N1 reviewer step (3) | `6c99c427a` |

The brief also says to check that none left a finding open except F2.
That condition fails. F1's own STATUS handoff, the review request's
"F1 repaired before round 1", and `m6-t1c-f1.md`'s "Separate owner finding"
record the independent CLI gate-test failure:

```text
NearMissCommandTest.allRecipesRejectWithOnlyIntendedCodeAndControlsAcceptUnderAllCompilers
seed 1, count 11, features m4
Kotlin gen.G0003#probe()[I: expected NULL_ELEMENTS, actual ACCEPTED
Kotlin gen.G0004#probe(Lgen/G0004Box;)V: expected NULLABLE_FIELD, actual ACCEPTED
```

**Owner: the untrusted builder, generator recipes.** No new reproduction is
run. Read-only inspection confirms that
`generator/src/main/java/achates/gen/NearMissPrograms.java` and
`frontend/cli/src/test/java/achates/cli/NearMissCommandTest.java` are unchanged
between F1's committed repair and starting HEAD:

```text
git diff 45a19b77f HEAD -- generator/src/main/java/achates/gen/NearMissPrograms.java frontend/cli/src/test/java/achates/cli/NearMissCommandTest.java
# no output
```

The Kotlin `null-elements` recipe still returns `null` as `IntArray?`
(lines 38–40); the `field-nonnull` recipe still stores `null` into an
`IntArray?` field (lines 41–43, 115–117). Their last source commit is
`7d00dceab` (M4). KN5 and ownership 5.0/6.2 allow both nullable boundaries;
these recipes no longer establish the claimed violation. The exact CLI
comparison is unchanged and gate-tagged. There is no committed repair or
closure after F1. The reviewer re-pin and merge-step handoffs do not close
this separate finding.

F2 remains explicitly non-blocking. The already-recorded RunCatalog Kotlin
jar filter is a separate deep planting stop; the reviewer records that no
gate set plants through that harness. Neither finding is repaired here.

## Lane and reverted merge attempt

Confirmed nproc 4, cpuset `0,2,4,6`, cpu.max `400000 100000`, memory.max
`7516192768` (7 GiB). No other timed workload ran beside the root command
in this container. Initial host load was `4.22 4.13 5.66`.

Main advanced from last merged `17ba31bc2` to
`0b85f44a971be27cfc909eb40cf2e0176dcb6feb` (Merge M6-T2b). The prescribed
merge-tree command exited 0, naming only tree
`22534c8909486f602e4995f109ccdb9edd5b9490`, with no conflicted file.
An automatic, uncommitted merge was begun before the separate generator
finding was noticed. Its staged tree exactly equalled that preview.

The foreground item-11 root command on that uncommitted tree completed:
`./gradlew -q -Pachates.t0=true test :frontend:cli:installDist`, **PASS,
exit 0, W175.062 s**, no MutationNativeTraceTest stop. Its fast-test result
does not close the gate-tagged near-miss finding. Once the command ended,
`git merge --abort` restored HEAD, index and every tracked file to the
starting commit. No merge was committed and no source was hand-edited.

The provisional STATUS reading on the uncommitted tree found 35 branch
additions, zero deletions, and no line main removed and the union driver
restored. The retained `lane-t4-rule5-status.diff.gz` and `lane-t4-rule5.json`
are labelled provisional: no post-merge audit commit is claimed or due
after the abort. Command/timing/load records and prerequisite commit
inventory are `m6-t1c-data/lane-t4-*`.

## Acceptance and handoff

| Command | Result |
|---|---|
| `scripts/gate.sh --prove-keys` (R12) | Not run: unresolved prerequisite |
| `make gate` | Not run: unresolved prerequisite |
| `AFFECTED=1 make deep` | Not run: remains after approval |

No new gate result, reviewer verdict, activation or Done state is claimed.
STATUS records the blocker under Tasks in progress; the review request
keeps first line `status: requested`, range `main...M6-T1c`, implemented
sections and every prior reviewer record. No fixture, golden, pin,
comparison, budget, probe, governance or product source is edited.

The next owner step is the builder's repair of the two Kotlin recipes
from the text, retaining the exact verdict comparison, with a committed
passing result and closure. Then lane T rechecks every prerequisite and
main, runs R12 and the once-only gate, and records their actual results
before round 1. No push.

## Commit checks

After the final STATUS edit, the required item-11 root command runs once
in the foreground, followed by the ordinary commit hook's `make t0`.
Their results are recorded below; no hook bypass is permitted.

The provisional raw diff is retained as byte-preserving gzip because diff
context holds trailing spaces; decompression was checked against the original.

After the final STATUS edit, the exact item-11 foreground root command
**PASS, exit 0, W171.261 s**, with no MutationNativeTraceTest stop and no
new M6-flake3 occurrence. Record: `m6-t1c-data/lane-t4-final-root.{json,log}`.
The fast-test command does not run the gate-tagged failing comparison,
so this result leaves the generator finding open. A standalone foreground
`make t0` and the ordinary commit hook follow; neither changes the
prerequisite stop or runs R12/the gate.

Standalone foreground **`make t0` PASS, exit 0, total ok**: tier wall
7.8/180 s, raw C9.4 CPU s, f1.03, judged9.2/240 CPU s, Q4/1; every row
ok, no native-trace stop. Command wall 8.391 s. Full table/output and
command/load record: `m6-t1c-data/lane-t4-t0.log.gz` and `lane-t4-t0.json`.
The log is byte-preserving gzip, checked by decompression. The ordinary
pre-commit hook still runs its own `make t0` and decides the commit.

During commit checks main advanced again to `56ca80397`, through two
`agents/models.toml`-only commits (`ad0d18aac`, `56ca80397`). No generator
recipe or CLI comparison changed there either. The prerequisite stop still
applies; main is not merged in this stopped session.
