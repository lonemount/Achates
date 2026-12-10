status: rejected

Recommendation: withhold final-package approval until F1–F4 are resolved.
This is the independent second opinion requested by Order 11f; the person
decides. No previous review or narrative note was opened. The code of the
record-tree programs was read as 11f explicitly requires.

Property: every admitted proof-suite statement must be exactly its locked
schema at independently checked holes, with a verified witness in the same
module. The claimed pre-build and Lake-route refusals must happen before the
corresponding execution, on the tree that execution actually reads.

Prerequisites and scope: the initial tree was clean at `1fb3c4b01` on M8-T5;
main `c7c8ca8c0` has Merge M8-T5x (`1179d5ad8`) and Merge M8-T5y. The required
M8-T5x commits exist on all four branches. On the prover branches their heads
are `751acd1ac`, `da2699f7a`, `9c4030167`; those commits record a stop, not the
check-line change (F4). Apart from the explicitly requested prerequisite log
commands, history was read with `%h %ad`, without subjects. Lane L1, cores
8 and 10; no timed probes or changed budgets.

Read the change from `81d9db0a6`, the six current promise documents, PLAN §9
and the cited ownership/naming rules. Implementation was taken from main by
`git archive main` into `build/m8-t7-r11`, not from the older promise branch.
The three `git diff main...<branch> -- lean/ProofRegression/` diffs were applied
there, and the branch's promise text supplied. Library build products from
this checkout were reused and Lake rebuilt changed modules; this is the
ordinary build-store assumption the package already states, not an independent
validation of cached artifacts. No product, promise or governance file changed.

## F1 — existing absolute-path Python starts have no check

**Sentence.** Section 5 requires the reviewer's own grep to establish “that no
line of any tree, in a spelling or form the header does not list, starts `lake`
or `lean` otherwise than through the script or after the file's check line.”

**Scenario and evidence.** Main's `docs/notes/value-bridge/mutate.py:111` and
`docs/notes/value-bridge-m3/mutate.py:106` call
`subprocess.run(['/cache/elan/bin/lake', 'build', ...], cwd=...)` directly.
Neither file has a preflight. Both copy or reuse a scratch Lean tree and run
there. Main's census passes the whole tracked tree (69 record-tree files
counted), and passes each of these files alone: the record-tree Python rule
only matches a quoted word beginning with `lake` or `lean`, not this path.
The new fixture copies each actual script unchanged, supplies its source files
and a root containing `lean/lakefile.lean`, and intercepts its first direct
process request. Both reach `DIRECT_START /cache/elan/bin/lake`, observation
exit 19, rather than a configuration refusal. This is an existing caller the
finite census misses, not a demand that the census recognize every spelling.

**Repair.** Check these roots first and ensure any reused scratch tree is also
checked, or route the starts through the script on their actual trees. Repeat
the independent search for path-valued and assembled commands. Expanding the
finite recognizer alone cannot discharge the explicitly separate reading.

**Owner.** Builder for the measurement programs/check; M8-T5b for the package's
claim and its completion record.

## F2 — checking the source checkout does not check `--runtime`

**Sentence.** Section 5 requires a later direct start to use “a tree it made
from the checked checkout, or checked through the script (`--root` that tree),
or by a stand-in.”

**Scenario and evidence.** `docs/notes/d2-spike/run_cases.py:4` checks the
checkout containing the script. Its `files` mode at lines 117–122 runs
`lake env printenv LEAN_PATH` and then Lean with `cwd=a.runtime`, an independent
required CLI argument. Neither that directory nor its parent is checked.
Run the unmodified driver from a clean source checkout with
`files --runtime <other>/lean --files --out <scratch>/result.tsv`, where
`<other>/lean/lakefile.lean` exists. Its own check passes and its first later
process request is `lake` in `<other>/lean`. The observer logs that request
and stops, without executing any configuration. Census exit 0, observation
exit 19. The other tree was not made by the file from the checked checkout.
The same argument is placed in the generated package's dependency path in
`packages` mode; this finding needs only the first `files` call.

