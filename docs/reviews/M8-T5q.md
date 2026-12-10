status: approved

Diff range: `main...M8-T5q` (base `36586939d`, implementation `5c221e7c6`).
Role: builder-trusted. Review before merge: `ops/finish -r M8-T5q`.

Implements branch M8-T5's `plan/M8-tasks.md`, M8-T5q, and decision
"M8-T5b", round 8, item 79 (reviewer O3, round 7); the refusal diagnostic
of `docs/promise/proof-templates.md` section 1 at `90f742679`, under
PLAN.md D7 and M8 proof-support scope. No promise text changes.

`Scan.Refusal` retains the first matched parsed name component. The
native-reduction diagnostic now reads `<file>:<line>:<col>: <identifier>
in nativeReductionNames (the component <c>)`. The three allow-lists keep
`<subject> outside <list>`. No list, census or admission criterion changes.
`ScanTest` guards the positioned messages for all four names, rooted and
quoted spelling, suffixes, and multiple matching components.

Validation: `lake build AchatesProof` (66 jobs, tests green); `make t0`
and both existing commit hooks green; three-prover snapshot `make proofs`
exit 0 (39 files, twelve statements and witnesses, 24 verified, 0 refused);
round 6's trace-only Probe6 and the native step in the real CRC proof
(ProbeRB) refused with the new line at scan step 2, before any suite build.
Reproduction, pinned heads and decisive lines: `docs/notes/m8-t5q.md` and
`docs/notes/m8-t5q/acceptance.py`.

The single foreground gate on lane T completed all 174 step rows green,
including all 150 review sets; over budget only (wall 1356.1 s, judged
CPU 5034.7 of 2400 s), with no cap, cancellation or wall-limit stop. It
counts by CLAUDE.md and is not rerun. Table: `docs/notes/m8-t5q-gate.md`.

Reviewer-owned follow-up, explicitly assigned by the task entry:
`tests/fixtures/review/M8-T5n/run.sh` and its diagnostic expectation. The
entry says it holds `outside nativeReductionNames`; that string is
absent from this base's script and from `ScanTest.lean`. The gate's
M8-T5n set actually passed (Leaf, Census, collide, BuildConfig). No
reviewer fixture was edited. Please verify/pin the new diagnostic in
the reviewer's round, as item 79 requests.

## Round 1 (reviewer, 2026-10-27, on `0df3808b6`; implementation `5c221e7c6`): approved

**Property.** Decision "M8-T5b", round 8, item 79, and the task entry's item 1:
- An identifier refused by the fourth list reads `<file>:<line>:<col>: <identifier> in nativeReductionNames (the
  component <c>)`. Here `<c>` is a component of the identifier's parsed name that is one of the four; the code reports
  the first, left to right.
- The three allow-lists keep `<subject> outside <list>`.
- Nothing else of `judge` or of the lists changes: the same identifiers are refused, at the same places, and every
  other line is unchanged.

**Verdict.** The diff does what item 79 says and nothing more. `find?` with the same predicate refuses the same leaves
as `any`. Only `judge` sets the new field, so no other line can take the new form. No filed fixture fails on the branch.
The diff touches no golden, no `docs/promise/**` and no `assumes` word. `main` has moved to `749b83b6b` since the base,
but only in governance files (`REVIEW_RE` gains `lean/lakefile.lean`). Nothing the sets read changed.

**Fixtures filed** (all pass on `0df3808b6`):
- **New set `tests/fixtures/review/M8-T5q/`** (about 3 s in `run.sh`; `reads`: `lean` plus the scan route's three
  scripts).
  - `lean/ReviewM8T5q/Line.lean` compares whole lines from `scanSource`, `judge` and `importClosure`:
    - (1) one file holding every relation;
    - (2) all 700 names of one to three components, plain and quoted, where any of the four gives exactly the rule's
      line and every other name gives no line;
    - (3) hand-built trees: numeric components, macro scopes, `choice`;
    - (4) the import-closure lines, with the old form;
    - (5) the parse and scope lines, with the old form.
  - The run.sh scan step runs the product's own route, `scripts/check-proof-statements.sh --scan`, on a three-file suite.
    Its sorted standard error must equal `expected/scan.txt`.
  - `tools/plants.sh` (not run by `run.sh`): the null edit passes, and nine wrong lines fail `Line.lean`. They are the
    old line, the last match, the whole name, `in` for the allow-lists, `repr` of the component, no component, the raw
    spelling, the name unescaped, and one name dropped from the test.
  - `tools/differential.sh`: see "What I tried".
