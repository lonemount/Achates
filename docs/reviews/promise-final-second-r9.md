status: rejected

Recommendation: do not approve the amended final package while F1 is open. This
is the independent M8-T7 round-9 second opinion; the person decides approval.

## Property and scope

Each admitted statement must have exactly its selected template's schema at
checked holes, and a verified witness of its own precondition in its own module.
The scan, build, listing and decision must preserve those bindings, including
when a prover chooses a legal quoted declaration name.

Reviewed the changes from v5 approval `81d9db0a6` and the current promise files,
their cited definitions of outcomes, state, ownership, assumptions and tests,
PLAN §9, and M8 order 9f. The required main merges M8-T5r, M8-T5t and M8-T5s
are present; main inspected was `8110adfb8cf7bbecec1ca7a1930923698bd0c478`.
The package branch was `c419c037bc5f5b513fb34c240b5dc192f465c529`. No other
review or note was opened. The inherited round-8 fixture was inspected and
adapted to the amended finite census claim; the unfinished round-9 probe was
replaced by the smaller, checked `RenamedWitness.lean` and its plain-name control.

## F1 — declaration-name delimiters supply a witness that does not exist

**Sentence.** `proof-templates.md` §4 says that a statement without a witness in
its module is refused, and that the witness excludes a precondition no input
satisfies. Section 1 also requires a witness for every statement and says the
check verifies the tags before using them. Those are stronger claims than the
pipeline currently enforces.

**Scenario.** In `tests/fixtures/review/M8-T7-r9/RenamedWitness.lean`, the generated
GCD model has two properly formed template instances. `zeroRemainder` is a
`funCorrect` theorem under `b = 0`, with a genuine witness `(12, 0)`.
`falsePrecondition` is an `exnFree` theorem under `False`, proved by contradiction,
with no witness. The namespace enclosing only the first theorem's witness has
literal tabs and newlines in a quoted Lean identifier. `check_statements.lean`
prints that name without encoding it in its tab-delimited records. Parts of the
name become extra `witness` and `module` records. `check-proof-statements.sh`'s
`decide` accepts these records and overwrites repeated module associations.
It reports a witness for `falsePrecondition` although no Lean declaration
witnesses it. `Templates.verify` correctly checks every actual tagged
declaration; it never sees the additional records interpreted by the shell.

**Evidence.** The executable fixture builds the actual source, obtains the actual
Lean listing, and runs all the checks, including the axiom audit. It does not
substitute a handcrafted listing or reuse a supplied listing key. On both the
checked main snapshot and the task branch it prints:

```text
check-proof-statements: ok (2 statements, 3 witnesses, 4 templates in the doc)
check-proof-statements: REFUSED, theorem falsePrecondition has no witness: no declaration has achates_witness_of falsePrecondition
FAIL F1: a renamed witness made a false-precondition theorem pass without its own witness
```

The first result is the quoted name; the second changes only that namespace to
`PlainWitness`. The fixture driver exits 1. A fresh main snapshot plus the three
prover diffs and the amended template document passes `make proofs` with 12
statements and 12 witnesses. Adding
the filed fixture also passes `make proofs`, with 14 statements and 15 witnesses,
including source scan, emitter/model comparison and axiom audit. This is not one
of §5's disclosed weak-but-satisfiable preconditions: `False` is unsatisfiable.
The proof of the conditional theorem is sound; the promised witness check is not.

**Repair.** Preserve names as indivisible, unambiguous values across every listing
record, including names in axiom/type/refusal records, and reject conflicting or
duplicate records rather than silently replacing their associations. Either use
an injective encoding with strict decoding or keep the binding decision in Lean
over the verified declarations. Replacing control characters with spaces is not
an injective encoding. Retain this regression and its plain-name control; the
full pipeline must refuse `falsePrecondition` regardless of the namespace.

**Owner.** Builder: the listing/check boundary in `scripts/check_statements.lean`,
`scripts/check-proof-statements.sh` and its audit reader. The operator assigns the
builder task. M8-T5b owns any corresponding package amendment; no weakening of
the witness obligation or trusted template schema is needed for this repair.

## Checks that did not reveal another open finding

