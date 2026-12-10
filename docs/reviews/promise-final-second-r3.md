status: rejected

Recommendation: do not approve the amended final package yet. F1–F3 remain open;
the person decides. This is M8-T7's second opinion, round 3, on M8-T5 (2026-10-26),
not approval or rejection of the promise on the person's behalf.

## Property and scope

Every suite statement must have precisely its approved schema, instantiated with
the permitted holes, and a decidable witness in its module. The package must
accurately distinguish what the command and checks enforce from what a reviewer
must establish, and must not present finite tests as proof of the JVM claim.

Prerequisites passed before any edit: clean tree; main's first-parent history
contains `Merge M8-T5f`, at `80972075a`. Package head: `f06138d54`; approval baseline:
`81d9db0a6`. Prover heads: M8-T3a `9d034924e`, M8-T3b `132a3b71e`, M8-T3c
`c8f261e6e`. Read the package diff since that approval, all six current promise
files, relevant PLAN §§6, 9, 11.7, 13 and naming/ownership contracts, and main's
`Templates.lean`, `check-proof-statements.sh`, `check_statements.lean`. Read the
three requested prover diffs and inspected all twelve elaborated statement types.
No review file or note was opened. Independence limitation: the required initial
STATUS read exposed prior-review summaries and the architect's status summaries;
these were not used as evidence. The specified prerequisite log was read with
subjects; subsequent history was read only as hashes and dates.

## F1 — the provenance assertion is false for the suite's own bv_decide proofs

**Sentence.** `proof-templates.md` §1, first binding bullet, says Lean records no
range for declarations it makes itself, expressly including “a `bv_decide`
auxiliary”; untagged propositions with ranges are consequently refused. Section 5
allows `bv_decide`, and `evidence-assumptions.md` §1 describes the suite's gate step.

**Scenario and evidence.** Build main's library and checks with the three prover
branches' files, without changing any proof. Lean succeeds, 71 jobs. The statement
check then exits 1, reporting these four declarations as lacking a template:

```
ProofRegression.Adler32.adler32_is_rfc1950_adler32._native.bv_decide.ax_11
ProofRegression.Adler32.adler32_is_rfc1950_adler32._native.bv_decide.ax_5
ProofRegression.Crc32Step.crc32Step_is_crc32_byte_step._native.bv_decide.ax_11
ProofRegression.PopTricks.popTricks_counts_set_bits._native.bv_decide.ax_9
```

A direct environment inspection finds `isAxiom=true, range=true` for the PopTricks
and Crc32Step declarations. Their types are the native certificate verifier's
`= true` propositions, not statements the prover wrote. Main's axiom audit accepts
them as the separately reported native dependencies and exits 0. Thus a range
alone does not establish the claimed provenance. The twelve user statements and
twelve witnesses are present; this is a check failure, not a prover-statement
failure. No theorem should be rewritten merely to avoid the supported tactic.

**Repair.** Give genuine native proof auxiliaries a measured, defensible provenance
rule, retaining rejection of hand-written propositions and fake internal-looking
names; do not replace this with a broad name-prefix exemption. Correct the
package's universal claim about ranges. Exercise the check on the actual M8-T3b
proofs as well as synthetic listing tests.

**Owner.** Builder, M8-T5f follow-up, for the listing/check; M8-T5b for the package's
provenance text. No repair assigned to M8-T3b's statements.

## F2 — loopInv has no well-formed zero-parameter instance

**Sentence/schema.** Section 2 permits one binder per model parameter and cites
`docs/naming.md`, “The shape of a method,” which explicitly includes a method
without parameters. Section 3.2 permits a model with no loop, but its schema starts
`(∀ $binders*, $pre $args* → …)` and §1 allows only the stated substitution.

**Scenario and evidence.** A method `static int seven() { return 7; }` has a model
constant of type `JResult JInt`. `ZeroArgs.lean` instantiates this allowed signature
with `pre := True`, `post := fun _ => True`, and the empty witness tuple. The
substituted schema contains `∀ ,` and Lean refuses it:

```
<input>:2:7: expected '(', '[', '_', '{', '⦃' or identifier
```

`Controls.lean` builds `exnFree` and `funCorrect` statements and witnesses on the
same zero-parameter model. Thus this is not a general restriction to methods with
parameters. The `$pre` row's unconditional sentence that `True` alone is refused
also disagrees with these successful zero-parameter instances. A no-argument
method containing a loop has the same schema problem; it is not about the loop
proof technique.

**Repair.** Specify zero arity consistently, including its proposition-valued
`pre`, result-valued `spec`, and empty witness. Amend the locked `loopInv` schema
or explicitly limit its domain; do not silently remove the quantifier in command
code outside §1's approved substitution rule. If the schema changes, update its
copy and fingerprint together, then test zero arity and the existing positive-arity
instances.

**Owner.** M8-T5b for the template and its domain; builder-trusted M8-T5e follow-up
for any corresponding command/schema-copy implementation.

## F3 — a binder-name refusal is absent from the complete hole rules

**Sentence.** Section 2 says the binder names are the prover's, and lists distinct
names, `r`, `hpre`, and names beginning with `_root_` as the name checks. The table
is introduced as the rules the command checks, with nothing left to the reader.

**Scenario and evidence.** `BinderName.lean` has the single binder
`(achatesInput : JInt)`, a true precondition, an identity model, and witness zero.
It meets those published rules, but main's command refuses it:

```
binders names rule: distinct names, not r, hpre or achates-prefixed
```

Changing only the binder to `x` builds (the third positive control). The code at
`Templates.lean:234` additionally rejects names whose whole spelling or last string
component starts with `achates`. This is a coverage/documentation mismatch, not
an unsound theorem.