- **`tests/fixtures/review/M8-T5n/`, the reviewer's part of item 79.** The task entry says `run.sh` held the old line;
  it never did. `Leaf.lean` compared `list`, `subject`, line and column, never the line text, which is why the builder's
  gate ran green rather than red. Changes:
  - `Leaf.lean` now also requires the whole new line for each of its 31 source plants and 5 hand-built trees. The
    expected component comes from the four written in the fixture.
  - `tools/plants.sh` moves its three anchors to `judge`'s new `find?` line, which replaced the `components.any`
    anchor. It also gains an `oldLine` row, which must fail `Leaf.lean`.
  - All 16 rows behave as their row says (166 s). `run.sh` passes (30 s).
  - README and the `run.sh` header updated.
- `scripts/gate.sh --prove-reads M8-T5q M8-T5n`: both pass in a copy holding only what they declare.

### What I tried that did not break it

- **The same refusals as the base.** `tools/differential.sh . 36586939d` compiles the base's `Scan.lean` beside the
  package's other oleans. It then scans 745 sources with both libraries: every source of M8-T5n's `Leaf.lean`, the
  product's `ScanTest.lean` and `Line.lean`, plus the 700 names. The result:
  - the 697 deny-list lines are the base's lines in the new form;
  - the 30 other lines are byte-equal;
  - order and positions are identical.

  Run against `HEAD` as its base, the tool reports WRONG, as it should.
- **The component.**
  - The first match is reported wherever it stands: `reduceNat.ofReduceBool` gives `reduceNat`, and
    `Lean.ofReduceNat.reduceBool.reduceNat` gives `ofReduceNat`.
  - It is reported after `_root_` too.
  - It is reported after numeric components and inside macro scopes, including a scope whose module name holds one of
    the four (`x._@.Lean.reduceBool._hyg.1` gives `reduceBool`).
  - Each of the four prints bare.
- **The identifier.** It is the parsed name as Lean prints it: `_root_.Lean.«reduceNat»` gives `_root_.Lean.reduceNat`,
  and escaped components stay escaped (`Lean.«reduce Bool».reduceBool`, `ofReduceNat.«x y»`). The control
  `Lean.«reduceBool.x»` is admitted.
- **Positions.** Columns count characters (after `«β γ»` and `α`). Both lines for `set_option reduceBool`, one per
  list, sit at the same place. `#eval`'s kind line comes before the identifier's line.
- **The route a prover sees.** `scan_sources` prints `toString` through `oneLine`, and the new line is one line. The
  parent's file split (`splitOn ":"`) is unaffected.
- **The builder's acceptance, re-run independently.** I ran `docs/notes/m8-t5q/acceptance.py` with its work directory
  moved to my scratch directory:
  - `make proofs` exit 0, with 24 verified and 0 refused;
  - Probe6 and ProbeRB both refused at step 2 with the new line, with no step 5, no trace and no olean;
  - `Probe6.log` (34,611 bytes, `82b8c612…`) and `ProbeRB.log` (34,613 bytes, `e78e089e…`) are byte-identical to the
    builder's.
- **The other plant sets that edit `Scan.lean`.** M8-T5l's `tools/plants.sh` still applies (15 rows ok, 41 s). The M8-T5l
  and M8-T5n `run.sh` scripts pass.
- **Consumers of the old text.** Nothing outside `ScanTest` parses the deny-list line. The `check-proof-statements.sh`
  self-test greps `: <kind> outside ` for kinds and options only, and the closure plants grep `outside
  admittedImportRoots`. Both keep their form.
- **The gate.** I did not run `make gate`. The builder's gate (`docs/notes/m8-t5q-gate.md`) is complete: all 174 rows
  ok, all 150 review sets included, over budget only, nothing cancelled or stopped at the limit. It counts under
  CLAUDE.md. This round adds a 3 s set with no internal time limit, so it is not a timed set.

### Observations (not findings)

- **O1** (builder, text only). `scripts/scan_sources.lean`'s header (line 24) still says every refusal is
  `<kind, option, import or parse error> outside <list>`. It does not mention the deny-list line.
- **O2** (builder-trusted, text only, outside this diff). `nativeReductionNames`'s docstring in `Scan.lean` still says
  `ScanTest` "remeasures this set in the environment of `import AchatesProof`". Since M8-T5n round 2 the test imports
  the whole library (45 imports) and pins the whole names as well.
- **O3** (architect). Item 79's class is "one message form for lists of two polarities", and its rule covers the four
  lists. Two more line forms use `outside` for something that is not a list:
  - `B.lean:1:7: import cycle at ProofRegression.A outside suite import closure`, where the import is inside the closure,
    which is why it is a cycle;
  - `P.lean:4:10: unexpected token 'def'; … outside Lean parser/scope`.

  The task kept them unchanged, so they conform. `Line.lean` (4) and (5) pin them as they are, so a decision to change
  them must update this set.
- **Merge note.** If M8-T5p makes the `--scan` route run Lake through `scripts/lake.sh`, this set's `reads` must name
  that script. `--prove-reads` would show the gap.
