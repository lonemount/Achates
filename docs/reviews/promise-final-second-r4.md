status: rejected

Recommendation to the person: do not approve this draft yet. F1 and F2 are open
counterexamples to the promised refusal before compilation. Reopen M8-T5b and
route the implementation to the builder. This is the requested fourth-round
recommendation, not human approval or a decision to open a fifth round.

Property: every suite statement must have exactly its approved schema, with
checked holes and a decided witness in its own module. The source restriction
on commands that register or run elaborators must hold before those files are
built, because the subsequent tags and declaration ranges rely on it.

Reading and scope: v5 approval `81d9db0a6` to this worktree's package at
`e50c557b1`; all six current promise texts; PLAN sections 9, 11.7 and 13;
the cited ownership, naming and IR rules; main `122b00f3c`'s Templates.lean,
check-proof-statements.sh, check_statements.lean and audit-axioms.sh, with their
callers and print_axioms.lean. The initial tree contained only the inherited
round-4 status line. Main's first-parent history contains both required merges,
`1667758a6` (M8-T5i) and `122b00f3c` (M8-T5h). History subjects were read only
for that expressly required merge check; other history was hashes and dates.

No file under docs/reviews/ and no note was opened for the review. The initial
STATUS search inadvertently exposed prior-review summaries; the required plan
also contains summaries of earlier rounds. This limits the independence of the
reading, and is disclosed rather than treated as evidence. Neither the ended
session's scratch nor its probes were used. All evidence here is fresh under
`build/m8-t7-r4-second/` and the committed reproducer's new scratch directory.
The working branch and prover branches have not been merged with main by this
session: the tested combination is a copy under build/, not a claim about their
merge state.

## F1 — the gate builds the suite before the promised source refusal

**Sentence.** proof-templates.md section 1, the command bullet: “the check
refuses, before any build, a file that names the attributes or uses a command
that could add a declaration without one”. This is part of the reason given
for trusting the listing's declaration ranges. The standalone check's header
also says a refused file is not built because building would run its code.

**Scenario and evidence.** Put the committed `Order.lean` under
`lean/ProofRegression/`. Its only effect is
`run_cmd Lean.logError "M8_T7_R4_ORDER: elaborated before the source refusal"`.
On the full snapshot, main's `scripts/proofs.sh --root <snapshot>` prints that
error and exits 1 at `lake build AchatesProof ProofRegression`. Running
`check-proof-statements.sh` on the same sources separately exits 1 with
`uses run_cmd` and `nothing was built`. The refusal itself works; it is late in
the gate's real entry path. Main's gate line 1326 runs
`make --no-print-directory proofs && bash scripts/check-proof-statements.sh`.
`make proofs` calls proofs.sh, whose line 25 builds both libraries before any
source scan, and does not call the statement check at all. Thus the error is
reached before the gate can make the promised refusal. This probe deliberately
fails the build; it does not claim that the entire gate passes.

**Repair.** Put the source refusal before every proof-suite build in the gate
and supported proof entry point, and make the entry points agree about the
statement and witness check. Test ordering through the actual entry points,
with a harmless elaboration error as here, rather than only through the
standalone checker. Clarify whether `make proofs` promises the complete
statement check: evidence-assumptions.md section 1 presents its suite as
template instances with witnesses, whereas the target currently runs neither
check. Narrowing the pre-build promise instead requires M8-T5b and the person;
it is not a silent implementation fix.

**Owner.** Builder, a follow-up to M8-T5h/M8-T4 for the proof entry-point order;
M8-T5b for the package wording and routing. Any necessary governance edit to
gate/check scripts follows the repository's human rule. No Templates.lean or
prover-statement change is required by this finding.

## F2 — a quoted attribute registers an elaborator despite the source check

**Sentence.** The same section 1 refusal, including its claim that only the
permitted commands can supply the tags and the declaration ranges on which the
listing relies. The checker explicitly promises to refuse attributes that
register elaboration code, including command_elab, before building the file.

**Scenario and evidence.** `QuotedAttribute.lean` contains:

```lean
@[«command_elab» Lean.Parser.Command.check]
def reviewMessage : CommandElab := fun _ =>
  logError "M8_T7_R4_QUOTED: registered elaborator ran"
#check Nat
```

