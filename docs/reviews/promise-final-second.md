status: rejected

Recommendation: withhold the final approval until F1–F5 are resolved. This is the independent M8-T7 recommendation; the person decides. None of these findings demonstrates a false Lean theorem or a JVM/model disagreement.

## Scope and property

2026-10-26, lane L1 (cores 8 and 10), nothing timed. Session A's completion line was present and the worktree was clean before the claim. Read no other review and no note. The log was read with hashes and dates only.

The suite's statements must instantiate exactly the four schemas, about the generated method functions, with a closed input whose precondition Lean proves by `decide`; their stated meaning and the binding mechanism must describe what is actually checked. The JVM promise remains conditional on A, and finite testing or a theorem about a model must not be presented as a proof of that correspondence.

Read the package diff from v5 approval `81d9db0a6`, the current six `docs/promise/*.md` files, PLAN §§6, 9, 11.7 and 13, M8's plan/tasks, and the relevant ownership, IR and naming contracts (manifest words, boundary types, method signatures, outcome types, linking and the tool JVM's permitted arguments). Compared `main`'s macros and statement checker with the draft, and each prover diff with its template. Snapshot identities:

| Source | Commit |
|---|---|
| M8-T5 package | `3daffc9d93bbde91d38a3d1ab6e0d30e88b52394` |
| main, macros and checking tools | `31107721d1a8b72a709c7e2747077fbf481d74e9` |
| M8-T3a | `df63d38f6e4eef1f1ac1dd99518610748521cf15` |
| M8-T3b | `eda71232f1bc7ed08324b4788a141b2e1ca68331` |
| M8-T3c | `4ece99e9b23d2a410679418e00db642d6a1e2823` |

## F1 — the fingerprint does not make macro changes require a package change

**Sentence:** `proof-templates.md` §1, the fingerprint bullet: “the macro cannot change without this file changing, which is a promise change.”

**Scenario:** change the `exnFree` branch of `Templates.lean` to construct `True`, retaining its hard-coded fingerprint. A theorem with `pre := fun _ => True` and witness zero still carries the same template tag; the fingerprint comparison still sees precisely the approved schema hash. Neither the schema hash nor its attribute hashes the macro's implementation or compares the elaborated proposition with the schema. The same issue exists for a harmless implementation change. This is a consequence of the code, not a claim that this mutation is present: the four current expansions have the correct formulas.

The next paragraph explicitly leaves a weaker expansion to human review, which is the accurate limitation. It contradicts the claimed mechanical implication above. PLAN §9 check 6 accepts any kernel-valid proposition; a valid proof of `True` cannot establish schema fidelity.

**Repair:** state that the fingerprint binds the *declared schema version*, while review binds the macro implementation to its meaning. Remove the converse implication, and say that an implementation change preserving the expansion need not change the schema. If automatic enforcement of that implication is intended instead, it needs an additional design and check; the existing hash does not provide it.

**Owner:** M8-T5b (package/binding description).

## F2 — the promised witness expansion is not the implemented declaration

**Sentences:** `proof-templates.md` §§1 and 4 say `achates_witness` expands to an attributed `example : pre witness := by decide`.

**Scenario:** the current command creates an accessible, freshly named **theorem**, `achatesWitness` (or a fresh variant), and tags that declaration. `main:lean/AchatesProof/Templates.lean`, lines 171–178, explains why: `example` discards its environment changes, including the attribute. A literal implementation of the promised `example` therefore leaves no witness for the imported-module checker to enumerate. In the probe below, `#check achatesWitness` succeeds and reports `True` at the supplied input. The compiled suite has twelve named, attributed witnesses and passes the checker.

The proposition and `decide` check are right; this is an inaccurate account of the binding, not a weaker witness.

**Repair:** replace the promised `example` expansion with a fresh named theorem, state that its implementation-chosen name is not part of the schema, and retain the exact precondition, closed-input, attribute and `decide` requirements. Reconcile the binding quotation with the plan's version through the owner, rather than changing the working implementation back to an `example`.

