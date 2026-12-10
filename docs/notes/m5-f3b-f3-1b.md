# M5-F3b-f3 — builder step 1b (2026-10-12)

Continue trusted implementation `5404c6f2`; builder claim `be4545eb`. The
authoritative step is `git show M5-F3b-f2:plan/M5-tasks.md`, M5-F3b-f3 step
1b. The operator directs this step to refresh the five listed stale patches,
check the catalog selection again in the foreground, and commit without a
gate. The whole task remains in progress for the trusted gate/review session.

## Original mistakes retained

Each catalog entry and its old hunk were read before editing. No catalog
meaning or suite changed.

| Patch | Original mistake and refresh |
|---|---|
| `lift-const-d2-writer-scan-reachable-only` | Keep the same entry-id capture, reachability walk and writer filter. Move the insertion's context to the new `candidates` overload that actually prepares the entries. |
| `lift-const-d3-handler-allowed` | Keep both original handler-check removals. The second hunk's context now names the new crash-form catch; neither catch is mutated. |
| `lift-const-d4-loader-defines-classpath` | Keep the original `World` provider and additional definitions in `OnlyD`. Carry its existing added `World` parameter through the new forwarding `read` overload to the worker overload. Keep all API-answer and crash handling. |
| `lift-const-d4-loader-reused` | Keep the original shared loader, candidate map and caller-thread execution. Refresh context for the `Problem` field and the worker's API-answer cell. All added operations are the original ones. |
| `lift-const-d4-all-fields-not-fixed` | Keep the original requested-field collection/filter and scan deferral until that collection is known. The scan now returns `Refusal.Scan`, so move that result with the scan and make the existing post-`verifier.require` guard read its retained throwable. The same object reaches the same crash factory; the guard is not removed or weakened and the scan still runs once. |

These are adaptations of the original mutations to their new source shapes,
not additional planted mistakes. No patch needs a different mutant or an
architect decision. Production source, fixtures, expected results and review
sets are untouched.

## Check and comparison

The entire catalog is walked in catalog order. Select only `java-patch`
entries whose `+++ b/` paths intersect `git diff --name-only main...HEAD`.
A Java 21 selector implements that rule without running the older Python
helper. Its 31 ids equal the trusted handoff's selection byte for byte:
`m5-f3b-f3-data/builder-1b-patch-ids.txt`.

```sh
ids=$(cat docs/notes/m5-f3b-f3-data/builder-1b-patch-ids.txt)
bin/achates mutate --targets lift,structure,own,emit --only "$ids" --check-patches \
  --scratch /tmp/M5-F3b-f3-1b-check-be4545eb --keep
```

Foreground result: **exit 0; 31 apply/compile/count, zero stale, zero
uncompilable, zero dump/control failures**. W642.790 s, Bash U1618.763 +
S164.935 s. Raw output: `m5-f3b-f3-data/builder-1b-patch-check.log`.
No `--with-waiting`, mutant suites, gate or deep run.

The copied-main comparison and final T0/commit results follow below.

The sequential comparison uses **main `dd54dd5c`**, archived to a temporary
copy, with the original patch files. All five unmutated components (IR,
structure, ownership, lift, emit) are rebuilt there with `RunCatalog.plant`
and its Java 21 `-Xlint:all -Werror` options before checking the same 31
entries. This avoids mixing main's old exception APIs with this branch's
new consumers. The original checkout and every other worktree are read-only.

For each entry, compare the part sets formed by every unequal or missing
file between that run's own control and mutant dump, using
`RunCatalog.partOf`'s grouping. This is equality of the exact sets, not just
of their cardinalities. **All 31 sets equal**, with 16 nonzero and 15 zero
counts. The five refreshed patches' counts on both sources are 0, 0, 3, 0,
0 in the table's order. The four zero counts retain their existing dump
coverage gaps, rather than becoming stale or adopting different mistakes.
Baseline/check/comparison **exit 0**, W701.297 s, Bash U1630.340 + S209.287 s.

Raw comparison: `m5-f3b-f3-data/builder-1b-main-comparison.log`.
Exact changed-part lists: `m5-f3b-f3-data/builder-1b-changed-parts.txt`.
Both commands completed in the foreground, one at a time. These are raw
command timings, not a replacement for a tier's official CPU judgement.
No resource, budget, cap, limit or input count changed; no load wait.

Step 1b leaves **zero stale patches** and requires no architect decision.
The task stays in progress. The trusted builder owns the acceptance/gate
and review request; the operator owns review/merge. No gate, deep, mutant
suite or review request ran in this builder session.

Final foreground **T0 PASS, exit 0**: W17.6/180 s, C/f19.1/240 CPU s,
Q4/f1.00. Every step passes; the differential reports nothing affected
since HEAD. Complete output and official table:
`m5-f3b-f3-data/builder-1b-t0.log`. The normal handoff commit hook enforces
T0 again. No hook, comparison or budget is bypassed.