**Repair.** State the reserved `achates` prefix rule precisely in the table, with
its reason (protecting substitution placeholders), or have the trusted owner
implement a justified alternative that still prevents placeholder capture. Do
not loosen the guard just to pass this probe.

**Owner.** M8-T5b for the missing package rule; builder-trusted M8-T5e follow-up only
if the implementation policy changes.

## Statement review and remaining checks

All twelve declarations are their amended schemas, with full model parameter
types, independent closed specification/precondition/postcondition terms, and
same-module witnesses. Inspection found no weaker outer type or hidden premise.
The following describes the scope actually proved, including its restrictions:

| Task | Statement | Reading checked |
|---|---|---|
| M8-T3a | `sum_correct` | Every non-null array; signed integer sum reduced to 32 bits; overflow witness |
| M8-T3a | `gcd_correct` | Recursive gcd on two nonnegative signed ints, including zero |
| M8-T3a | `gcdEuclid_correct` | Iterative gcd on the same domain |
| M8-T3a | `gcdSubtract_eq_gcdEuclid` | Positive signed ints; equality to the hand-written consumer `euclid`, which calls no model |
| M8-T3b | `popTricks_counts_set_bits` | All 32-bit inputs; independent per-bit count |
| M8-T3b | `adler32_is_rfc1950_adler32` | All non-null byte arrays; Nat fold modulo 65521 |
| M8-T3b | `crc32Step_is_crc32_byte_step` | All CRC states and bytes; eight-step reflected CRC fold |
| M8-T3b | `crc32_returns_on_every_array` | Normal return for every non-null byte array; no checksum-value claim |
| M8-T3c | `search_exnFree` | Non-null array, any key; no sortedness needed for normal return |
| M8-T3c | `search_loopInv` | Sorted signed elements; returned index finds key, or negative result describes insertion point; returning witness |
| M8-T3c | `triSum_loopInv` | All signed inputs; partial correctness for the nested sum; returning witness at 4 |
| M8-T3c | `dotPrefix_exnFree` | Non-null first array and sufficiently long second array; null second array allowed only for an empty first |

The witnesses are concrete nontrivial inputs, including wrapping sum values,
nonempty arrays, a high-bit byte, positive gcd inputs and an interior search hit.
`Weak.lean` confirms that a singleton precondition and a universally true post
remain admitted; §5 explicitly discloses both, so these are not additional open
findings. A witness rules out an unsatisfiable precondition, not weak content.
`loopInv` remains partial correctness plus one successful return, as amended.

The shared substitution code elaborates the schema text with checked expressions
inserted for the holes and binder types; it introduces no weaker conclusion for
the twelve statements. Model provenance is derived from the statement module's
root and generated-constant prefixes, with no configurable option. The reach
walk uses the model and Lean's recorded packed definitions, visits types and
values, and exempts only registered matchers from the root-name test. Both
statement holes and witness inputs call `elabHole`. Witnesses read the recorded
model, check the loop witness, and kernel-check the proposition's syntax roundtrip.
No new counterexample to those mechanisms was established in this round.

Executed controls: three statements/three witnesses pass the check against the
four built schemas; changing one schema byte in a scratch document is refused;
`_vacuous` with `pre := False` builds as a statement but is refused by the check
for its missing witness; a precondition reading the model is refused by the reach
rule. The built schema values agree with all four current document blocks.

## Package beyond the templates

No new open finding was established outside `proof-templates.md`. The manifest
vocabulary agrees with main's `OwnChecker.assumes`; no `assumes` word was added.
The amended array/null explanations now distinguish values the Lean type can
hold from values the promise compares. For `first(new int[1][])`, the reachable
null row violates `nonnull`; returning a null row at an unflagged boundary still
cannot agree. This matches the ownership boundary rather than assuming `Option`
cannot represent null.

The new launch condition expressly excludes a main jar whose manifest grants
extra access. The [JAR specification](https://docs.oracle.com/en/java/javase/21/docs/specs/jar/jar.html#main-attributes)
confirms that executable-jar attributes can grant exports/opens or start an agent.
Initialization scenarios were read against [JVMS §5.5](https://docs.oracle.com/javase/specs/jvms/se21/html/jvms-5.html#jvms-5.5):
failure before method entry is outside an activation, while a failing initializer
started during it is covered by `clinit_ok`. No new launch measurement is claimed.

The package expressly admits these limits of PLAN §9, rather than promising the
checks establish them: an endless loop's `div` cannot be confirmed by a timeout;
a write to an object subsequently removed from an argument's footprint is not
observed by the final-state comparison; another JVM's classes/native effects need
conditions or inspection beyond tests on the pinned JVM; upstream license texts
are not reread by the gate; and the proof suite currently samples fixture methods
only, not generated programs or corpus methods. These are concrete scenarios the
stated checks do not settle, already bounded by the text, not new F-items.

## Reproduction and session validation

Filed `tests/fixtures/review/M8-T7-r3/`: command probes, positive/negative controls,
and `reproduce.py`. These are Lean checker scenarios, not JVM verdict fixtures;
no `achates-fixture` marker or inapplicable `achates evidence` claim is made.

```
taskset -c 8,10 python3 tests/fixtures/review/M8-T7-r3/reproduce.py
```

Executed result: exactly F1, F2 and F3 fail; the positive controls pass. Raw output
is under `build/m8-t7-r3-repro-iegf3u_a/`; further type, range, axiom and negative
control evidence is under `build/m8-t7-r3/`. The driver records input hashes and
reconstructs the evidence; raw logs are not committed. The combined prover build
and axiom audit succeed; the statement check fails only as F1 describes.
Required foreground root Gradle command: exit 0. `make t0` and the normal commit
hook are recorded in STATUS. No gate: this is the package review, whose M8-T5
acceptance calls for no gate before the person's lock; no product or promise file
was edited.