Lean accepts the quoted attribute as the ordinary command_elab attribute. The
standalone checker on the full snapshot reaches the marked error during its
suite build and returns 2, `lake build ProofRegression failed`, with no source
refusal. Removing only the guillemets gives the expected source refusal,
`nothing was built`, in the committed reproducer's control. The source reader
in main's check-proof-statements.sh erases every `«…»` identifier before its
attribute reader sees the name (scan_file, around line 211); consequently
DENY_ATTRS never sees this attribute. This failure remains if F1's entry-point
order is corrected: it occurs in the checker itself.

**Repair.** Judge attributes by the identifiers Lean parses, including quoted
spellings, before elaboration. Preserve ordinary quoted data identifiers
without treating a quoted attribute name as blank text. Establish that the
reader's accepted syntax cannot register elaboration code; extending the list
of raw words alone does not address this scenario. Retain both the quoted
case and the ordinary-spelling control. The probe only reports an error; no
file or process IO, fabricated proof, or environment-changing payload is needed
to contradict the pre-build rule.

**Owner.** Builder, follow-up to M8-T5h's source reader; M8-T5b for the package's
claim and the design/routing of its repair. No finding against a prover's
statement or the trusted template implementation follows from this probe.

## What did not break

The full snapshot combined main's Lean libraries and scripts, the amended
M8-T5 doc, and `lean/ProofRegression/` from M8-T3a `9d034924e`, M8-T3b
`132a3b71e`, and M8-T3c `c8f261e6e`. I read each branch's
`git diff main...<branch> -- lean/ProofRegression/`, then built the combination.
The unmodified snapshot built successfully (104 jobs); the statement check
reported `ok (12 statements, 12 witnesses, 4 templates in the doc)`.
The schemas were checked as built values, including loopInv's new fingerprint
`44fddaf6808f6b04cf36fe7b7dcbc5f204cb9f7fa9b71de0c8889e2c14f6fe8d`.
Readback with `#check` of all twelve elaborated types agrees with the schemas.

| Branch / statement | Reading against its amended template |
|---|---|
| T3a / gcdEuclid_correct | funCorrect; nonnegative signed inputs; total Nat.gcd specification. |
| T3a / gcd_correct | funCorrect; the recursive model, same meaningful domain and specification. |
| T3a / sum_correct | funCorrect; every non-null array, including wrapping sums; independent list sum. |
| T3a / gcdSubtract_eq_gcdEuclid | equivModel; positive inputs; the local hand-written euclid, not the generated gcdEuclid, is the left side. Its module header explicitly says this. Zero is intentionally outside the precondition. |
| T3b / popTricks_counts_set_bits | funCorrect; all 32-bit inputs; counts the 32 bits by an independent fold. |
| T3b / crc32Step_is_crc32_byte_step | funCorrect; all crc/byte pairs; eight reflected polynomial steps. |
| T3b / adler32_is_rfc1950_adler32 | funCorrect; non-null byte arrays; independent modulo-65521 accumulator and packed result. |
| T3b / crc32_returns_on_every_array | exnFree; all non-null arrays; proves normal return, without claiming the full CRC value. |
| T3c / search_exnFree | exnFree; any non-null array and any key, without requiring sortedness. |
| T3c / search_loopInv | loopInv; sorted inputs; postcondition relates the input/key to a hit or insertion point; also returns on `[1,3,5]`, key 3. |
| T3c / triSum_loopInv | loopInv; every n; input-dependent pair sum at normal exit, and return on n=4. The exposed theorem is partial correctness even though its proof establishes more. |
| T3c / dotPrefix_exnFree | exnFree; first array present, second sufficiently long, or first empty and second null. These are meaningful sufficient conditions, not a singleton witness. |

All twelve have decided witnesses in their statement modules. The axiom
listing and audit returned 0; the four T3b certificate axioms are left to the
audit by kind and accepted there by name and certificate type. A fresh
false-precondition statement without a witness built but the statement check
correctly refused it; adding the witness failed `decide`. A fresh precondition
that named the model was refused by the reach rule. The main TemplatesTest
module built, including all four zero-parameter instances and the two-parameter
instances, ordinary achatesInput and reserved-placeholder tests.

The implementation I read uses one elabHole for the term holes and witness
inputs, clears local contexts, checks closure/coercion insertion, derives the
model module root without an option, checks generated proper prefixes, and
walks the registered model/block roots with the matcher exception. It inserts
the checked binder types and closed expressions into the parsed schema. No
additional weakening of those four type constructions was found. F1/F2 concern
the preceding source restriction, not a kernel proof of a different schema.