**Repair.** Resolve and check the selected runtime's actual checkout before
using it, and make every subsequent call follow that checked route. Audit
programs with caller-selected roots or reusable scratch packages under this
same rule; a check based only on `__file__` cannot establish their provenance.

**Owner.** Builder for the measurement driver and route; M8-T5b for the claimed
coverage of the record-tree reading.

## F3 — a permitted shell function replaces the check command

**Sentence.** Section 1 admits functions in the prelude and prescribes
`bash "$root/scripts/lake.sh" --root "$root" --check || exit 1`, “so that a
program run by hand refuses a planted configuration of its root before Lake
or Lean starts.” Section 5 asks the reviewer to verify this refusal.

**Scenario and evidence.** This complete relevant fragment uses the admitted
forms, without an unrecognized spelling:

```sh
root="$1"
bash() { :; }
bash "$root/scripts/lake.sh" --root "$root" --check || exit 1
lake --version
```

The census accepts it: `prelude_word`/`classify` permit the function and
`shell_check` arms the file by its literal line. Bash resolves that line to
the function, which returns success without running the script. The fixture
puts a message-only `lake` function after the check line: on a root with
`lean/lakefile.lean`, census exit 0, execution exit 0, `DIRECT_START stand-in`.
Removing only `bash() { :; }` keeps census exit 0 and instead produces exit 1
with the real `lake: REFUSED, lean/lakefile.lean exists` line. The probe proves
that the direct-start position is reached; it executes no Lake configuration.

**Repair.** Enforce a prelude/check contract that preserves execution of the
actual checker, including command bindings, rather than treating the line's
text as execution evidence. At minimum this admitted function must be refused
or the check must use a route it cannot replace. Keep a negative test and its
plain-function-free control. If the text is narrowed instead, explicitly
assign verification of the check's execution to a reader; the present stated
inference from the enforced prelude does not hold.

**Owner.** Builder for the census and check protocol; M8-T5b for that protocol's
promise text. No Templates.lean change is implicated.

## F4 — the three prover review sets remain outside the amended rule

**Statement.** Order 11f explicitly asks for the branch's four files and the
prover branches' three after their M8-T5x commits; sections 1 and 5 require
record-tree files with direct starts to check first.

**Scenario and evidence.** The required commits on M8-T3a/b/c say the task
stopped because their branches have no `scripts/lake.sh`. Their runners remain
unchanged. Transplant each exact runner into a tracked scratch tree and run
main's census: all three are refused. Respectively, the first direct starts
are lines 39, 40, 33; the reported first commands are `mktemp` at lines 32,
30, 24. Thus commit-name presence meets the dispatch's preliminary test but
not the check-line work itself. Combining the statements with current main
passes the proof checker; combining these review sets with current main will
fail the census before those reviews run.

**Repair.** Supply current main's wrapper on each prover branch through the
normal operator workflow, then complete and test the three first check lines.
Do not treat the stopped M8-T5x commits as completed pairs. No theorem needs
changing for this finding.

**Owner.** Reviewer for each M8-T3a/b/c set (M8-T5x follow-up); M8-T5b for Order's
readiness/completion record. No other worktree was changed in this session.

## Fixtures and checks that did not break the property

All four findings have executable cases in `tests/fixtures/review/M8-T7-r11/`.
On main the driver exits 1 with seven failing cases (two for F1, one each for
F2/F3, three for F4) and the passing F3 control. These shell/Python tooling
cases are outside `docs/fixture-format.md` §1's JVM fixture types; there is
no `achates evidence` kind or fixture header for them. Their driver is the
evidence. Probe effects are messages only; no timed-set registration is needed.

- Independently chosen M8-T5e/run.sh and d2-spike/run_cases.py pass the census
  with their first line, fail with it removed, and fail with a direct start
  placed before it. The diagnostic names both the start and first command.
