status: rejected

Recommendation: do not approve the final package yet; F1–F4 remain open. This
is the independent second opinion for M8-T7, round 2, not the person's approval
decision. No earlier review or note was opened.

## Scope and property

At entry the tree was clean. Main's first-parent history contains the required
M8-T5d merge (`050613b47`); main inspected was `38b38fd0c`. The package was
`05916ac4b` on M8-T5. Read the diff from v5's approval (`81d9db0a6`), the current
promise files, PLAN §9, the relevant ownership, IR and naming rules, and main's
`Templates.lean`, `check-proof-statements.sh` and `check_statements.lean` using
`git show`. Prover ranges: `main...M8-T3a` (`9d034924e`), `main...M8-T3b`
(`132a3b71e`), `main...M8-T3c` (`c8f261e6e`), restricted to `lean/ProofRegression/`.
History was read without subjects; the required merge message was tested as a
predicate without printing it. Work ran on cores 8 and 10, without timed tests.

**Property:** every admitted suite statement must be the elaboration of one
approved schema over the documented holes and an actual generated method,
with a same-module, decidably checked witness. The package must distinguish
this mechanical guarantee from the semantic strength and JVM correspondence
that these checks cannot establish.

## F1 — the checker loses statements with internal-looking names, including an unwitnessable theorem

**Sentence:** proof-templates §1 says a handwritten theorem is refused and
“every statement has an `achates_witness` in its module”; §4 says the witness
excludes an unsatisfiable precondition.

**Scenario:** `ReviewHidden.lean` declares ordinary theorems named `_hidden`,
`proof_123` and `match_123`. It also declares:

```lean
achates_theorem exnFree _vacuous (x : JInt) where
  (pre := fun _ => False) (model := _root_.tricky.AlgoPopCount.popTricks) := by
  exact False.elim hpre
```

There is no witness, and none can exist. The module builds and the full
statement check exits 0. `check_statements.lean` filters names through
`isElaboratorName` before inspecting their tags or propositions. These are
legal user-chosen names, so all four declarations disappear. A normally named
False-precondition theorem's attempted witness does fail at `decide`.

**Repair:** do not identify elaborator-owned declarations by these name shapes
alone. Enumerate tagged statements before filtering; establish provenance for
untagged exclusions or refuse the ambiguous user declarations at the source.
Require the missing witness even for a tagged name beginning with `_`.

**Owner:** builder, the statement check (M8-T5d follow-up). M8-T5b must keep the
package's binding claim pending until repaired. Fixture: `ReviewHidden.lean`.

## F2 — witness elaboration omits the promised reach and coercion checks

**Sentence:** proof-templates §2 applies its rules to “each `$witness`”, says
“a term that needs a coercion to reach it is refused”, and forbids transitive
references to the model. Section 4 explicitly refers witnesses to §2.

**Scenario:** `ReviewWitness.lean` proves an ordinary `exnFree` statement for
popcount with `pre := fun _ => True`. Either of these independently supplies
its only witness and passes the full check:

```lean
achates_witness exnFree returns
  (let f := _root_.tricky.AlgoPopCount.popTricks; 0#32)
def boxed : {x : JInt // True} := ⟨0#32, trivial⟩
achates_witness exnFree returns boxed
```

The first closed term names the model; the second needs the subtype coercion.
The statement command uses `elabClosed` and `checkReach`, but `elabWitness`
uses `elabTermEnsuringType` and a free/metavariable check without those two
checks. A model-dependent *precondition* is correctly refused by `checkReach`.

**Repair:** share the closed/typed/coercion/reach validation with witness
elaboration, using the statement's actual model as the forbidden root. Apply
it to witness-command arguments even when a loop statement already checked
its own witness terms. Preserve the proposition round-trip and `decide` checks.

**Owner:** builder-trusted, Templates.lean (M8-T5c follow-up); M8-T5b owns any
template-rule amendment. Fixture: `ReviewWitness.lean`, tested with each
witness separately. This is a contract violation, not a false kernel theorem.

## F3 — the suite can choose its own model provenance boundary

**Sentences:** proof-templates §1 describes a theorem about a generated Lean
function; §2's `$model` row says “Never … a function the prover wrote”. The
prefix option is described as a consumer's way to name its emitted package.
The existing generated-source check protects `ProofRegression.Models`.

**Scenario:** `ReviewFakeModel.lean`, outside `Models/`, contains only
`def reviewFake (x : JInt) : JResult JInt := .ok x`. A second suite module imports
it, sets `achates.modelModules "ProofRegression"`, and proves `funCorrect`
for `_root_.reviewFake`, with identity specification and witness `0#32`.
The full statement check passes. The model is handwritten and has no extracted
method. It lies outside the generated-model directory checked by
`proof-models.sh`; its definition is not a proposition, so the statement
listing adds no obstacle. This is a trivial proof about the wrong provenance,
even though its equality and fingerprint are correct.

**Repair:** bind suite model provenance to the generated-source boundary;
refuse proof-source overrides of that boundary, or independently check every
tagged statement's resolved model against the audited generated modules.
Keep consumer configuration separate from suite authorization. State this
distinction in §2 rather than implying that a configurable prefix establishes
origin by itself.

**Owners:** builder for the suite check (M8-T5d follow-up), M8-T5b for the package
and boundary design; builder-trusted if Templates.lean gains provenance
metadata. Fixtures: `ReviewFakeModel.lean`, `ReviewFakeClaim.lean`.

## F4 — the explanation of the auxiliary-name restriction is false

**Sentence:** proof-templates §2's `$model` row bans last components
`loop<digits>`, `outline<digits>`, `join<digits>`, then says “a method so named
is refused by the emitter, so nothing is lost”.