Vacuity remains deliberately possible in the ways section 5 discloses: a
loopInv postcondition `fun _ _ => True` with one terminating witness, or a
functional-correctness precondition admitting just one input. The witness
excludes an unsatisfiable precondition; it does not make either example useful.
EquivModel does not imply termination, and loopInv does not imply termination
on every permitted input. None of these limitations is hidden by the amended
schema or by the twelve statements above. No prover-owned finding is open.

## The other promise texts and the limits of PLAN section 9

The amended null-row explanation now distinguishes a value the Lean types can
hold (`none`) from a value the comparison accepts outside a nullable boundary.
For `first(new int[1][])` the input is outside nonnull's reachable-child
condition; it is not evidence that the model's type cannot hold the row. The
marker-entry exception, the nine manifest words and the product of written
parameters agree with the cited ownership/naming rules. No new assumes word
was introduced by the package diff. licenses.md is unchanged in that diff;
its gate check still explicitly stops at the recorded upstream reading.

The launch frame is stated as a condition, not advertised as a checked fact:
an extraction via a main jar with extra exports is outside the new frame, and
the IR alone cannot establish how extraction started. Initialization failures,
recursive initialization on the same thread, and an erroneous class at entry
are explicitly placed by clinit_ok; this reading agrees with
[JVMS 21 section 5.5](https://docs.oracle.com/javase/specs/jvms/se21/html/jvms-5.html#jvms-5.5).
No Java launch probe was needed for the two findings.

Concrete cases the checks cannot establish universally are already disclosed:
`while (true) {}` versus a computation that merely exceeds the timeout;
`h(int[][] a)` replacing a row after writing it while the caller retains that
row; an argument also reachable from a static in an unanalysed class; a later
JVM running the same input; and a proof about a corpus or generated method
when all twelve suite statements concern fixtures. Those are limits of the
evidence or explicit exclusions, not new claims of test coverage. I found no
additional unresolved term or contradiction in these texts requiring a third
finding. This is a review of their promises, not a new universal JVM proof or
a rerun of the recorded corpus/census measurements.

## Reproduction and session checks

Committed probes and driver: `tests/fixtures/review/M8-T7-r4/`. Run:

```sh
taskset -c 8,10 python3 tests/fixtures/review/M8-T7-r4/reproduce.py --ref main
```

Observed exit 1: ordinary-attribute control passes; F1 and F2 remain open.
The driver uses fresh build/ scratch and a minimal Lake package; both cases
were additionally reproduced on the full twelve-statement snapshot above.
No wall-clock assertion or file/process IO appears in either Lean probe.
These are Lean checker tests, exempt from the JVM fixture marker by
docs/fixture-format.md section 1; achates evidence does not judge them.

Full-snapshot commands were `lake build AchatesProof ProofRegression`,
`bash scripts/check-proof-statements.sh`, `lake env lean CheckTypes.lean`,
`lake env lean --run ../scripts/print_axioms.lean AchatesProof <the eleven
statement modules>`, and `bash scripts/audit-axioms.sh <listing>`, inside the
snapshot as appropriate. Raw evidence stays under build/. Selected records:

| Record under build/m8-t7-r4-second/ | Bytes | SHA-256 |
|---|---:|---|
| build.log | 38877 | 3cbfe61f935aa8820703d3020112bcaae6b3736e705123ad65a9b53a77c5b6b3 |
| statements.log | 81 | 30189466b2990240bac3e77de04a66a6d77c6be6b10a5ba94ba79e7a60be7290 |
| audit.log | 1202 | 55e72fda073b9573f5f6e8ecfa6ecd5f0af779ecf4aa8f310114f4f1390842f4 |
| order-proofs.log | 35166 | 5270a138a217fff4b5ba17c0833b5493e6c3450afdb20be990efc1e1b01ae47d |
| quoted.log | 1991 | aa2fcea7e7e63fcaefae52b03bb22571f5a15a22ae743cc3b9b53969dc7bd431 |

The required foreground root Gradle command
`./gradlew -q -Pachates.t0=true test :frontend:cli:installDist` passed, exit 0.
No product, promise, governance or prover source was edited. No full gate was
requested for this package-opinion acceptance (M8-T7); this is not a merge or
a product-code review request. Commit t0 results are recorded in STATUS.md.