- The branch's M8-T7-r2/r3 Python files and r6/r8 shell files pass main's census
  and refuse a planted root with exit 1 and only the wrapper's line, before
  their work starts. These four M8-T5x changes do meet the rule.
- Re-ran r8's narrowed census assertion: bare `lake` refused; `l\ake` and
  `l''ake` and the named host probe admitted as the amended text says. Re-ran
  r9: both renamed and plain witnesses fail for the real missing witness.
  Re-ran r10 on main: the two selected sets and real-lake tool refuse at once.
  Adapted r10 to the new rule permitting that route-only tool's separately
  checked scratch calls before its checkout refusal; its initial line is now
  optional, as section 1 explicitly states.
- Read Templates.lean's shared closed/type/reach validation, generated-module
  and proper-prefix tests, checked binder expressions/placeholders, schema
  substitution, declaration-kind check, both post-command calls to `verify`,
  `moduleOf` and `checkBindings`. The latter sees only successfully verified
  declarations and compares actual Names/modules. Its paired, missing,
  quoted-name and cross-module tests build. Zero/two-parameter template tests
  build. No new weak-type or witness-binding counterexample was found.
- Read the listing's single encoding function and record construction, its
  verdict and both readers; duplicate fields/records and malformed encodings
  are covered by passing statement-check and axiom-audit self-tests. The
  renamed-witness end-to-end test includes scan, models, build, listing,
  schema check, audit and decision, not merely a synthetic listing.
- Read Scan.lean's kinds/options/import roots/name components and recursive
  node/identifier traversal, its scope-only elaboration and external import
  environment; scan_sources.lean's per-group children reuse IO.appPath and
  import no suite module. Checked the three BuildConfig files against main's
  configurations. The shared suite walk refuses links, non-module filenames
  and newline paths; its self-test passes. The scan/model checks precede the
  suite build, and the library's schema values are compared with doc bytes.
- Read gate.sh's first two steps, failure propagation, proofs_tree, pk() and
  the step/key tests: the key uses actual entry kinds, paths, link targets and
  regular-file bytes throughout lean/ except .lake, not a git file list;
  the proof step is make proofs. Read proofs.sh step 0 and its subsequent
  checks. The Lake preflight/census self-test passes, including its stated
  kinds/forms/allowed entries. Passing those tests does not cover F1–F3.
- Independent whole-tree searches (excluding review prose and narrative notes)
  followed LakeRoute through LeanBuild, the CLI callers, conformance,
  differential tool identity, RunCatalog's copy, emitter helper and Gradle's
  test convention. The found existing unguarded direct paths are F1 and the
  wrong-tree use is F2. No new Java route defect was found.

The twelve prover statements were read at their holes, not just counted.
M8-T3a: iterative/recursive gcd on nonnegative inputs, wrapping array sum, and
subtraction gcd on positive inputs against the independently recursive
consumer `euclid`. M8-T3b: all-bit popcount, CRC byte step, RFC1950 Adler fold,
and CRC exception freedom on non-null arrays. M8-T3c: dot-prefix's length/null
condition (empty first array admits null second), search's non-null exception
freedom, sorted-search result/insertion-point postcondition, and triangular
sum's independent natural-number sum reduced to 32 bits. Each has a satisfying
witness and the amended schema. No additional vacuous instance was found in
those statements. Section 5 correctly leaves singleton preconditions,
constant specs, True posts, renamed unrelated models and always-diverging
consumer functions to semantic review: the mechanics alone cannot reject
those and the text no longer promises otherwise. `loopInv` guarantees only
partial correctness plus return on its witness, as its schema says.

No additional nine-word vocabulary change or comparison change was found.
The null-row explanation agrees with JArrayRef's Option representation while
keeping the narrower equality/nonnull contract. The launch-frame condition
is explicitly not enforced or recorded in an IR document. PLAN §9 cannot
validate every divergence, arbitrary compiler shape, other JVM, excluded
entry/run state, or source-to-JVM faithfulness by a theorem about the model;
`evidence-assumptions.md` explicitly identifies these limitations, including
that M8's twelve proofs cover fixture methods only. The four writable build
stores are explicitly assumed to contain tool-produced results, not checked
for provenance. Those stated limits are not new findings.

