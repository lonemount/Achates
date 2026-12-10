status: approved

# Review: M4-T3b — the fixture index of `docs/ownership.md` 6.1 (round 1)

**Branch** `M4-T3b` at `ba4231cc` (index `fcb1fe02`, acceptance `eefb80b8`, request `ba4231cc`; base `2c2584b0`). Under review:
`git diff main...M4-T3b -- docs/ownership.md`, the new section 6.1 (prose and a 32-row table); the other changed files
(`STATUS.md`, the builder's note, this file) are records. Spec: `plan/M4-tasks.md` M4-T3b ("every name exists, covers its rule,
and has a passing result"; "a rule without an accept or a reject fixture is a finding for the test writer"), `plan/M4.md` task 3,
PLAN §7 and §9.3 ("every ownership rule has an accept and a reject fixture"), `docs/ownership.md` section 6, `docs/fixture-format.md`
sections 2 to 6 and 12.1, `plan/coverage.toml` `[M3]`, `[M3.kotlin]`, `[M4]`, `[M4.kotlin]`. Main gained only M4-R2 (`6c8cc146`:
`tests/fixtures/review/M4/`, its goldens, STATUS.md) since the base: no cited file, header or result changed.

The builder's request, as it was:

> diff range: main...M4-T3b
>
> M4-T3b, builder-trusted, 2026-10-08. Base `2c2584b0`; fixture index `fcb1fe02`; acceptance/Done record `eefb80b8`.
>
> [Ownership section 6.1](../ownership.md#61-active-fixture-parts-and-their-evidence) names active accept/reject fixture parts and their declared evidence for all 17 section-6 rules, including the M3 array and M4 object/call/leaf forms. The 32 rows cite 140 source paths, 347 active parts and 585 distinct compiler-method results. Mixed files name exact selectors. The text explains the result paths and what each evidence kind records, with the planned reject-only monitors/statics and Java-only records scope.
>
> Specification implemented: PLAN §6.2, §7, §9.3 and §9.4; `docs/ownership.md` section 6; `docs/fixture-format.md` 3.1, 3.3, 4, 6.1, 6.2 and 12.1; `plan/coverage.toml`'s M3/M4 and Kotlin rule requirements. The existing rule text, reason codes, assumptions and same-behavior rules are preserved. This is a doc-only change.
>
> Please check that every named file exists, its cited active parts cover the row's rule and declare its verdict/evidence, and each resolved method has passing evidence under every declared compiler. In particular, distinguish `OwnCalleeRejected`'s `g`/`h` from `f`, the rejected `OwnArgsSelf` callers from `add`, and the accepted cycle members from the rejected summary callers. The leaf rows document the planned leaf types and dispatch; the passing fixtures do not exercise outside-subclass executions excluded by promise v2.
>
> Validation:
>
> - `bin/achates coverage`: 725/725 requirements met, including 90 conformance operations.
> - `bin/achates evidence --all`: 10,563 methods pass, zero pending/fail; 1,651 saved results equal, zero differing/stale/missing.
> - One foreground `make gate` on `fcb1fe02`: **ok, 492.6/600 s**, every row green, nothing over cap/cancelled. Quick differential: 11,333 methods / 2,335,145 memoized rows / zero mismatches, not-modeled methods or errors.
> - `make t0` and normal hooks pass for each commit. No affected deep is required for this doc-only task.
>
> Inspection details, the fixture-list/result audit and the complete gate table: [M4-T3b note](../notes/m4-t3b-fixture-evidence.md). Independent review and the operator's merge remain outstanding.

**The property.** For each of the 17 rules of section 6, the index names, in Java and in Kotlin (Java only for `records`), active
fixture parts of each verdict the rule has (no `ACCEPT` for `monitors` and `statics`); each named part declares the row's `rule:`
token, verdict and evidence kind; each method it judges has, under every compiler of its file, a saved result that passes; and the
prose about the names (mixed files, selectors, result paths, evidence kinds, scope exceptions) is true.

## Verdict

**Approved.** Nothing filed fails against the branch. Every row, reference, selector and saved result holds under a second reading
from the text, and the prose's claims hold. No golden changed, the diff touches no `docs/promise/**` and adds no `assumes` word.

## The set: `tests/fixtures/review/M4-T3b/`

`run.sh` (gate part, about 8 CPU s; `--deep` adds check 3), `tools/index3b.py`, `tools/constructs.py`, `README.md`. No judged
fixture (no `// achates-fixture` marker): the subject is a document, and its names are other fixtures. The set keeps the index
true after the merge: a later change to a cited header, selector or saved result fails the gate here.

1. **The index against the text** (`index3b.py`, its own header parser of fixture-format 2 to 4 and its own class-file reader).
   Checks 1 to 12 of the README: rows = the rules of section 6 by verdict; links and paths; compilers (`javac, ecj` / `kotlinc`);
   exact `::` selectors; active (3.1); verdict, evidence and `rule:` token of every cited part (every part of the file when there
   is no `::`); each `REJECT` part's codes are its rule's (section 6's table and prose, with the two companion codes the text
   gives: `UNSUPPORTED_INSN:getstatic` beside a statics code, a constructor's `UNKNOWN_EXTERNAL` beside an exceptions code, L35);
   a `callee-models` reject's `UNKNOWN_EXTERNAL` names a method of the same fixture that the checker rejected; the judged methods
   resolved from the class files equal the listing's under each compiler; each saved result's verdict, manifest status, reasons
   (3.2), kinds and `pass`, with at least one witness activation, differing `shared-vs-copied` results, a changed static, and a
   monitor check that 6.1 names for each sharing code; every `rule:` requirement of the four coverage tables has a cited part
   in its language; the prose's cases (`OwnCalleeRejected` `f` vs `g`/`h`, `OwnArgsSelf` `add`, the example result paths, no
   `OwnMultiFull.kt`, the anchor); each cited `ACCEPT` reference has a method whose IR golden shows its rule's construct
   (`constructs.py`, with `closed_world` for each `cha` call); the seven M4-F9 leaf entries cited in both languages.
   Result: 32 rows, 140 paths, 347 parts, 585 compiler-method results, 0 FAIL (the request's counts).
2. **Power.** 17 planted tables (a verdict flipped, an evidence kind changed, a missing file, a wrong link, a mixed file cited
   without selectors, an accepted part cited as a reject, a Kotlin selector without its `Kt#` prefix, a rule renamed, a Kotlin file
   in the Java cell, a part of another rule, an accepted cycle caller swapped for the rejected one, two rows dropped, a Kotlin cell
   emptied, `OwnDispatchCha` (token `rule:dispatch`, code `UNSUPPORTED_TYPE`) cited as a dispatch reject: check 7 alone,
   `OwnTypeLeafField :: frameK, outerZ` as the field-nonnull accept: check 11 alone, a leaf entry left out: check 12 alone) and
   9 planted saved results (a kind failing, a method missing, `ALIAS_ARGS` shown by check 1, an accept rejected, an extra code,
   no activation, other kinds, another fixture's head, a rejected callee accepted): all reported. Each of the 15 construct
   predicates rejects 21 to 100 of the other rules' `ACCEPT` references.
3. **`--deep`.** `achates evidence` on the 140 cited files with an empty `--cache`: 597 methods judged, 597 pass, 212 results equal
   to the saved ones; `achates diff` from the same store: 393 `ACCEPT` methods, 73,044 rows, 0 mismatches, every method with a
   parameter at least two rows (the five one-row methods take none).

## What I tried that did not break it

- Every `::` selector against the header text, including the Kotlin facade selector `OwnArgsSelfKt#doubleIt` and the Kotlin
  summary selectors (`evenPair`, `oddPair`: the primary class is the facade, so the bare names are exact).
- Every unsuffixed reference for a mixed file: none has a part of another verdict, kind or token (`OwnSummaryMutualWrite`,
  `OwnCalleeRejected`, `OwnArgsSelf` and `OwnSummaryTransitive` are the mixed ones, all with selectors).
- Implicit entries resolved from the class files (constructors, `<clinit>`, synthetic/bridge, witnesses and `gen(int)` left out)
  against the listing under javac, ECJ and kotlinc: equal for all 347 parts.
- The REJECT codes against the rule each row names, for every cited part: all are their rule's, beside the two companions the
  text gives. Across all active fixtures, only `OwnDispatchCha` (both languages) and `spec/CallPrivate#peekInner` carry
  `rule:dispatch` on another rule's code, and the index cites neither (N2).
- Each monitor result's checks against 6.1's checks for its codes; each witness's activations; a recomputation of every cited
  result with an empty memo store.
- Whether each cited `ACCEPT` exercises its rule at all (IR goldens): every reference does; 43 methods within references are
  callees or helpers that carry the file's token (N3).
- Every coverage.toml `rule:` requirement of M3 and M4, both languages: each has a cited part; `records` Java only (M4-F1b,
  `[M4.kotlin]` lists no `rule:records`); `monitors`, `statics` reject only.
- The leaf scope: the seven M4-F9 `ownership/` entries are cited (dispatch exact and `cha` through `OwnDispatchLeaf` and
  `OwnDispatchInterfaceOne`, with `closed_world` in their manifests; `OwnTypeLeafExtended` as the analysed-subclass reject).
- Cross-references of the prose: section 0 and `docs/promise/assumptions.md` section 5 say what 6.1 cites them for; the
  `fixture-format.md#33-covers` anchor is a heading; no tool parses section 6's tables in a way the new table could confuse
  (`ManifestTest` reads section 8's example only).

## Notes (no finding)

- **N1.** PLAN §7 also says "every reason code is triggered by at least one reject fixture, and `docs/ownership.md` lists which".
  Through 6.1's rows, the cited rejects trigger every code of the section 7 tables and the lifter's codes that the rules name;
  `FLOAT`, `IRREDUCIBLE_CFG` and `CLINIT_SIDE_EFFECT` (not reported in M4) have no cited reject. The M4-T3b task asks for the
  rules, not the codes, so this is the architect's to place if the sentence should hold literally.
- **N2.** `java|kotlin/ownership/OwnDispatchCha` (`run`, `viaParam`, `Base#get()I`, `UNSUPPORTED_TYPE`) and
  `java/spec/CallPrivate#peekInner` (`UNKNOWN_EXTERNAL`) carry `rule:dispatch` on a `REJECT` whose code is not `dispatch`'s,
  against fixture-format 3.3 ("a reject names the rule its reason code breaks"). Coverage is met without them. For the test writer.
- **N3.** A file part's `covers` is inherited by every judged method, so helpers count as rule parts: for example,
  `OwnTypeLeafField#frameK` (a scalar read) is a `field-nonnull` accept part beside `storeCtr`. `tools/index3b.py --notes` lists all 43.

## The gate

One `make gate` on `897cf816` (this verdict and the set committed), detached and waited for in the foreground: **ok, 345.2/600 s**,
exit 0, every row ok, nothing over cap, over budget or cancelled (probe factors 1.02 to 1.14). `review fixtures: M4-T3b` ok, 7.3 CPU s.
44 rows memoized (left out below, all ok).

```text
tier gate: step                              result          seconds   budget      cpu   factor   judged     throttled
content hash of the checkout                 ok                  1.7        -        -
install the achates command                  ok                  0.2    597.6      0.3
achates fixtures lint                        ok                  0.5    596.2      0.7
achates fixtures build                       ok                  1.6    595.6      3.2
achates fixtures list                        ok                  0.7    594.0      1.0
no forbidden keyword in AchatesExec          ok                  0.0    593.2      0.0
mutation runner self-test                    ok                  2.5    593.2      4.9
make check-promise                           ok                  0.0    590.6      0.0
lake build AchatesExec AchatesProof conformance ok                  0.1    598.2      0.0
golden IR and Lean of the fixtures           ok                  7.7    270.0      3.9
make check-roles                             ok                  0.5    270.7      0.1
review fixtures: M1-S1                       ok                 41.6    455.0     29.4     1.02     28.8         0/0ms
review fixtures: M2-S1                       ok                 17.2    276.8     18.4     1.09     16.8         0/0ms
review fixtures: M2-T6a                      ok                 33.7    409.1     26.0     1.09     23.7         0/0ms
review fixtures: M3-D2spike                  ok                 61.4    345.1     37.4     1.06     35.2         0/0ms
review fixtures: M3-S1                       ok                 31.0    307.9     20.7     1.08     19.1         0/0ms
review fixtures: M3-T12                      ok                 69.0    415.8     18.3     1.09     16.7         0/0ms
review fixtures: M3-T18                      ok                  0.2    262.1      0.1     none      0.1         0/0ms
review fixtures: M3-T1c                      ok                 33.3    318.0     27.0     1.06     25.4         0/0ms
review fixtures: M3-T3b                      ok                 39.0    454.9     37.8     1.02     37.1         0/0ms
review fixtures: M3-T3c                      ok                 45.7    455.1     32.9     1.02     32.3         0/0ms
review fixtures: M3-T6                       ok                 38.5    346.7     25.3     1.06     23.8         0/0ms
review fixtures: M4-F4                       ok                 23.2    283.4     12.1     1.09     11.1         0/0ms
review fixtures: M4-T3a                      ok                 49.3    367.5     25.8     1.09     23.6         0/0ms
review fixtures: M4-T3b                      ok                 13.7    284.5      7.3     none      7.3         0/0ms
build of generated code                      ok                 57.9    455.1     66.9
conformance --profile quick                  ok                  7.4    375.2      6.7
determinism check (extract, lean twice, cmp) ok                 67.9    413.2     37.6
diff --profile quick, fixtures + generated   ok                 74.5    396.9    130.2
evidence --all                               ok                 64.9    322.2     99.3
coverage rule (achates coverage)             ok                  1.9    593.2      1.5
licenses of the public fixtures (achates licenses check) ok                  4.8    593.2      4.2
probe readings (quiet CPU 1.9): at s, took s, CPU s, factor
  at    144.9  took   2.7  cpu   2.2  factor 1.11
  at    167.6  took   2.7  cpu   2.0  factor 1.02
  at    190.3  took   2.7  cpu   2.3  factor 1.14
  at    213.1  took   3.4  cpu   2.2  factor 1.09
  at    236.5  took   3.5  cpu   2.2  factor 1.09
  at    260.1  took   4.2  cpu   2.2  factor 1.11
  at    284.3  took   3.8  cpu   2.1  factor 1.06
  at    308.1  took   4.5  cpu   2.1  factor 1.08
  at    332.7  took   4.7  cpu   2.1  factor 1.09
total                                        ok                345.2    600.0
```
