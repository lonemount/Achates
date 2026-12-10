status: rejected

Recommendation: return F1 to M8-T5b before approval. This is the independent
round-12 recommendation; the person decides. One finding is open. It concerns
the code-tree route sentence, not the newly narrowed record-tree lint and not
acceptance of an invalid theorem.

## Scope and property

Initial tree clean. Main's first-parent history contains `Merge M8-T5z` at
`65d2403ab`. Package read at `794ff489d`, including the diff from v5 approval
`81d9db0a6`. Main's implementation was read from an archive of `65d2403ab`,
under `build/m8-t7-r12-main`, with no other worktree entered. The prover diffs
were `git diff main...<branch> -- lean/ProofRegression/`, at M8-T3a
`8e92b7ce0`, M8-T3b `75354cd00`, M8-T3c `fff71ecd6`. No prior review or note
was opened. STATUS and the required plan exposed their historical summaries.
Lane L1, cores 8 and 10; probes have no timed assertions.

Property: an admitted suite statement must have exactly its template's schema
at checked holes, with a verified same-module witness of its precondition;
the package must describe the actual refusal checks and their limits. In
particular, section 5's independent code-tree census must not be credited
with a universal route assertion contradicted by a line main runs.

## F1 — the scanner starts a Lean worker directly

**Sentence.** Section 1: “`scripts/lake.sh` is the one way the code trees the
census reads run Lake or Lean, on any route, in a tier or outside one.”
Section 5 asks the reviewer to establish that “no line there, in a spelling
or form the header does not list, starts `lake` or `lean` otherwise than
through the script.” The named code-tree exception is `scripts/gate-probe.sh`.

**Scenario.** Main's `scripts/scan_sources.lean:112` starts a worker with
`IO.Process.spawn { cmd := (← IO.appPath).toString, ... }`. During the normal
source scan this is the pinned Lean executable, directly, with `--run` and
`--child`. The worker does not call `scripts/lake.sh`. It is in `scripts/`,
not a record tree, and the census passes this unlisted form.

**Fixture and evidence.** `tests/fixtures/review/M8-T7-r12/run.sh` runs the
actual scanner and wrapper with log-only instrumentation in build copies:
a message at preflight entry and immediately before the unchanged spawn.
The one-file positive scan succeeds; the census of the original scanner
at its actual code-tree path succeeds. Output:

```text
CHECK_ROUTE
SCANNER_WORKER /cache/elan/toolchains/leanprover--lean4---v4.34.1/bin/lean
scan_sources: 1 files admitted
route checks=1; direct scanner workers=1
FAIL F1: a scanner worker starts Lean directly, outside scripts/lake.sh
```

The set exits 1. The driver prepares files and captures output; the probe
adds only messages, no file or process IO. The original scanner's spawn is
the behavior being observed. No JVM evidence kind applies to this tooling
fixture (`docs/fixture-format.md` section 1).

**Extent.** The ordinary parent passed preflight, and the worker reuses its
executable and inherited environment. This does not demonstrate a weak
theorem passing, a changed configuration being evaluated, or a failure of
the first gate step. It does refute the specified code-tree line census.
Reading “through” as an ancestor somewhere in the process tree would be a
different rule from the explicit calls/command lines sections 1 and 5 ask
the reviewer to check. The package should state that worker rule explicitly.

**Repair.** Either name this worker exception and its invariant (same
checked executable, environment and checkout; fixed script; no independent
configuration selection), and distinguish repository entry calls from
internal worker starts, or have the builder route workers through the
wrapper. Reconcile the wrapper header and census description with the
chosen rule. Keep the finite-form census as a tripwire, with this concrete
worker route covered by a check. The reviewer must adapt the fixture only
after that rule changes; it currently tests the universal assertion.

**Owner.** M8-T5b for the package and exception/invariant; the builder for a
worker-route or census/check change; the reviewer for the resulting fixture
adaptation. No Templates.lean or prover-statement change is indicated.

## Checks that did not produce another finding

- The narrowed record-tree assertion matches the current lint. Main's
  census passes: 69 files “check first.” Planted shell and Python files in
  the reviewer/notes locations, with no line or with a start before the
  line, each refuse; a shell control with the line first passes. These
  were synthetic build-only files, not readings of existing notes.
- Round 8's bare invocation refuses; its two alternate spellings and the
  documented host-probe exception remain admitted as the text says.
  Round 10's standalone helper and its two controls refuse the planted
  checkout. Round 11 was adapted under Order 12d: its F1/F2 note-program
  executions are withdrawn as evidence; its F3 local-function case now
  records the expressly stated lint limit, with the plain check still
  refusing; all three current prover runners pass the census. No
  record-tree safety guarantee is inferred from those passes.