## Validation record

Commands and raw output (untracked, under build/):

- `make -C build/m8-t7-r11 proofs`: exit 0, 39 files admitted, nine models,
  12 statements, 12 witnesses, four templates; axiom audit ok
  (`build/m8-t7-r11-proofs.log`).
- Main's lake, proof-suite, audit-axioms and check-proof-statements self-tests:
  exit 0 (`build/m8-t7-r11-{lake,suite,audit,statement}-self.log`).
- `bash tests/fixtures/review/M8-T7-r11/run.sh "$PWD/build/m8-t7-r11"`:
  exit 1, findings above (`build/m8-t7-r11-fixtures.log`).
- r8, r9, r10 against that main snapshot: exit 0; adapted r10 also exit 0
  (`build/m8-t7-r11-r8.log`, `-r9.log`, `-r10.log`, `-r10-adapted.log`).
- Required foreground `./gradlew -q -Pachates.t0=true test :frontend:cli:installDist`:
  exit 0 (`build/m8-t7-r11-gradle.log`).

Gate and commit-check outcomes are recorded below after completion.

### Final gate and commit validation

The required foreground command `./gradlew -q -Pachates.t0=true test :frontend:cli:installDist` passed once (exit 0; `build/m8-t7-r11-gradle.log`).

The one foreground `make gate` run failed at `make check-promise`: the amended assumptions, evidence-assumptions, proof-templates, same-behavior and soundness documents do not match the approval lock. The lock remains unchanged; human approval is required by the repository process. The gate cancelled its Gradle build and did not reach the new failing review fixtures. This is a real gate failure, not a time-budget exception. Log: `build/m8-t7-r11-gate.log`.

```text
tier gate: step                              result          seconds    limit      cpu   factor   judged     throttled
lake preflight (scripts/lake.sh --check)     ok                  0.0   1799.0      0.0
lake callers (scripts/lake.sh --census)      ok                  0.1   1799.0      0.1
content hash of the checkout                 ok                  1.0        -        -
install the achates command                  ok                  3.3   1797.1      2.3
achates fixtures lint                        ok                  1.4   1793.7      0.6
achates fixtures build                       ok                  6.5   1792.3      2.6
achates fixtures list                        ok                  2.1   1785.7      0.8
no forbidden keyword in AchatesExec, AchatesProof, ProofRegression ok                  0.4   1783.5      0.0
mutation runner self-test                    ok                 94.0   1783.0     62.7
deep verdict judge self-test                 ok                  1.5   1688.9      1.2
make check-promise                           FAILED (2)          0.0   1687.3      0.0
lake build AchatesExec AchatesProof conformance ok                 81.3   1797.7     38.2
gradle build                                 cancelled             -        -        -
coverage rule (achates coverage)             ok                  4.5   1783.5      1.3
licenses of the public fixtures (achates licenses check) ok                 12.3   1783.5      3.2
gradle daemons                               accounting            -        -      0.0
the gate's own shell                         accounting            -        -    400.5
Q sources: cpuset=/sys/fs/cgroup/cpuset.cpus.effective (fallback /sys/devices/system/cpu/online); /sys/fs/cgroup/cpu.max=200000 100000
probe readings (quiet CPU 0.8): at s, took s, CPU s, factor
  at      0.0  took   0.8  cpu   1.1  factor 1.40
total FAILED wall=264.6 budget=600 limit=1800.0 C=514.1 f=1.40 judged=366.7 Q=2/1 S=1200.0
make: *** [Makefile:22: gate] Error 1
```

`make t0` passed before committing: wall 6.0 s, CPU 7.0 s, load factor 1.00, judged CPU 7.0 s, share 120.0 s. Its Gradle test step used the memoized result of the required foreground Gradle run above. Log: `build/m8-t7-r11-t0.log`.
