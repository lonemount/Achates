# M6-T1a text round-2 F1 repair — 2026-10-13

Base: `96ce9556`, the text's round-2 rejection. The repair closes the search
class: every tracked file under `tests/fixtures` is searched, whatever its
format. The interim lane reads `cpu.max = 400000 100000` and
`cpuset.cpus.effective = 16-19`. No host-load wait. The approved KN1–KN5,
KN4 (a′) and E1–E3 rules remain the same.

## Search, rerun counts and additional hits

The corrected [search script](m6-t1a-text-round2-search.py) enumerates paths
with `git ls-files -z -- tests/fixtures`, with no suffix filter. Each listed
file is passed to `rg -l --null --text --hidden --no-ignore --pcre2` with the
expression printed in its output; batches of 256 paths only avoid the OS
argument-length limit. Hidden files, ignored files and binary contents are
searched too. This implements the no-filter recipe recorded by the reviewer
in the round-2 review/README rather than adding `.tsv` to the old allowlist.

```sh
python3 docs/notes/m6-t1a-text-round2-search.py > docs/notes/m6-t1a-text-round3-search.txt
git grep -a -l -z -E 'NULLABLE_FIELD|NULL_ELEMENTS' -- tests/fixtures
```

The rerun [census](m6-t1a-text-round3-search.txt) reports **18,595 tracked
files, 887 matching files, 250 NULL-reason method/compiler records**. The
last count still joins manifests to IR to distinguish lifted bodies from
refused records; it does not predict 250 admissions. The independent
NULL-reason-only search names **545 files, 137 under review**, retained in
[null-pin-files.txt](m6-t1a-text-round3-null-pin-files.txt). Of the **90 tracked
`.tsv` files**, only the M5-F3a and M5-F3b plant tables hold those reasons.

There are **161 additional matching files**, with no old hit lost: 131 Lean,
27 Markdown, two TSV and one Gradle Kotlin script. All 445 matching lines
from those additional files are retained in
[additional-hits.txt](m6-t1a-text-round3-additional-hits.txt). Their readings:

- **116 generated Lean files:** 115 Funs and one JdkExternal_Template. All
  252 matching lines are comments. The Funs comments join to 251 recorded
  compiler/method ids in the existing IR/manifests, with zero missing joins;
  their NULL reasons were already counted in the prior census. The template
  repeats the previously inventoried two-argument intrinsic. They add no
  independent member omitted from the source/pin inventory.
- **15 review Lean files:** question-mark spellings such as `head?`,
  `find?` and `getElem?` are Lean APIs/locals, not Kotlin declarations.
  M3-T2's `rowNull` is a modeled row store/read with its existing null
  semantics; M4-T1e's `x = null; x.fI = 1 / v` is the order of checks with a
  constant Null base, unchanged by refinements of M. Neither pins a moved
  checker verdict or Kotlin flag.
- **27 Markdown files:** CATALOG and 26 review READMEs describe the existing
  source/pin families or the sets' own probes. These repeat records already
  covered by the first lists and supplementary ledger, including the
  intrinsic and U+0085, or describe unchanged lifter, DA, static and format
  controls. The M6-T1a README repeats the two new M5-F3a members below.
- **One `.kts` file:** `review/M5-T8-f1/tools/repo-selection.init.gradle.kts`
  uses `as? Test ?: return@afterEvaluate` to select a Gradle task. It is not a
  JVM fixture declaration or a null-verdict pin.
- **Two plant tables:** read as recorded results, not source declarations;
  the moved M5-F3a members and the remaining controls are read below.

## M5-F3a: the two moved members and the controls

`review/M5-F3a/tools/probes5.py` pins the control's whole own/stat table.
Its `expected/plant.tsv` rows 59–60 therefore pin today's verdicts for
`F3aOwn#useMaybe([IZ)I` and `F3aOwn#useMaybeTested(I)I`. The source is
`tools/F3aProbes.java`.

- `useMaybeTested`: null on one arm, a fresh array on the other. Section 4
  joins them as `M((A(s)))`; the null test refines the non-null arm to Ref
  before `alen`. The model uses E3's live-root placeholder on the arm that
  did not allocate. REJECT NULL_ELEMENTS becomes ACCEPT, as for the
  inventoried JGroups/GroupsKt condAlloc members.
- `useMaybe`: a parameter copy or null is `M((P(0)))`. The lifter's
  `check.nonnull` before the array load refines it to Ref; the null execution
  throws NPE. REJECT NULL_ELEMENTS becomes ACCEPT, as for the inventoried
  M4-T1d c30/p28 members.