- Read main's `Templates.lean`, including `verify`, the single hole checker,
  generated-model provenance, checked binder expressions, placeholder exclusion,
  reach roots and matcher exception. The four commands instantiate their schema
  bytes, and tagged theorem/witness kinds and types are recomputed. The library's
  zero- and two-argument template tests build. The defect above is after this
  verification, not a weaker theorem type emitted by a command.
- Read main's `Scan.lean` and `scan_sources.lean`: syntax-kind traversal, four
  import roots, two options, four forbidden name components, import environment
  and scope commands. Read the suite walk and every caller's stop on refusal,
  including root and Models modules and module-name/entry-kind refusal. Read
  `proofs.sh` step 0 and ordering, the listing's kind/range rules, and the axiom
  audit. The filed probe uses admitted syntax and no custom elaborator, native
  reduction, `sorry` or new axiom.
- Read main's `lake.sh` preflight and census header and implementation, all three
  BuildConfig pins (byte-equal to main's configuration), both first tier steps,
  `proofs_tree`, `pk()` and the step tests in `gate.sh`. The census is explicitly
  finite now. The adapted round-8 driver passes: bare `lake` refused, `l\ake` and
  `l''ake` admitted, and the documented host-probe exception admitted.
- Independently searched the code tree for process creation and Lake/Lean
  spellings and followed LakeRoute and the callers named in §1: LeanBuild and
  CLI conformance/diff/counterexample/eval-corpus/mutation-tool; the harness and
  toolchain fingerprint; RunCatalog and its K trees; CLI and emitter test helpers;
  Gradle convention version input; demo, mutation scripts and spike. Read the
  excluded-tree boundary and the three reused stores. Found no additional route
  that contradicts the amended claim. The explicit store assumption is material:
  this review's probes use tool-generated products and fresh listing results.
- On a disposable main snapshot, installed a `lakefile.lean` whose only effect
  would be a Lean error message. CLI conformance, `make mutate`, and the demo
  refused before that message. Gradle invocations for CLI, conformance and emit
  ran their prerequisite gate tests and failed with the same preflight refusal:
  among them EvalCorpusDifferentialTest, CounterexampleModelTest, LeanBuildTest,
  RealVectorFailureTest, ConstantsRunTest and JdkRunTest. None logged the
  configuration's message. These are expected negative runs, not passing suites.
  `make corpus` stopped earlier for the unavailable pinned commons-codec jar,
  so that exact route has source inspection and the eval-corpus test's exercised
  shared path, not an end-to-end corpus run. The selected unit tests behind the
  failing Gradle prerequisite did not run. The configuration probe was removed
  before the successful proof runs.

## Prover statements against the amended templates

Read each `git diff main...M8-T3{a,b,c} -- lean/ProofRegression/`, at heads
`9d034924e2aa27c42c7060fa11442cb1ad0b16d6`,
`132a3b71ee58fefa2b816ed46a0d8db642d8441d`, and
`c8f261e6e0f015c04062986ab9e5f57be85f9889`. All 12 statements and their
witnesses pass the fresh combined proof build. No additional statement finding:

| Task and statement | Template and substantive claim checked |
| --- | --- |
| M8-T3a: GcdIter, GcdRec `gcdEuclid_correct` | `funCorrect`, nonnegative inputs, wrapped `Nat.gcd`; witness `(12,18)` |
| M8-T3a: WrapSum `sum_correct` | `funCorrect`, nonnull array, integer sum wrapped to 32 bits; witness includes MAX and overflow |
| M8-T3a: GcdSubtract `gcdSubtract_eq_gcdEuclid` | `equivModel`, positive inputs, independent consumer Euclid function; witness `(12,18)` |
| M8-T3b: PopTricks `popTricks_counts_set_bits` | `funCorrect`, all words, sum of 32 bits; witness `4042322160` |
| M8-T3b: Crc32Step `crc32Step_is_crc32_byte_step` | `funCorrect`, eight reflected polynomial steps on a zero-extended byte; witness `(4294967295,97)` |
| M8-T3b: Adler32 `adler32_is_rfc1950_adler32` | `funCorrect`, nonnull bytes, state `(1,0)`, modulus 65521, result `s2*65536+s1`; witness `[49,200,0]` |
| M8-T3b: Crc32ExnFree `crc32_returns_on_every_array` | `exnFree`, every nonnull byte array; witness `[49,200,0]` |
| M8-T3c: AlgoBinSearchSearch `search_exnFree`, `search_loopInv` | `exnFree` for nonnull input, and `loopInv` for sorted nonnull input with matching-index or insertion-point postcondition; witness `([1,3,5],3)` |
| M8-T3c: AlgoNestedLoopsTriSum `triSum_loopInv` | `loopInv`, all inputs, normal-exit wrapped pair sum over `n.toInt.toNat`; witness `4` |
| M8-T3c: AlgoPreconditionDotPrefix `dotPrefix_exnFree` | `exnFree`, first array present and second sufficiently long, or null only for an empty first array; witness `([1,2],[3,4,5])` |

The schema's partial-correctness limit for `loopInv`, weak preconditions, trivial
postconditions and constantly throwing/diverging `equivModel` instances are now
explicit. They do not promise more than PLAN §9 can test. A theorem about a model
does not establish JVM agreement. The remaining package explicitly distinguishes
the semantic claim from finite evidence, timeout classification from divergence,
and observable state from effects outside the claim. The launch-frame assumptions
and testing boundary are stated. No additional undefined term, contradiction or
unstated checkable guarantee was found in this reading. No golden, promise byte,
lock or product code is changed by this review.

## Validation record

Raw output stays under `build/`; the fixture README and this report retain the
deciding lines and reproducible commands. Main snapshots are disposable copies
under `build/`, not additional worktrees. Commands use lane L1 (cores 8 and 10).

- `tests/fixtures/review/M8-T7-r8/run.sh <main snapshot>`: exit 0.
- `tests/fixtures/review/M8-T7-r9/run.sh <root>`: exit 1 on main snapshot and M8-T5,
  reproducing F1; plain control reaches the missing-witness refusal.
- `make -C <main snapshot plus prover diffs> proofs`: exit 0 before and after
  adding the filed fixture (the latter is the erroneous acceptance).
- Required foreground `./gradlew -q -Pachates.t0=true test :frontend:cli:installDist`:
  exit 0.
- `make gate`: exit 2; only failed step is the five draft promise hashes awaiting
  the person's approval (`assumptions`, `evidence-assumptions`, `proof-templates`,
  `same-behavior`, `soundness`). Gradle was cancelled and later steps, including
  review fixtures and proofs, were not run. This is not a passing gate.

