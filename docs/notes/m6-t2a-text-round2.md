# M6-T2a: text round 1's F1–F3 repair

Builder-trusted continued `31d5529ef13174f80fbab75d20c15f8310ddd2df` on
2026-10-13, completing on 2026-10-14, on this branch and worktree,
CPUs 12–15. The container's
`cpuset.cpus.effective` is `12-15` and `cpu.max` is `400000 100000`: Q4/1.
This is the person's docs-only repair under the interim lane rule, without
a host-load wait. The round-1 review and all three step-0 rounds stay in
`docs/reviews/M6-T2a.md` verbatim below the new round-2 request.

## 1. F1: binary-name backslashes

Read [JVMS 21, 4.2.1](https://docs.oracle.com/javase/specs/jvms/se21/html/jvms-4.html#jvms-4.2.1)
and [4.2.2](https://docs.oracle.com/javase/specs/jvms/se21/html/jvms-4.html#jvms-4.2.2):
internal class names use forward slashes as separators; their unqualified
components exclude `.`, `;`, `[` and `/`. A backslash is a possible literal
name character. This is distinct from a path reader treating it as a
separator or repairing it to `/`.

CP4's parenthesis no longer lists a backslash or the `backslash` form among
spellings the JVM never matches. Its name-equality rule still holds. The
new sentence distinguishes `p\Sub.class` declaring `p\Sub` (S26: held as
today) from round 3's `kotlin\jvm\internal\Intrinsics.class` declaring
`kotlin/jvm/internal/Intrinsics` (name mismatch: stopped). Spell4a's jar and
directory readings on both pinned loaders remain byte for byte with the
reviewer's pin. No new stop or design change is introduced.

## 2. F2: inventory and its search

`docs/notes/kotlin-unsigned.md` section 3 now names S26, I1 to I4, S8/S9 and
D20/D21 of review/M4-T2a; review/M5-T1-f1's class-path module descriptor;
and review/M5-F3b-f3's L18.cf2, L18.asm and L18.crash index pins. Each row
states what the class-path rules read and what its owner must derive
again. The sources, drivers and pins were inspected together; none edited.

The original suffix/path-filtered inventory is retained as history. Its
replacement discovery command is:

```sh
python3 docs/notes/kotlin-unsigned-search-all.py > docs/notes/kotlin-unsigned-search-all.txt
```

It searches **every tracked file**, without a file-type, suffix or path
filter, on ten pinned committed trees: the round-1 head, main and the eight
other M6 branches. `git grep -a -l -z -E` includes binary blobs and expected
files. The saved output contains the patterns, full commit ids, every
matching path/blob, its categories/trees, and complete marked-source
headers (default parts included). It found 2,846 distinct path/blobs and
24 marked-source blobs. Section 3 accounts for the fifteen additional
marked hits as well as the eleven missing constructs, separating ordinary
class-path comments and string literals from special class-path forms.
This is the search method that found the metadata text's misses. No
fixture compilation census, edge-cell count or verdict is enlarged.

## 3. F3: numbering and the flag rule's owner

Read `git show M6-T3a:docs/ir-spec.md` at `f7df5da5`: default-argument
markers take 10e. Read `git show M6-T4a:docs/ir-spec.md` at `1d75b373`:
closed class trees also take 10e. This text takes **10g**, with all its IR
and ownership cross-references updated. It leaves 10f unused here, so the
architect has a free number for the existing T3a/T4a collision at their
merge. This note assigns no number to another task; the remaining
collision is recorded under STATUS's "Needs a human" for the architect.

Read KN5 and task 1's V-FLAG-1 row on its branch at `054389b9`. Section
2.3 and the related flag/field/reserved sentences now attribute the
permitted slots for **both** flags to that row. Section 10g references it
rather than restating a separate slot rule; it keeps this text's
consequences (no flag on a local/expression/call/constant record; validation
does not inspect metadata; a flag cannot alter an operation).

## 4. Acceptance and gate scope

The whole command requested by the person ran once in the foreground:

```sh
bash tests/fixtures/review/M6-T2a/run.sh .
```

**PASS, exit 0.** Bash's `time` reports W28.473 s, user36.492 s, sys1.461 s:
37.953 raw process CPU s. Full output is
`m6-t2a-text-round2-data/review.log`. The first attempted timing wrapper
found `/usr/bin/time` absent and started no test; Bash's built-in timer
then wrapped the actual run. All pins match: 243 shapes, 45 closures, 898
edge cells (615 C2 cells), 49 forms, four text class paths; all three text
checks pass, including all eleven inventory entries and unique headings.
Metadata facts are explicitly skipped by the set because no
`kotlin-metadata-jvm` jar is installed and its override is unset; this is
the set's existing conditional check, not a changed comparison.

The document audit compares the historical validator sections 10–10d,
all section-11 examples, CF1–CF4, section 4's JVM meanings, 7.1/7.2's
rows/link/closure and naming.md against `31d5529e`: unchanged byte for
byte. Only the F1–F3 text and inventory/records change. `git diff --check`
passes.

**No new gate for this docs-only repair.** The plan's "Every task" asks
for a gate once and forbids rerunning a tier to refresh one result;
"Every text task", item 2, asks for one text gate before the request.
That gate already ran on this branch at `ee9467fe`, PASS (110 check rows,
87 sets; W198.1 s, C/f698.4/2400 s), recorded in
`docs/notes/m6-t2a-gate.md`. The person's repair brief permits the
docs-only repair without another; the updated set is run alone above.
No new T1/T2 result, affected deep or merge gate is claimed. The existing
triage run-entry patch remains the gate's handoff. The operator's merge
gate and the reviewer's round-2 verdict remain required.

## 5. T0 and commit

Foreground `make t0`: **PASS, exit 0**, all rows ok. W73.3/180 s;
raw and judged C/f221.2/240.0 CPU s, f1.00, Q4/1. Gradle tests passed
(W65.3 s, accounted daemon CPU209.9 s); fixture lint 1,227/1,227;
fixture build/goldens/smoke zero affected; Lean build successful. The
wall-over-budget annotation is not a CPU-budget failure. No retry,
load wait, budget change or hook bypass. Full unchanged table/output:
`m6-t2a-text-round2-data/t0.log`.

STATUS moves the repair to Done and the review file's first line is
`status: requested`, for text round 2, diff `main...M6-T2a`. The ordinary
commit hook enforces T0 again on that handoff; its success is required
for the commit. No push or merge.
