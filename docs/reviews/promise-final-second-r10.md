status: rejected

Recommendation to the person: do not approve this draft yet. F1 remains open;
the person decides the package's disposition. This is the independent second
opinion requested by Order 10f, not an approval of the promise lock. Order 10g
reserves the next disposition of a round-10 finding to the person.

## Property and scope

An admitted statement must have exactly its template's schema at independently
checked holes, with a verified witness of its own precondition in its own
module. Every standalone reviewer set or tool that starts Lake or Lean must
first refuse a disallowed configuration of its root, as the amended package
explicitly promises, including when invoked outside a gate.

The initial tree was clean. Main's first-parent history contained the required
M8-T5u, M8-T5v and M8-T5w merges. Package reviewed: M8-T5 at
`055cd0ab65a60ae50b36fbba0664680d1f10ca99`, including
`git diff 81d9db0a6 -- docs/promise/`. Implementation reviewed via `git show
main:<path>` and an archive of main at
`de44c7e3dc3257b5047882a0c2ec0aa9a1028f6b`, not the older implementation on
M8-T5. Prover changes were the three `git diff main...<branch> --
lean/ProofRegression/` diffs, applied to that archive under `build/`:

- M8-T3a: `9d034924e2aa27c42c7060fa11442cb1ad0b16d6`.
- M8-T3b: `132a3b71ee58fefa2b816ed46a0d8db642d8441d`.
- M8-T3c: `c8f261e6e0f015c04062986ab9e5f57be85f9889`.

Read the current promise files and their relevant PLAN, ownership, naming,
fixture-format and milestone specifications. No file under `docs/reviews/`
and no note was opened for this reading. STATUS searches exposed prior-review
summaries; that incidental exposure is disclosed. Apart from the prerequisite
merge-name check, history was read as hashes and dates, without subjects.

## F1 — a standalone review tool starts Lake before checking its root

**Sentence.** `docs/promise/proof-templates.md`, section 1, promises that
“every set, and every tool of a set that runs by itself, that starts Lake or
Lean begins with the same check on its root,” giving
`bash "$root/scripts/lake.sh" --root "$root" --check || exit 1`, “before
anything else runs.” Section 5 and Order 10f make those standalone tools part
of this reading after M8-T5w.

**Implementation and scenario.** On main,
`tests/fixtures/review/M8-T5t/tools/real-lake.sh` lines 7–10 set `here` and
`root` and immediately create temporary trees. There is no initial root
preflight. The tool compiles the root's `LeanScratch.java` helper and starts
Lake on its scratch cases before reaching its later checkout-control case.
Give it a root with the three valid pinned configuration files and a regular
`lean/lakefile.lean` containing only `#check ReviewConfigurationMustNotRun`.
Put a stand-in `lake` on PATH that only prints
`REVIEW_LAKE_STARTED_BEFORE_ROOT_CHECK` and exits 19. Its scratch cases reach
that stand-in; only later does the checkout-control case refuse the root.

**Fixture and evidence.** `tests/fixtures/review/M8-T7-r10/run.sh` records this
scenario, a clean-root control, and two independently chosen standalone set
controls, M8-T5e and M8-T1b. Against the main snapshot, both set controls give
the immediate one-line refusal, while the standalone tool reaches Lake and
the new fixture exits 1:

```text
PASS: M8-T5e refuses before any tool starts
PASS: M8-T1b refuses before any tool starts
FAIL F1: the standalone real-lake tool starts Lake before checking its refused root
F4.quote.build with the real lake: the planted lakefile.lean did not run; build refused: exit 19, output [REVIEW_LAKE_STARTED_BEFORE_ROOT_CHECK\n]
the checkout's lean/ with the real lake: exit 1, out [], err one line, lake: REFUSED, lean/lakefile.lean exists
```

This demonstrates the missing first root check. It does not demonstrate that
the planted configuration executes or that a weak theorem is accepted. The
scratch routes' own preflights still operate; they do not implement the
promised initial check of the tool's root.

**Repair.** Add the promised preflight immediately after this tool determines
`root`, preserving the intentional scratch plants. Recheck the standalone-tool
inventory for indirect Java, Gradle and `make proofs` starts as well as literal
shell Lake/Lean commands. A temporary application of that single line in the
build-only snapshot makes this fixture pass, including its clean-root
control; the main snapshot tool was then restored. No product or existing
M8-T5t fixture was changed in this review.