- Main's wrapper self-test passes. I read the preflight, `census_awk`, kinds,
  forms, prelude, guard and named exceptions. The independent tracked-code
  search excluded `docs/`, `plan/` and reviewer sets, then followed process
  creation and route callers. F1 is the additional code-tree start found.
- `Templates.lean` rebuilds statement types from schema bytes and checked
  expressions; both commands call `verify`. Checked binder types, reserved
  names from the substitution table, generated-module/proper-prefix tests,
  model/block reach roots and matcher exception agree with section 2.
  Syntax-only spelling/coercion checks occur during command elaboration;
  verification recomputes term/environment properties as the text says.
  The zero/two-argument matrix builds with the library.
- `checkBindings` uses actual verified declarations, exact Lean names and
  declaring modules. Its tests distinguish local/imported modules even
  under the same namespace, plain/tab/newline names, absent targets and
  multiple witnesses. The listing calls it only on successful `verify`
  results. The two readers validate canonical encoding and duplicates in
  their respective records and do not decode names for binding. Both
  reader self-tests pass. Round 9's plain and renamed-witness cases both
  refuse the false-precondition statement lacking its own witness.
- The scan uses Lean parsing, traverses nested syntax and identifier leaves,
  limits imports/options/native-reduction names, and elaborates only the
  admitted scope commands. Its driver groups non-suite import environments;
  the worker start is F1, not a newly found syntax-list failure. The one
  suite walk refuses links, other entry kinds, invalid module paths and
  newlines; root and Models are included by its readers. BuildConfig copies
  match main. Wrapper, suite and statement-check self-tests pass.
- `proofs.sh` checks configuration, builds the library, scans and compares
  models before building the suite, then audits and decides the listing.
  The gate's proof step is `make proofs`. I ran main's actual `pk()` and
  first-step tests extracted from its self-test: all pass, including
  ignored/untracked Lean bytes, path kinds, pins, scripts, named goldens,
  install/version keys, excluded build products and refusal before a build.
  The four reusable stores are expressly assumptions, not proof checks.

## Provers and possible trivial instances

All three diffs together on main pass `scripts/proofs.sh --root <snapshot>`:
39 files admitted; generated models and four schemas match; 12 statements,
12 witnesses; axiom audit passes. Each statement was read against its
schema, including the definitions used by its holes:

| Branch | Statements and reading |
|---|---|
| M8-T3a | `gcdEuclid_correct`, `gcd_correct`: `funCorrect`, nonnegative signed inputs, `Nat.gcd`; `sum_correct`: `funCorrect`, every present array, wrapping signed sum; `gcdSubtract_eq_gcdEuclid`: `equivModel`, positive signed inputs, an independently recursive consumer Euclid function. Witnesses include `(12,18)` and a present sum array. |
| M8-T3b | `adler32_is_rfc1950_adler32`: `funCorrect`, present byte arrays, the two modular accumulators; `crc32Step_is_crc32_byte_step`: `funCorrect`, all inputs, eight polynomial steps; `popTricks_counts_set_bits`: `funCorrect`, all inputs, 32-bit count; `crc32_returns_on_every_array`: `exnFree`, present arrays, return rather than a CRC-value claim. Witnesses include high-bit bytes and nonzero bit patterns. |
| M8-T3c | `search_exnFree`: present arrays; `dotPrefix_exnFree`: present first array and adequate second length, permitting null second input only for an empty first; `search_loopInv`: sorted present arrays, found index or insertion point, return witness `[1,3,5],3`; `triSum_loopInv`: all signed inputs, wrapping pair-product sum at normal exit, return witness `4`. The latter two are the amended partial-correctness schemas, not claims of a mechanically checked loop invariant. |

No `False` precondition or renamed-model hole was found in those statements.
The templates still admit singleton preconditions, `post := fun ... => True`,
a constant specification for a constant model, and an `equivModel` consumer
that throws/diverges on every admitted input. Sections 4 and 5 explicitly
retain these limits and require statement review; the witness excludes an
unsatisfiable precondition, not all triviality. The twelve instances above
do not require an additional finding on that account.

## Package limits outside PLAN section 9's tests

