status: rejected

Recommendation: do not approve the amended final package until F1 and F2 are
closed. This is the independent second opinion; the person decides.

## Scope and property

M8-T7 round 7, 2026-10-27, lane L1 (cores 8 and 10), no timed assertions.
The tree was clean at entry. Both required merges are among main's last eight
first-parent commits. Package: `df0c21553`; main: `36586939d`; prover heads:
M8-T3a `9d034924e`, M8-T3b `132a3b71e`, M8-T3c `c8f261e6e`.
Read the package diff from `81d9db0a6`, the current package, PLAN §9, the cited
ownership/naming rules, and main's requested proof implementation and gate
tests. No prior review or note was opened. Log output used hashes and dates;
the prerequisite merge names were checked separately in commit objects.

Property: a suite statement must be exactly its approved schema at permitted
holes, with a checked witness in its module. Source, tree and configuration
refusals must precede execution of unreviewed code, and changing any suite
source that affects those checks must invalidate their cached result.

## F1 — the gate executes configuration before its pin is checked

**Text.** `proof-templates.md` §1 says the source refusal guards against code
running “at the build, with the gate's permissions”, and that everything the
checkout supplies to the build has its guard, including configuration “fixed
by its pin”. §5 asks the reviewer to check the configuration check's order and
the gate's proof step. The pin comparison in `scripts/proofs.sh` is correctly
before that script's first Lake invocation, but is not before the gate's.

**Scenario and evidence.** Add `lean/lakefile.lean` containing:

```lean
import Lake
open Lake DSL
run_cmd Lean.logError "M8_T7_R7_CONFIG_EXECUTED"
package Achates
```

Main's `tier_gate` starts with `bg_begin_always` running
`env -C lean lake build AchatesExec AchatesProof conformance`
(`scripts/gate.sh:1301`, command array at 772). Its later `proofs` step is
indeed `make proofs`, but that is too late. Calling the real `tier_gate` with
only its scheduling seam made synchronous produces:

```
info: [root]: lakefile.lean and lakefile.toml are both present; using lakefile.lean
error: .../lean/lakefile.lean:5:0: M8_T7_R7_CONFIG_EXECUTED
```

The exact same plant passed directly to `scripts/proofs.sh --root` stops at
step 0 with `proofs: REFUSED, lean/lakefile.lean exists`, without the marker.
The probe performs no file/process IO. It executes the gate's actual first
build command and ends there; this is not a claim that a whole gate passed.
Eventual gate failure does not undo execution that its refusal was to prevent.

**Fixture.** `tests/fixtures/review/M8-T7-r7/lakefile.lean` and `run.sh` F1.
Against main: FAIL. The existing gate tests invoke `proofs.sh` directly for
configuration plants; their gate-route assertion checks only the later
`proofs` command and does not protect the earlier build.

**Repair.** Put the reviewed configuration preflight before every gate route
that invokes Lake or can build the suite, including the initial library build;
reuse one preflight rather than maintaining different checks. Add a route test
with this extra lakefile through the actual gate entry. Account for the
prelude's Lake calls too, rather than assuming `make proofs` is the first one.

**Owner.** Builder follow-up to M8-T5o for the gate/check; M8-T5b for the package
and routing. No Templates.lean or prover-statement change is indicated.

## F2 — ignored regular modules have no content in the proof key

**Text.** `proof-templates.md` §1: the definition includes every suite file,
and “no file Lake would build escapes the scan or leaves the key unchanged”.
It also says a statement without a witness does not pass the gate (§4).

**Scenario and evidence.** Create `lean/ProofRegression/.gitignore` naming
`Hidden.lean`. Keep `Hidden.lean` a regular file. First it contains an ordinary
definition; run `make proofs` successfully. Then replace it with
`NoWitness.lean`, a tagged `exnFree` theorem about the emitted popcount model,
with `pre := fun _ => False`, proved by `contradiction`, and no witness.

`suite_modules` includes `ProofRegression.Hidden`. The source scan admits it,
and an uncached `make proofs` correctly refuses it at the statement check:

```
check-proof-statements: REFUSED, theorem ProofRegression.Hidden.noWitness has no witness: no declaration has achates_witness_of ProofRegression.Hidden.noWitness
```

Nevertheless, main's actual `proofs_tree`, with the versions and installation
inputs held fixed as its own `pk()` tests do, gives the same key before and
after. In the full scratch snapshot both keys were
`b4d90e07cad7724e7e0cc9151bd9643a6daaf35ec4dfc5ef9fc50e32122e92a1`.
Thus a stored passing proof step can suppress the check that would reject the
changed theorem. No shared memo entry was written for the experiment.