**Owner:** M8-T5b (package/template witness contract).

## F3 — the loop instances do not follow the template's explicit proof obligations

**Sentence:** `proof-templates.md` §3.2 says the proof is by `fixpoint_induct`, with the invariant as motive, “and the witness conjunct by evaluating the model on the witness through the generated equations.”

**Statements/scenario:** on M8-T3c, `AlgoNestedLoopsTriSum.lean`'s `triSum_loopInv` proves a stronger local total-correctness fact by induction on the remaining natural-number iteration counts. It then derives the first conjunct and obtains the second from `total 4#32`; it never uses `fixpoint_induct`. `AlgoBinSearchSearch.lean`'s `search_loopInv` does use `fixpoint_induct` for the general partial result, but its witness conjunct is `search_exnFree witnessA 3#32 (by decide)`, not an evaluation through the generated equations.

Both elaborated propositions exactly match the schema and both proofs build. The mismatch is with the additional prose obligation. Moreover §5's “Proof technique is not locked” leaves a reader uncertain whether that obligation is mandatory. The statement checker and kernel do not distinguish these proof strategies, so a green check cannot settle that ambiguity.

**Repair:** under the present explicit §3.2 requirement, use fixed-point induction for the nested-loop invariant and establish both concrete return witnesses through the generated equations. Alternatively, file the template issue with M8-T5b and have the person approve text that explicitly allows these stronger termination proofs and theorem-derived return witnesses. Do not weaken either postcondition or precondition to repair this.

**Owner:** M8-T3c (the two instances); M8-T5b owns any chosen change to the template instead.

## F4 — the equivalence instance supplies another model, not a consumer-written function

**Sentences:** `proof-templates.md` §2's `$fn` hole and §3.4's meaning require the consumer's function; §3.4 specifies “a function the consumer wrote” and permits it to call other models.

**Statement/scenario:** M8-T3a's `GcdSubtract.lean`, `gcdSubtract_eq_gcdEuclid`, supplies `fn := (_root_.tricky.AlgoGcdIter.gcdEuclid)`. Its elaborated statement is

```lean
∀ a b : JInt, 0 < a.toInt ∧ 0 < b.toInt →
  tricky.AlgoGcdIter.gcdEuclid a b = tricky.AlgoGcdIter.gcdSubtract a b
```

This is a substantive equivalence of two distinct generated algorithms, with witness `(12, 18)`; it is neither reflexivity nor an unsatisfiable domain. It nevertheless does not instantiate the specified consumer-written function. Its own introductory comment identifies the consumer function as another model. An independently implemented consumer could mishandle the zero or negative cases while this theorem would continue to establish only the model-to-model comparison on positive arguments. The kernel and fingerprint cannot check authorship or this intended use of the hole.

**Repair:** supply and compare a consumer implementation, retaining a meaningful domain and independent behavior (a natural-number gcd packaged as `JResult`, for example). If model-to-model equivalence is also intended as an allowed `$fn`, ask M8-T5b to say so explicitly and distinguish that evidence from the consumer use case. An unexplained alias introduced only to satisfy the wording would not exercise the intended consumer implementation.

**Owner:** M8-T3a (statement); M8-T5b owns any extension of `$fn`'s contract.

## F5 — the evidence table overstates the suite's source coverage

**Sentence:** `evidence-assumptions.md` §1, check 6, describes theorems about generated Lean functions “of fixture, generated and corpus methods.”

**Scenario:** the twelve reviewed theorems import nine model directories. Every `SOURCE` names `tests/fixtures/expected/{ir,manifest}/javac/java/tricky/...`; none is a generator output or a corpus method. A change that makes a real-library model difficult to prove can therefore leave all twelve proofs green. PLAN §9's proof check can establish the submitted proofs, not coverage of absent source classes. All nine *Lean models* being generated by the emitter is not the separate category of *generated programs* in PLAN §9.