**Scenario:** `public static int loop1(int x) { return x; }` in class `Names`.
Extraction, checking and emission all succeed; the generated definition is
`Names.loop1 (p0 : JInt) : JResult JInt`. Its emitted module builds. A
`funCorrect` identity theorem using that model fails with “loop, outline and
join functions are forbidden”. This is an ordinary method, not an auxiliary.
`docs/naming.md`, “Functions of a method”, excludes colliding names *under an
existing method's name*, not every method with that final component.

**Repair:** correct the package's claim of no lost coverage. Either explicitly
acknowledge the template restriction, or distinguish actual auxiliaries using
method provenance and admit this method. Do not change the emitter to make the
incorrect explanatory sentence true.

**Owner:** M8-T5b; builder-trusted only if the command's rule is changed.
Fixture: `NameBad.lean` and the Java scenario generated by `reproduce.py`.

## Prover statements and checks that did not break

All twelve statements build in the assembled snapshot (103 build jobs).
The baseline check reports **12 statements, 12 witnesses, 4 templates**.
Their elaborated types were inspected, and the axiom audit passes: standard
axioms, with the `bv_decide` certificate axioms reported separately.

| Branch / statement | Template | Reading against the amendment |
|---|---|---|
| T3a `sum_correct` | funCorrect | Every non-null array; wrapping sum of its signed values |
| T3a `gcdEuclid_correct` | funCorrect | All nonnegative signed inputs, including zero; `Nat.gcd` |
| T3a `gcd_correct` | funCorrect | Same domain/specification for recursive gcd |
| T3a `gcdSubtract_eq_gcdEuclid` | equivModel | Positive inputs; `euclid` is handwritten in the statement module, calls no model, and uses remainder recursion |
| T3b `popTricks_counts_set_bits` | funCorrect | Every 32-bit input; independent bit-by-bit fold |
| T3b `crc32Step_is_crc32_byte_step` | funCorrect | Every CRC/byte pair; eight polynomial steps |
| T3b `adler32_is_rfc1950_adler32` | funCorrect | Every non-null byte array; modular Adler fold |
| T3b `crc32_returns_on_every_array` | exnFree | Every non-null byte array; normal return |
| T3c `dotPrefix_exnFree` | exnFree | Length precondition; also allows a null second array when the first is empty |
| T3c `search_exnFree` | exnFree | Every non-null array and key, no sortedness requirement |
| T3c `search_loopInv` | loopInv | Sorted non-null arrays; postcondition relates original array/key to found index or insertion point; return on the same witness |
| T3c `triSum_loopInv` | loopInv | Every signed input; result is the wrapping sum over pairs below its nonnegative part; return at witness 4 |

No prover-statement finding is open. These witnesses are substantive inputs;
the preconditions neither imply the algorithmic conclusions nor restrict them
to just the witnesses. The loop statements assert partial correctness and a
witness return, as amended; they do not assert an exposed loop-state invariant
or universal termination. Their input-dependent postconditions are not True.

The four schema copies match the document. The shared substitution elaborates
the schema with checked expressions embedded, rather than regenerating a
weaker type from a fingerprint. The check's self-test passes. Explicit controls
reject a subtype binder, a model-dependent precondition, and a false witness;
a normal theorem/witness pair passes. The same-module comparison in the shell
check is present. These successes do not close F1–F3.

Trivial instances remain intentionally admitted by §5: a singleton precondition,
`post := True`, a constant specification for a constant method, or a consumer
alias of another model. The amended text assigns their substantive review to
the reviewer. They are not additional findings. F1 is different: it defeats
the promised existence of any satisfying input at all.

## Package limits and evidence

The nine manifest words match `OwnChecker.assumes`; no new word was found.
The amended null-row explanation distinguishes an internal `none` from a JVM
value admitted by the non-null boundary relation. The ownership rules refuse
null row stores and unflagged null returns. No additional contradiction was
found there.

The launch restriction is an explicit scope condition, not a check that the
document records. A `java -jar` launcher agent runs before main, as the
[Java 21 JAR specification](https://docs.oracle.com/en/java/javase/21/docs/specs/jar/jar.html#main-attributes)
states; the amended package excludes that launch. Initialization failure and
waiting scenarios were read against
[JVMS §5.5](https://docs.oracle.com/javase/specs/jvms/se21/html/jvms-5.html#jvms-5.5).
No claim of having rerun the earlier launch measurements is made here.

PLAN §9 cannot establish universal JVM/model agreement: an infinite loop cannot
be confirmed by a timeout; a retained interior reference after row replacement
is outside the comparison; an unexpected subclass can evade a field-only value
comparison; and no current proof concerns a generated or corpus method. The
package now explicitly states these limits. The proof suite proves model
properties, not the translation claim. No extra open finding is assigned to
these disclosed limitations or to the unchanged license policy.

Durable scenarios and the executable driver are in
`tests/fixtures/review/M8-T7-r2/`. The driver exits 1 with F1, F2-reach,
F2-coercion, F3 and F4 reproduced separately; its baseline and controls pass.
Lean/checker probes are outside the JVM fixture-header/evidence format
(`docs/fixture-format.md` §1), so no Java verdict or golden was changed.
Raw logs stay under `build/m8-t7-r2/`; none is committed. Reproduce with:

```
taskset -c 8,10 python3 tests/fixtures/review/M8-T7-r2/reproduce.py
```

Required root Gradle command: exit 0. Commit validation is recorded in
STATUS.md. No gate on this promise-review branch (M8-T5's acceptance rule);
the package still awaits the person's lock. This review changes no product
code, promise text, governance, or existing fixture.