**Owner.** The reviewer responsible for the M8-T5t set and the M8-T5w inventory.
The package's claimed requirement is clear; no schema or prover repair is
needed for this finding.

## What did not break the amended contract

Read `Templates.lean`'s closed-term, type, binder, provenance and reach checks,
schema substitution and exact expression comparison, `verify`, `moduleOf`
and `checkBindings`. The latter operates on verified declarations and Lean
names/module indices; it does not recover identities from printed text.
The main binding/module tests cover missing witnesses, wrong modules, order,
multiple witnesses and names containing tabs/newlines. The listing gives the
binding result as a verdict and encodes every textual field. Both shell
readers validate canonical fields and duplicates; the statement decision
uses the verdict, while the axiom reader matches encoded names and types.
Their self-tests passed. The adapted round-9 renamed-witness fixture now
refuses both quoted and plain-name cases for the missing witness and exits 0.

Read the scan's syntax-kind and native-reduction-name lists, import/scope
handling, the suite's kind-aware walk, the BuildConfig pins and preflight,
the scan child's `IO.appPath` route, and proofs.sh's step 0 and build ordering.
Read the census's stated scope, kinds, forms and exceptions against its code.
The adapted round-8 probe still admits `l\ake` and `l''ake` while refusing a
literal `lake`; this is now an explicit limit of the census, not an open
contradiction. The host-probe exception is also explicitly described.

An independent whole-tree search followed the Java LakeRoute callers, its
mutation RunCatalog copy and tests, the emitter test helper, the Gradle
convention helper and the shell routes named in section 1. The standalone
tool in F1 was found through its indirect helper route. The inventory also
covered review `run.sh` files and their tools. The selected sets' manual
refusals are reproduced by the new fixture rather than inferred from a gate
that had already performed its own preflight.

Read gate.sh's `proofs_tree`, `pk`, first two tier steps, `review_begin` and
`review_scratch`. Its extracted key/step checks passed all 75 assertions,
including entry-kind/link changes and first-step refusal before later work.
The older round-5 and round-6 sets passed, including the directory-link case.

The mechanics intentionally admit weak instances: `post := True`, a singleton
precondition, a constant specification for a constant model, or a consumer
function renaming another model. A witness excludes `pre := False`, but does
not turn these into useful specifications. Section 5 now states those cases
and assigns the semantic reading to the prover's reviewer. `loopInv` requires
a normal return on the witness, not termination on every admitted input.
No further contradiction was found in those explicitly limited claims.

## The twelve prover statements

Every statement was read against its amended schema and holes, then built
with the other branches on main. All twelve have witnesses; the complete
pipeline reports twelve statements, twelve witnesses and four templates.

| Task / statement | Template and concrete semantic check |
| --- | --- |
| M8-T3a `GcdIter.gcdEuclid_correct` | `funCorrect`; nonnegative signed inputs, independent `Nat.gcd` result; witness 12, 18. |
| M8-T3a `GcdRec.gcd_correct` | `funCorrect`; the recursive model has the same nonnegative GCD specification; witness 12, 18. |
| M8-T3a `GcdSubtract.gcdSubtract_eq_gcdEuclid` | `equivModel`; positive inputs; the consumer's own terminating unsigned-remainder function, not an alias of this model; witness 12, 18. |
| M8-T3a `WrapSum.sum_correct` | `funCorrect`; nonnull array, sum of signed entries modulo 32 bits; witness includes MAX_INT, 1, 5. |
| M8-T3b `Adler32.adler32_is_rfc1950_adler32` | `funCorrect`; nonnull bytes, independent pair-of-Nat sums modulo 65521; witness 49, 200, 0. |
| M8-T3b `Crc32ExnFree.crc32_returns_on_every_array` | `exnFree`; nonnull array, normal return for every admitted array; witness 49, 200, 0. |
| M8-T3b `Crc32Step.crc32Step_is_crc32_byte_step` | `funCorrect`; all inputs, eight-step recurrence with polynomial EDB88320; witness all-one CRC and byte 97. |
| M8-T3b `PopTricks.popTricks_counts_set_bits` | `funCorrect`; all inputs, independent fold counting the 32 bits; witness 4042322160. |
| M8-T3c `search_exnFree` | `exnFree`; every key in a nonnull array. |
| M8-T3c `search_loopInv` | `loopInv`; sorted nonnull input, returned index holds the key or the negative encoding gives a bounded insertion point with strict partitions; witness [1,3,5], 3 also supplies normal return. |
| M8-T3c `triSum_loopInv` | `loopInv`; all inputs, wrapped sum of i*j over the ranges bounded by max(signed n,0); witness 4 supplies normal return. |
| M8-T3c `dotPrefix_exnFree` | `exnFree`; nonnull a, b at least as long, or null b only with empty a; witness [1,2], [3,4,5]. |