No new `assumes` word is introduced by the v5 diff. The null-row correction
separates values inhabiting the Lean type from values equal under the
promise: `first(new int[1][])` remains outside A. The launch amendment
excludes `java -jar` extraction rather than claiming a checked launch frame.
The JAR specification confirms the pre-main agent attribute; JVMS 5.5
supports the initializer/error-state cases used by the assumptions:
[Java 21 JAR specification](https://docs.oracle.com/en/java/javase/21/docs/specs/jar/jar.html),
[JVMS 5.5](https://docs.oracle.com/javase/specs/jvms/se21/html/jvms-5.html#jvms-5.5).

Concrete limits remain explicit, not newly hidden promises: `while (true) {}`
cannot be established divergent by a timed differential run; a caller's
saved row after replacement is outside the compared footprint; a foreign
static alias can escape the monitor's analysed-class static walk; alternate
JIT/loader/platform executions and initializer reads of nondefault settings
are not exhausted by the harness; the suite proves model theorems for
fixtures, not bytecode fidelity or corpus/generated-program theorems. The
license text also distinguishes upstream admission from the gate's checks
of the recorded evidence. These qualifications prevent the current tests
from being presented as proofs of those broader claims.

## Validation record

Commands and raw output are under `build/m8-t7-r12-*`; no raw log is committed.
The required foreground root Gradle command passed:
`./gradlew -q -Pachates.t0=true test :frontend:cli:installDist`.

Route rechecks and gate/commit results are recorded below after completion.

- Outside-tier route plants: CLI conformance, `make mutate`, `make corpus`
  and the demo reach `lake: REFUSED, lean/lakefile.lean exists`. The initial
  CLI invocation lacked `--ops all`, the mutation archive lacked HEAD, and
  the corpus lacked its pinned jars; these setup failures were not counted.
  After supplying those prerequisites the wrapper refusal was observed.
  The three Gradle test routes fail on the plant, with the refusal recorded
  in their XML results (CLI: 6 report files, conformance: 1, emitter: 3).
  These are refusal probes, not passing ordinary test-suite runs.
- `make t0`: exit 0, wall 6.6 s, CPU/judged 7.8 s, factor 1.00,
  share 120.0 CPU s. The normal commit hook is retained.
- One foreground `make gate`: exit 2 at `make check-promise`, on the five
  draft package files whose hashes differ from approval. The lock was not
  changed. This is not a complete gate pass: Gradle was cancelled and later
  steps did not finish. The proof pipeline and review sets above were run
  separately; the new F1 set fails as recorded. Gate table:

```text
tier gate: step                              result          seconds    limit      cpu   factor   judged     throttled
lake preflight (scripts/lake.sh --check)     ok                  0.0   1799.3      0.0
lake callers (scripts/lake.sh --census)      ok                  0.6   1799.3      0.8
content hash of the checkout                 ok                  0.8        -        -
install the achates command                  ok                  1.6   1797.3      1.7
achates fixtures lint                        ok                  0.5   1795.7      0.5
achates fixtures build                       ok                  2.2   1795.1      2.1
achates fixtures list                        ok                  1.2   1792.9      0.7
no forbidden keyword in AchatesExec, AchatesProof, ProofRegression ok                  0.1   1791.5      0.0
mutation runner self-test                    ok                 54.8   1791.3     43.7
deep verdict judge self-test                 ok                  1.0   1736.5      0.9
make check-promise                           FAILED (2)          0.0   1735.4      0.0
lake build AchatesExec AchatesProof conformance ok                  0.1   1797.8      0.0
gradle build                                 cancelled             -        -        -
coverage rule (achates coverage)             ok                  3.3   1791.6      0.9
licenses of the public fixtures (achates licenses check) ok                  6.9   1791.5      2.3
gradle daemons                               accounting            -        -      0.0
the gate's own shell                         accounting            -        -    293.0
Q sources: cpuset=/sys/fs/cgroup/cpuset.cpus.effective (fallback /sys/devices/system/cpu/online); /sys/fs/cgroup/cpu.max=200000 100000
probe readings (quiet CPU 0.8): at s, took s, CPU s, factor
  at      0.0  took   0.6  cpu   0.8  factor 1.00
total FAILED wall=180.0 budget=600 limit=1800.0 C=347.1 f=1.00 judged=347.1 Q=2/1 S=1200.0
```

The independent raw tracked-code grep is 4,472,188 bytes, kept out of git:
SHA-256 `a6eefe9cdc87d6746709587158fc1895092006c955fdd379b64466052a8bd8e2`.
Reproduce on the main archive before adding the prover diffs:

```sh
git -C build/m8-t7-r12-main grep -n -I -E 'lake|lean|LakeRoute' --   ':!docs/**' ':!plan/**' ':!tests/fixtures/review/**' ':!*.md'   > build/m8-t7-r12-code-grep.log
git -C build/m8-t7-r12-main grep -n 'IO.appPath\|IO.Process.spawn' --   ':!docs/**' ':!plan/**' ':!tests/fixtures/review/**'
```

The second search finds the decisive scanner spawn. No raw evidence over
1 MB, generated package, fetched jar, build product, or product-code change
is included in this commit.