**Cause.** `tree_files` uses `git ls-files -co --exclude-standard`
(`gate.sh:189`). `proofs_tree` filters that table for content hashes, then adds
`find -P ... -printf '%y %p %l\n'` (`1262–1282`). For an ignored regular file
that second list contains its kind and path, but neither its bytes nor a hash.
The gate tests cover ignored links and the appearance of a module, not an
edit to an already present ignored regular module. The same class of defect
applies to an ignored regular library module.

**Fixture.** `tests/fixtures/review/M8-T7-r7/NoWitness.lean` and `run.sh` F2.
Against main: FAIL. The fixture checks the real key and suite enumeration;
the full snapshot experiment additionally establishes a passing first tree and
a refused replacement with that identical key.

**Repair.** Hash the bytes of every regular Lean source that the definition
admits, independently of Git's ignore rules. Keep the entry-kind/link-target
listing for refused trees, without following links or reading special files.
Extend the key tests with an ignored regular module edited in place and a
passing-to-refused witness change. Apply the same rule to the library's inputs.

**Owner.** Builder follow-up to M8-T5o for `proofs_tree` and tests; M8-T5b for
the package and routing. No prover is responsible for the planted statement.

## Checks that did not break the amended binding

The snapshot consists of main's `lean/`, scripts and build entry point, the
three `git diff main...M8-T3{a,b,c} -- lean/ProofRegression/` changes, and this
branch's promise text. `make proofs` passes: 39 files admitted, nine regenerated
models matched, twelve statements and twelve witnesses, 24 verified, zero
refused, and the axiom audit passed. The library build includes ScanTest's
native-reduction census and template tests. All three BuildConfig pins equal
main's configuration byte for byte.

Read all four schema substitutions and `verify`: checked binder expressions
enter the schema, the model is checked by module and generated-prefix
provenance, and hole dependencies follow model/packed-block roots while only
registered matchers receive the named exception. Both commands run `verify`;
the listing runs it again and the shell refuses its refusal lines. The scan
judges identifier components, including quoted ones, against all four native
reduction names. Imports, options, nested syntax and every suite entry are
checked before the suite build in `make proofs`. The independent shell
self-tests for the suite walk, statement check and axiom audit pass. The
statement self-test skipped its emitted-golden control in this partial
snapshot; the full proof pipeline separately regenerated all nine models.

Statements against templates:

| Task | Statements and substantive scope |
|---|---|
| M8-T3a | Wrapping sum of every non-null int array; iterative and recursive gcd for nonnegative inputs; subtractive gcd equivalent to the independently written Euclidean function for positive inputs. All four have nontrivial witnesses. |
| M8-T3b | Popcount on every 32-bit word; CRC byte step on every state/byte; Adler-32 on non-null byte arrays; CRC exception freedom on non-null arrays. Specifications read bits/unsigned bytes independently of the named model. |
| M8-T3c | Binary-search exception freedom on non-null arrays; sorted-array search postcondition including the insertion point; nested triangular sum with modular arithmetic; dot-prefix exception freedom under the needed length/null condition. The two loop instances return on their witnesses. |

No additional statement finding. In particular, negative input to the triangular
sum corresponds to an empty natural range; MIN is excluded by the gcd
preconditions; the sum witness exercises overflow and checksum witnesses
include a byte above 127. The dot-prefix condition admits a null second array
only when the first is empty, which is meaningful for this model theorem.

The templates still admit a singleton precondition, `post := True`, a constant
specification where the model is constant, and an `equivModel` consumer that
always throws/diverges. These are explicitly disclosed in amended §5;
`equivModel`'s witness proves its precondition, not a normal return. None of
the twelve instances uses those cases to say less than its stated purpose.
An impossible precondition is excluded only when the witness check actually
runs, which is why F2 matters.

PLAN §9 still cannot test divergence, all inputs/compilers, intermediate heap
effects, arbitrary outside writers, or every standing JVM condition. Concrete
examples already delimited by the package include an infinite loop (timeout
does not prove divergence), a replaced array row retained by the caller, a
static outside the analysed classes, and an out-of-frame main-jar launch.
The amended package states these limits rather than claiming that its tests
establish them. No new vocabulary or comparison gap found in those readings.

## Reproduction and session validation

The committed `tests/fixtures/review/M8-T7-r7/run.sh <root>` reproduces both
findings using that root's scripts and small scratch plants under `build/`.
It reports exactly two failures against main. Its Lean files are check/config
probes, not bytecode verdict fixtures; no `achates evidence` selector applies.
For the full F2 check, overlay the three prover diffs on a main snapshot, use
the branch's promise, ignore `Hidden.lean`, run once with its harmless
definition, then copy `NoWitness.lean` to it and run `make proofs` again.

Raw logs remain under `build/m8-t7-r7-*`; no raw dump is committed.
The required foreground Gradle warm-up completed successfully. Commit checks
are recorded in the status entry; no full milestone gate or timed tier result
is asserted by the probes above.