The two loopInv statements make partial-correctness claims of the documented
shape. Their names do not substitute a weaker proposition for that shape.
No prover-statement finding is open.

## Limits of PLAN section 9 evidence

The amended package distinguishes assumptions from measured evidence. A
nonterminating `while (true) {}` can time out in a finite differential run;
that observation does not prove divergence. A method replacing a row of an
`int[][]` can expose caller-side sharing outside a value snapshot; the
ownership and observation boundary, rather than a comparison of snapshots,
is what restricts the claim. A jar whose launch depends on manifest launch
attributes is outside the specified classpath/main-class launch frame.
These are concrete limits, not new promises that section 9 can establish.
The nine `assumes` words still match `OwnChecker.assumes`; no new word was
found.

Likewise, a manually replaced cached listing with its matching key, or an
imported build artifact that the tools did not produce, is not checked from
scratch merely by running the gate. Section 1 now explicitly assumes the
four stores contain what the tools wrote. The finite census does not prove
absence of every possible process invocation. Those qualifications leave
human review and tool/store provenance obligations; F1 is different because
the text makes a specific first-check claim for the existing standalone tool.

## Validation and reproducibility

All commands ran in the foreground on lane L1, cores 8 and 10. No new timed
assertion or budget change. Scratch work and raw output remain under
`build/m8-t7-r10/`; no raw log is committed.

- Main archive plus the three prover diffs and this branch's promise files:
  `ACHATES_CLI=<checkout>/bin/achates bash scripts/proofs.sh`, exit 0;
  39 scanned files, nine generated models, twelve statements/witnesses,
  schemas and axiom audit passed.
- `scripts/lake.sh --self-test`, `scripts/proof-suite.sh --self-test`,
  `scripts/check-proof-statements.sh --self-test`, and
  `scripts/audit-axioms.sh --self-test`: exit 0.
- Main sets M8-T1b, M8-T5j, M8-T5q and M8-T5u: exit 0. Own round-5,
  round-6, adapted round-8 and round-9 sets: exit 0. The round-9 driver's
  only adaptation adds the required initial root preflight.
- The older `M8-T5j/tools/audit-internal-name.sh` was also run: exit 2.
  Both names are refused earlier by the source scan's `nativeDecide` rule,
  so that helper does not reach its intended audit. This is a validation
  limitation, not evidence of an accepted mislabelled theorem. The current
  audit self-test and full proof pipeline were run separately.
- New round-10 fixture against unmodified main: exit 1, F1 reproduced.
  Temporary one-line repair in the build-only copy: exit 0. The fixture's
  README explains its tooling evidence format; `achates evidence` has no
  JVM-fixture kind for this property.
- Required root `./gradlew -q -Pachates.t0=true test :frontend:cli:installDist`:
  exit 0.
- Root `make t0`: exit 0, wall 6.1 s, CPU/judged 7.1 s, factor 1.00,
  share 120.0 s. The normal commit hook also enforces this check.
- Root `make gate`: exit 2, five draft promise hashes differ from the approved
  lock. Preflight and census pass; Gradle was cancelled and later proof/review
  steps were not completed by this gate. Total wall 191.7 s, CPU 374.4 s,
  factor 1.00, judged 374.4 s, share 1200.0 s, budget 600 s, limit 1800 s.
  This is a hash refusal, not a time-budget failure. The lock was not changed.

Selected raw-evidence identifiers (reproduce with the commands above):

| Log | Bytes | SHA-256 |
| --- | ---: | --- |
| `proofs.log` | 44647 | `2c69bac042125521b58efa7a99b0d4b1d3e6006e6437444bd902017a2e20a5a6` |
| `gate.log` | 282666 | `9beb1210ac40813cecd03a65a84a98e922270bcb7997a9cd94293bf15d07d660` |
| `r10-fixture.log` | 1281 | `f65c8ee721e8c1c8433a64c10fea74d324019a327449f1408d659e5ff57ccc40` |