| Gate step | Result | Wall s | CPU s |
| --- | --- | ---: | ---: |
| Lake preflight / census | ok / ok | 0.0 / 0.1 | 0.0 / 0.1 |
| Checkout content hash | ok | 0.8 | — |
| CLI install | ok | 0.2 | 0.2 |
| Fixtures lint / build / list | ok / ok / ok | 0.5 / 2.0 / 1.1 | 0.5 / 2.2 / 0.7 |
| Forbidden keywords | ok | 0.1 | 0.0 |
| Mutation self-test | ok | 56.9 | 44.7 |
| Deep verdict self-test | ok | 1.1 | 0.9 |
| Promise hashes | FAILED (2) | 0.0 | 0.0 |
| Lake library/conformance build | ok | 0.1 | 0.0 |
| Gradle build | cancelled | — | — |
| Coverage / licenses | ok / ok | 2.9 / 7.0 | 0.9 / 2.3 |
| Gradle daemons / gate shell | accounting | — | 0.0 / 296.1 |

Gate total: wall 179.7 s; budget 600 s, limit 1800 s; CPU 349.1 s,
probe factor 1.00, judged 349.1 s, Q=2/1, share 1200 s. No budget or limit
failure. Raw log: `build/m8-t7-r9-gate.log`.

`make t0`: exit 0, wall 6.2 s, CPU/judged 7.1 s, factor 1.00, Q=2/1,
share 120 s. All steps passed; Gradle was memoized. Raw log:
`build/m8-t7-r9-t0.log`. Shell syntax and staged whitespace checks also passed.