**Repair:** describe the present suite as fixture-based and identify generated-program and corpus proof coverage as absent, or arrange the missing targets before making the three-category claim. If the row is intended to describe permitted sources rather than achieved coverage, label it that way and give the actual coverage separately. The row must not silently substitute an intended M8 target for current evidence.

**Owner:** M8-T5b (package's evidence claim).

## Macro and statement checks that passed

Recomputed all four schema hashes, including final newlines. Each equals both the table and `main`'s `fingerprints` entry: `exnFree` `6d59ed95…`, `loopInv` `89785be3…`, `funCorrect` `833ae01b…`, `equivModel` `cfa1f216…`. Read every expansion: ordered binder arguments, the `hpre` premise, existential normal result, result equality, consumer/model equality, and both loop conjuncts agree with the schemas. The witness command checks closed inputs, arity, the loop witness's identity, round-trip proposition equality and `decide`.

The following are readings of the elaborated types, not just their theorem names. All twelve built and all twelve witnesses passed.

| Branch / statement | Template and effective property | Result of review |
|---|---|---|
| T3a `sum_correct` | `funCorrect`: every non-null array, signed element sum reduced to 32 bits | Exact schema; independent mathematical sum; witness wraps |
| T3a `gcdEuclid_correct` | `funCorrect`: both arguments nonnegative, result `Nat.gcd` | Exact schema; includes zero and `(0,0)`; MIN intentionally outside domain |
| T3a `gcd_correct` | `funCorrect`: recursive gcd on the same domain | Exact schema; same independent specification |
| T3a `gcdSubtract_eq_gcdEuclid` | `equivModel`: two positive arguments | Exact formula and real domain; F4 about the `$fn` contract |
| T3b `popTricks_counts_set_bits` | `funCorrect`: every 32-bit value, count bits by a fold | Exact schema; includes MIN and all-ones; specification does not repeat the bit hack |
| T3b `adler32_is_rfc1950_adler32` | `funCorrect`: every non-null byte array, natural-number Adler fold | Exact schema; unsigned bytes, modulus and initial state agree with RFC 1950 |
| T3b `crc32Step_is_crc32_byte_step` | `funCorrect`: every state and byte, eight reflected polynomial steps | Exact schema; branch specification independently describes the mask implementation |
| T3b `crc32_returns_on_every_array` | `exnFree`: every non-null byte array returns normally | Exact schema; no bounded-length precondition beyond the model type |
| T3c `dotPrefix_exnFree` | `exnFree`: non-null `a`, `b` long enough, or empty `a` with null `b` | Exact schema; relates both inputs; adds a valid zero-iteration case |
| T3c `search_exnFree` | `exnFree`: non-null array, any key, even unsorted input | Exact schema; no correctness or sortedness assumption smuggled into termination |
| T3c `search_loopInv` | `loopInv`: sorted non-null array, found index or full insertion-point property | Exact schema; substantive invariant/postcondition; F3 about the witness proof |
| T3c `triSum_loopInv` | `loopInv`: all ints, nested natural sum modulo 32 bits; negative `n` gives empty sum | Exact schema; substantive postcondition and stronger proof; F3 about proof obligations |

The six `funCorrect` specifications do not name their own model or its helper functions. The proof bodies may use generated equations, as intended. No statement assumes its own conclusion, restricts its input to the witness alone, or has an impossible precondition. `searchPost a key` and the triangular sum's postcondition retain the input binders under the universal quantifier; there is no capture or accidental universally true result predicate in these instances.

## Vacuity and limits of PLAN §9

A separate Lean probe against `main`'s unmodified templates used

```lean
def probeModel (x : JInt) : JResult JInt :=
  if x = 0#32 then .ok 0#32 else .div
```

With `pre := fun _ => True`, `post := fun _ => True`, and witness `0#32`, `loopInv` is provable by `⟨fun _ _ _ _ => True.intro, ⟨0#32, by simp [probeModel]⟩⟩`; its witness passes. The same model with an `exnFree` statement under `pre := fun _ => False` has a vacuous theorem but `achates_witness ... 0#32` is refused: `decide` proves the precondition false. Thus the witness excludes the advertised empty domain but does not imply termination on other inputs, a useful invariant, or a useful specification. Sections 3.2 and 5 already disclose that limitation; it is not an additional finding. Likewise an equality precondition admitting only zero, a constant specification for a constant method, and equality of two diverging functions are possible under the stated templates; their usefulness remains review work.

Other untestable or incompletely tested promises were checked against the package's stated limitations:

- For `while (true) {}`, no finite differential run establishes divergence. The package explicitly leaves finite-unfolding continuity to an argument and the runtime/emitter to trust; a timeout is not a pass.
- For a recursive method whose body could return but every available JVM execution overflows, a Lean normal-return theorem is still only a model theorem. `no_stack_overflow` restricts JVM executions; the template does not prove one exists.
- For `static final int[] T = {1}; static int[] f() { return T; }`, equal returned elements would not establish freshness from every static field. The package explicitly states that the monitor walks analysed statics only, whereas the promise speaks of every static field.
- A main jar with manifest `Add-Exports` can differ from a class-path launch without that attribute appearing as an explicit VM argument. The new launch condition excludes that run and explicitly says provenance is not recorded in the IR. No claim that the checker establishes the launch frame is made. The [Java 21 JAR specification](https://docs.oracle.com/en/java/javase/21/docs/specs/jar/jar.html#main-attributes) confirms the executable-jar attributes; this review did not repeat the forbidden note's measurement.
- An erroneous class or a failing initializer is excluded by `clinit_ok`; the method's own failed initialization can prevent entry entirely. This is consistent with [JVMS §5.5](https://docs.oracle.com/javase/specs/jvms/se21/html/jvms-5.html#jvms-5.5), rather than a promise that the model reproduces initializer effects.

The manifest's nine word families match `main`'s `OwnChecker.assumes`; no new `assumes` word was introduced. The unchanged comparison rows cover the current boundary types, nullable values, unsigned bits, object variants, void results and exception classes. No new gap was found there. The license rules are unchanged; this review found no new conflict in their text. The Adler specification comparison used [RFC 1950 §2.2 and §8](https://www.rfc-editor.org/rfc/rfc1950), not a builder's note.

## Reproduction and validation

No checkout was switched and no other worktree was used. An ignored snapshot under `build/m8-t7/snapshot/` was made from `git archive <main commit> lean`, with exactly the files of each `git diff main...M8-T3<x> -- lean/ProofRegression/` overlaid from the recorded branch commits. Copied `main`'s statement-check scripts and this branch's `proof-templates.md` into that snapshot. No tracked implementation, fixture or golden changed.

- In the snapshot's `lean/`: `lake build ProofRegression` — exit 0, 71 jobs.
- `bash build/m8-t7/snapshot/scripts/check-proof-statements.sh --root "$PWD/build/m8-t7/snapshot"` — exit 0: `12 statements, 12 witnesses, 4 templates in the doc`.
- An audit file imported the eleven statement modules and ran `#check @<statement>` and `#print axioms <statement>` for each of the twelve names above — exit 0. Only `propext`, `Classical.choice`, `Quot.sound`, and the expected native `bv_decide` declarations (Adler, CRC step, popcount) were reported. This was an independent type/dependency inspection, not a claim to have run the whole `make proofs` model-regeneration pipeline.
- The witness probe above ran with `#guard_msgs` checking rejection of the false precondition — exit 0. A named `achatesWitness` remained in the environment.
- Raw logs and snapshot stay under `build/m8-t7/`; no raw evidence is committed. The concrete review scenarios are recorded here under the promise-review procedure, not installed as JVM verdict fixtures.
- Required root Gradle command and commit-hook `make t0`: results recorded under the M8-T7 line in `STATUS.md`. No gate: docs-only, as M8's task rules require; the package remains a draft awaiting its human lock.
