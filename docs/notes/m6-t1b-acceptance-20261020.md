# M6-T1b: renewed lane-T acceptance, 2026-10-20

The branch resumed at `d0d36d58b` after main's R12 history-independent test
repair, merged at `6c5698e0`. Initial lane checks: nproc 4, cpuset `0,2,4,6`;
quota `400000 100000`, memory `7516192768` (7 GiB). No other timed command
ran beside these sequential foreground commands. No budget, cap, input count,
quiet CPU, comparison, fixture or hook was changed.

## Merge and separate rule 5 record

Main `c57fc6be5` merged at `5815afc22`. The one role-owned conflict combines
the class-name requirement with main's closed-tree variant predicate;
[the hunk-by-hunk record](m6-t1b-merge.md) explains both texts. No other
resolution was needed. The merge hook passed T0: W59.3 s, C90.3/f1.01,
judged89.3/240 CPU s, all rows ok.

`git diff main -- STATUS.md` adds only this branch's own implementation and
reviewer-prerequisite records. No removed line was restored. The separate
reading commit is `5e8c5a9a1`; its item 11 command completed quietly in
155.559 s, and its hook passed T0: W11.5 s, C7.8/f1.01,
judged7.7/240 CPU s. The first, pre-merge item 11 command passed with exit 0
in 171.533 s. Both commands ran once, in the foreground.

## Acceptance on 5e8c5a9a1

| Command | Result |
|---|---|
| Item 11 root command before the separate rule 5 commit | Completed quietly, W155.559 s; normal commit hook passed |
| `./gradlew -q :frontend:kotlin:test :frontend:own:test` | PASS, exit 0, W3.440 s; 15 Kotlin + 432 ownership tests, no failures/errors/skips |
| R12: `scripts/gate.sh --prove-t0-key` | PASS, exit 0, W367.941 s; install equality and history-free scratch tests |
| R12: `scripts/gate.sh --check-gradle-reads` | PASS, exit 0, W9.892 s; declared reads checked |
| R12: `scripts/gate.sh --prove-gradle-lock` | PASS, exit 0, W83.829 s; eight locked rounds, 0 failed builds / 0 incomplete cache entries |
| `bin/achates mutate --check-planting --one-per-path --tier quick` | PASS, exit 0, W162.198 s; all eight selected paths ok |
| One foreground `make gate` | PASS, exit 0; all 130 check rows / 106 review sets ok, 23 memoized; W586.4/600 s; C1814.4, f1.04, judged1732.9/2400 CPU s, Q4/1; no cap or limit failure |
| Item 11 root command before the final STATUS commit | PASS, exit 0, W0.695 s |

Every acceptance command ran alone in the foreground, once, in this order.
R12's three commands were separate invocations; all three completed. Their
wall times sum to 461.662 s. The Kotlin reports hold 10 ordinary and five
gate-tagged tests; ownership holds 432. No lifter producer was activated.

## The earlier R12 blocker is closed

The failure at `d0d36d58b` remains recorded in
[m6-t1b-lane-t.md](m6-t1b-lane-t.md) and its saved XML. It is historical,
not an open acceptance blocker. Main's repair supplies exactly the former
historical source archives from content-keyed test resources, so the
history-free scratch no longer needs objects from Git history. The successful
`--prove-t0-key` run also printed neither of the former empty-CONTROL
permission diagnostics. All three R12 commands passed on this merged tree.

The lock proof's unchanged, unjudged comparison without the lock reported
one round with a failed build and two incomplete entries. The judged eight
locked rounds reported zero and zero. No lock assertion was loosened.

## R6: planting, not a kill-rate run

Snapshot: `c58f9e27f45da0cfc88ba00b0e7c77bd9ce1e370d7786a762a03fc008b4ff7f0`.
The same eight paths passed: runtime replace-def, structure IR rewrite,
emitter Lean rewrite, lift/own/emit Java patch, JDK replace-def and IR-reader
Java patch. Java-patch `status=survived` describes the apply/compile/dump
planting check; changed counts were 654, 17, 111 and 141. The structure and
Lean rewrites were caught on 86 and 4 respectively. No catalog count changed.

## One gate

The foreground gate ran once, 12:23:14–12:33:01 UTC. Wrapper wall time was
587.037 s; the tier's own table ends:

```text
total ok wall=586.4 budget=600 limit=1800.0 C=1814.4 f=1.04 judged=1732.9 Q=4/1 S=2400.0
```

All 130 check rows / 106 review sets are ok, 23 memoized. No set exceeded its
cap, no step was cancelled or ended by the wall limit, and no gate was rerun.
The table's judged CPU is authoritative; its printed factor is rounded.

All 1,932 IR documents and manifests and 9,988 Lean modules equal their
goldens. The differential passed 14,212/14,212 methods in 1,350 units,
2,809,751 rows, zero mismatches, timeouts or crashes (all method results
memoized). Evidence passed 12,375/12,375 judgments; all 1,932 evidence files
equal. The prerequisite sets pass: M5-T2a, M5-T2c, M5-F4, M6-T1a and M6-T1b.

Host load at gate start/end: `9.29 7.39 6.24` / `7.86 11.15 9.14`.
Intermediate samples and their UTC times are in `gate-load.tsv` beside the
complete table. The gate finished before the first 600-second long-run
sample would be due. Its probe readings are retained in the table.

## Evidence and handoff

[The data directory](m6-t1b-acceptance-20261020/) holds compressed complete
command outputs, command/exit/timing/load JSON, and the full gate table.
T1 output is retained here within the builder-trusted notes allowlist;
`docs/runs/` belongs to triage. The prior gate and failure records remain.

The reviewer prerequisite and its O1–O4 remain byte for byte in the review
request. The requested diff is `main...M6-T1b`, implementing PLAN D12,
6.1/6.2 and 7; ir-spec 6a and 7; ownership 3 and 7; value-format 5 and 7.
Round 1 is next. Its affected deep remains the later stack's under the
approved stack rule, after review; none ran in this session.

No new native-trace occurrence arose in the merge/status prerequisites,
acceptance or gate. The earlier lane-S occurrence remains in the old note.
After the final STATUS edit, item 11 ran once in the foreground: PASS, exit 0,
W0.695 s. Its log and timing JSON are retained alongside the acceptance data.
The normal hook's T0 decides the final commit.