Both members are now in ownership 6.2's path/recorded-selector/what-moves
form. The `own-off-null-elements-maybe-null-use` plant's two corresponding
differences (rows 155–156) disappear when the control is admitted. The plant
still differs at argMaybe (row 151), storeMaybe and the two returns. This is
the table reading for M6-T1e's reviewer step, not a changed fixture/pin here.

The other 12 NULL-reason control members in that table retain their pins:
argMaybe/argNull pass M/Null to an unflagged argument; fieldMaybe/fieldNull
store M/Null to an unflagged field; retMaybeFresh/retMaybeParam/retNull/
retNullLocal have unflagged returns; storeMaybe/storeNull/storeNullLocal
store M/Null into an unflagged row; mergeMaybe keeps distinct paths and the
ambiguous/maybe-null reports. Their stores now follow the universal write
rule, but the table prints only reasons for rejected methods, not W. The
remaining planted rows follow the same boundary/alias/ambiguity rules.

M5-F3b's `expected/plant.tsv` pins BNullRow#at, BNullTop#readN and the planted
BNullConst#none through the lifter's constant/null-walk rules. None is a
checker M-at-test admission; those pins stay. The other 88 tracked TSVs have
no NULL reason, and an accepted method on record contains no permitted null
store whose new universal-write entry could change a W pin there.

The rerun [ledger](m6-t1a-text-round3-parts.tsv) has **115 rows: 108 affected
parts (the reviewer's 24 plus 84 more), seven unchanged controls**. The prior
113 rows are retained verbatim, with the two M5-F3a selectors appended.
The earlier KN4 candidate families/callers remain separate from this count.
N6 is stated in 6.2: tools rederiving these records also belong to the
implementation reviewer steps. N7 is handled by rerunning the census and
restating the counts, not patching the old output.

## Scope, validation and gate decision

M5-T11 runs separately; its text notes are not in this diff, for the
architect to confirm before merge. R3-N1 remains the architect's coverage
question. The prior reviews and evidence stay on record.

**No new gate:** `plan/M6-tasks.md`, "Every text task", item 2 requires one
lane-T gate. It passed at `69acdf35` (111 check rows / 87 review sets,
W232.7 s, C/f695.5 s) and remains this text task's gate. This repair changes
only the inventory prose and read-only notes/search evidence. Executable
examples and validator patches retain their bytes. The person's brief
permits this docs-only repair without another gate. The operator's merge
gate remains required after C1 closes.

Whole foreground acceptance, with the pinned metadata jar:

```sh
ACHATES_KOTLIN_METADATA_JAR="$PWD/build/rv6t1a/lib/kotlin-metadata-jvm-2.4.20.jar" bash tests/fixtures/review/M6-T1a/run.sh .
make t0
```

- **Reviewer set PASS, exit 0: 94 ok, zero failed/skipped.** All 24 required
  parts named, zero missing. Bash time: W15.755 s, U33.314 + S1.791 =
  **35.105 raw CPU s**. Full output:
  [round3-review.log](m6-t1a-text-round3-review.log). This lane-S acceptance
  is not a lane-T cap record; no pin was updated.
- **T0 PASS, exit 0:** W16.8/180 s, C/f20.6/240 CPU s, Q4/1, f1.00. Every
  step ok, no retry or limit end; Gradle tests reuse their unchanged inputs,
  AchatesExec builds, 1,227 fixture headers valid, no affected fixture or
  differential result. Full output and table:
  [round3-t0.log](m6-t1a-text-round3-t0.log).
- The ledger has all 115 selectors verbatim in 6.2. `git diff --check`
  passes. All 36 IR JSON examples and three ownership JSON examples equal
  the base; `docs/ir-spec.md` is entirely unchanged, so every validator
  patch retains its bytes. No product, fixture, golden, promise, governance,
  budget, cap, test-input count or JVM-flag change. The search's 256-path batching is
  only an argument-vector bound, not a limit on its inputs.

STATUS marks this repair Done and `docs/reviews/M6-T1a.md` requests text
round 3 on `main...M6-T1a`. Everything after the first status line of the
prior review file is retained verbatim (SHA256
`be17f430acf33645bf689e636cfa3678dcc5db1a044682d73cc401c64eb9ca41`).
The normal commit hook must run T0 again; no bypass. Merge still waits for
text approval, C1's close, architect scope confirmation and the operator's
merge gate.
