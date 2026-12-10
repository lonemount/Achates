# M6-T4b — catalog patch compatibility sweep

2026-10-19, builder, starting at `ce79bf0f`, lane T (`nproc` 4,
cpuset `0,2,4,6`). This is the person's compatibility step, with no gate,
no trusted-source edits, and no catalog or reviewer-pin changes.

## Context port

`ir-reader-field-final-from-nullable.patch` alone failed the initial
`git apply --check` scan of all 103 patch files. Its field-record source
line is still present. The old hunk ended with the four-argument
`ClassRecord` return; M6-T4b now reads `sealed`/`permitted` between the field
loop and the extended return. The port adjusts the line offset and those
two trailing context lines. Its removed and added lines are byte-identical
to `ce79bf0f` (extracted without diff headers and compared with `cmp`).
The mutant still substitutes `bool(f, "nullable")` for the field's
`bool(f, "final")`, exactly the catalog's declared field-bit defect.
The new hierarchy members remain read normally. All 103 patches then
passed `git apply --check`.

`own-statics-array-write-local-alias-missed.patch` already contains
`bc0c68e7`'s context port; this session applies it as is. Its earlier
record is `m6-t4b-mutation-patch-port.md`.

## Full catalog planting

Ran once: `bin/achates mutate --check-planting --tier quick`, default
`--targets all`, no `--only` and no `--one-per-path`. The catalog has 242
entries: 131 replace-def, 2 lean-rewrite, 6 ir-rewrite, 103 java-patch.

Exit **2**, W2435.278 s, user5282.421 s, sys654.051 s. All 242 entries
completed: the sorted completed IDs equal the sorted catalog IDs exactly
(`cmp`, no omissions or duplicates). Results: 139 `caught` on non-patch
planting paths, 91 patch `survived` (apply/compile/dump only), 11 patch
`not applicable`, one patch harness error, detailed below. This is a
completed sweep with a finding, not an all-green result. The normal patch
check does not run a mutation suite or establish a kill.

The ported reader patch applies, compiles and changes 49 fixture parts
(9.6 s). The previously ported local-alias patch applies and compiles,
changed 0 (11.0 s); M5-F3b's independent document probes below still
exercise that fault. No other patch needed a context port.

The 11 unchanged-dump entries are `lift-cf1-compare-decoded-only`,
`lift-cf1-unused-entries-skipped`, `lift-cf2-off`, `lift-cf4-off`,
`lift-cf4-nesthost-threshold-56`, `lift-cf4-code-attributes-unchecked`,
`lift-cf3-checks-used-classes-only`, `lift-jdk-link-interface-methodref`,
`own-statics-array-write-allowed`,
`own-statics-array-write-local-alias-missed`, and
`own-jdk-arraycopy-unequal-paths-accepted`. Their patch dispositions below
describe application, not active-fixture coverage; these are not new
context failures. In particular the two static-array entries retain the
M6-G4 applicability gap and remain counted, as already decided.

There is no separate deep planting selection. `RunCatalog.run` parses and
selects the same catalog before its planting branch; tier affects suite
profiles, while `checkPlanting` explicitly uses smoke inputs. `suitesOf`
changes diff profiles for deep, not which entries exist. No second planting
sweep is needed for deep-only entries.

## Patch-consuming review sets

The `git grep -n -E -- '--check-patches|mutation/patches'
tests/fixtures/review` census identifies the active sets `M3-T18`, `M4-F4`,
`M5-F3a`, `M5-F3b`, and `M5-F3b-f2`. Ran each alone through its `run.sh`,
without a whole gate. `M3-T18` checks strict apply and changed-line pins of
all patches; `M4-F4`, `M5-F3a` and `M5-F3b` also compile and run their own
hand-written probes. Deep whole-fixture dump launches are covered for
plantability by the full catalog sweep; no whole deep suite is requested.

All five sets ran sequentially in the foreground and passed, without
changing any pin or assertion:

| Set | Exit | Wall s | User s | System s | Result |
|---|---:|---:|---:|---:|---|
| M5-F3a | 0 | 7.482 | 10.597 | 0.525 | 22 variants, 0 failures; 185 expected probe lines |
| M5-F3b | 0 | 15.051 | 18.962 | 1.157 | 66 variants, 0 failures; 420 expected probe lines |
| M3-T18 | 0 | 0.302 | 0.159 | 0.148 | 103 patches parsed and strictly applied, 0 pin/shape failures; 23/23 judge plants caught |
| M4-F4 | 0 | 4.247 | 5.957 | 0.366 | all patch/text and planted probes pass |
| M5-F3b-f2 | 0 | 6.066 | 15.036 | 0.820 | all classifier, selection and stand-in planting checks pass |

M5-F3a directly confirms the ported field-reader defect. M5-F3b confirms
the static-array local-alias defect against the reviewer's unchanged
expected table. No set failed on a patch-byte pin, so there is no reviewer
pin repair to request.

Other grep hits: `M5-T1b/README.md` describes old context ports, not a
patch-consuming set; `C1-S5-f1/tools/Paths5.java` tests build-key text
with the literal `mutation/patches`, not catalog patches. The older
`M5-mutdeep-f2` probes and `M5-F3b-f2/probe/` helpers are historical
reviewer investigation scripts, separate from active `run.sh` sets. They
were not run: they probe earlier runner designs or deep-launch forms,
rather than being additional active review sets. The full grep census is
retained in `m6-t4b-patch-compatibility/patch-consumers.txt`.

## Per-patch disposition

Relative to this session's starting tree. “Applied as is” includes the
previously committed local-alias context port; “ported” means the context
port above. The full planting results and the review probe results above
supply the compilation and behavior evidence; apply alone is not a kill.

| Patch id | Disposition |
|---|---|
| `emit-call-no-writeback-this` | applied as is |
| `emit-const-array-child-id-off-by-one` | applied as is |
| `emit-const-array-elements-reversed` | applied as is |
| `emit-const-name-from-class-only` | applied as is |
| `emit-const-scalar-no-width-conversion` | applied as is |
| `emit-ctor-result-zero-object` | applied as is |
| `emit-jdk-arraycopy-equal-path-reads-after-rebind` | applied as is |
| `emit-jdk-arraycopy-no-writeback` | applied as is |
| `emit-jdk-copyof-writes-back-source` | applied as is |
| `emit-jdk-fill-narrow-no-conversion` | applied as is |
| `emit-return-entry-this` | applied as is |
| `emit-tuple-drop-this` | applied as is |
| `ir-reader-field-final-from-nullable` | ported |
| `ir-reader-long-const-wraps-32` | applied as is |
| `ir-reader-switch-key-sign-dropped` | applied as is |
| `ir-validator-div1-kill-by-read` | applied as is |
| `ir-validator-nn1-adjacent-only` | applied as is |
| `ir-writer-switch-keys-text-order` | applied as is |
| `lift-cf1-compare-decoded-only` | applied as is |
| `lift-cf1-unused-entries-skipped` | applied as is |
| `lift-cf2-name-only` | finding: existing dump harness error; patch applies unchanged |
| `lift-cf2-off` | applied as is |
| `lift-cf3-checks-used-classes-only` | applied as is |
| `lift-cf4-code-attributes-unchecked` | applied as is |
| `lift-cf4-nesthost-threshold-56` | applied as is |
| `lift-cf4-off` | applied as is |
| `lift-const-d1-descriptor-ignored` | applied as is |
| `lift-const-d1-nestmate-link` | applied as is |
| `lift-const-d1-owner-subclass-link` | applied as is |
| `lift-const-d2-interface-holder-allowed` | applied as is |
| `lift-const-d2-superclass-not-object-allowed` | applied as is |
| `lift-const-d2-superinterface-allowed` | applied as is |
| `lift-const-d2-writer-scan-named-owner-only` | applied as is |
| `lift-const-d2-writer-scan-reachable-only` | applied as is |
| `lift-const-d3-aconst-null-allowed` | applied as is |
| `lift-const-d3-backward-branch-allowed` | applied as is |
| `lift-const-d3-bound-exclusive` | applied as is |
| `lift-const-d3-bound-per-allocation` | applied as is |
| `lift-const-d3-handler-allowed` | applied as is |
| `lift-const-d3-invokestatic-allowed` | applied as is |
| `lift-const-d3-multianew-sum-of-counts` | applied as is |
| `lift-const-d3-second-clinit-unchecked` | applied as is |
| `lift-const-d4-all-fields-not-fixed` | applied as is |
| `lift-const-d4-loader-defines-classpath` | applied as is |
| `lift-const-d4-loader-reused` | applied as is |
| `lift-const-d4-version50-allowed` | applied as is |
| `lift-const-null-row-allowed` | applied as is |
| `lift-const-null-value-unchecked` | applied as is |
| `lift-const-walk-identity-unchecked` | applied as is |
| `lift-const-walk-sharing-first-field-only` | applied as is |
| `lift-const-walk-sharing-within-field-only` | applied as is |
| `lift-drop-check-index` | applied as is |
| `lift-drop-check-index-store` | applied as is |
| `lift-icmp-operands-swapped` | applied as is |
| `lift-iinc-immediate-unsigned` | applied as is |
| `lift-iushr-as-ishr` | applied as is |
| `lift-jdk-arraycopy-merge-typed-linked` | applied as is |
| `lift-jdk-arraycopy-unequal-types-linked` | applied as is |
| `lift-jdk-copyof-newsize-before-null` | applied as is |
| `lift-jdk-link-interface-methodref` | applied as is |
| `lift-jdk-link-owner-ignored` | applied as is |
| `lift-jdk-link-unlisted-same-class` | applied as is |
| `lift-jdk-narrow-arg-range-unchecked` | applied as is |
| `lift-jdk-nonnull-checks-dropped` | applied as is |
| `lift-jdk-range-fill-linked` | applied as is |
| `lift-no-freshness-store` | applied as is |
| `own-alias-args-index-vars-distinct` | applied as is |
| `own-alias-args-read-only-rejected` | applied as is |
| `own-alias-args-receiver-skipped` | applied as is |
| `own-extracted-constants-word-not-listed` | applied as is |
| `own-jdk-arraycopy-dst-write-missing` | applied as is |
| `own-jdk-arraycopy-equal-path-rejected` | applied as is |
| `own-jdk-arraycopy-unequal-paths-accepted` | applied as is |
| `own-jdk-copyof-result-shares-source` | applied as is |
| `own-jdk-externals-list-direct-only` | applied as is |
| `own-jdk-fill-summary-no-write` | applied as is |
| `own-off-alias-args-both-written` | applied as is |
| `own-off-alias-args` | applied as is |
| `own-off-alias-args-write-read` | applied as is |
| `own-off-alias-return-fresh-moved` | applied as is |
| `own-off-alias-return-params-borrowed` | applied as is |
| `own-off-alias-store-fresh-allocations` | applied as is |
| `own-off-alias-store-params-borrowed` | applied as is |
| `own-off-ambiguous-path-index-assign-stale` | applied as is |
| `own-off-ambiguous-path-merge` | applied as is |
| `own-off-ambiguous-path-slot-write-stale` | applied as is |
| `own-off-null-elements-maybe-null-use` | applied as is |
| `own-off-null-elements-return` | applied as is |
| `own-off-null-elements-store` | applied as is |
| `own-statics-array-write-allowed` | applied as is |
| `own-statics-array-write-local-alias-missed` | applied as is |
| `own-statics-pass-scalar-reader-refused` | applied as is |
| `own-statics-pass-to-static-reader-allowed` | applied as is |
| `own-statics-pass-writer-allowed` | applied as is |
| `own-statics-read-anchored-as-allocation` | applied as is |
| `own-statics-return-allowed` | applied as is |
| `own-statics-store-into-owned-tree-allowed` | applied as is |
| `own-summary-drop-callee-writes` | applied as is |
| `own-summary-drop-receiver-writes` | applied as is |
| `own-summary-scc-single-round` | applied as is |
| `own-summary-writes-last-param-readonly` | applied as is |
| `own-summary-writes-move-readonly` | applied as is |
| `own-summary-writes-store-readonly` | applied as is |

## Recorded planting finding

`lift-cf2-name-only` applies and compiles unchanged but its dump fails at
`assembler/java/spec/ArrStoreNarrow.error:1`, `spec.ArrStoreNarrow#boolStore(I)I`:
`internal-failure: assembler: ... the JVM's check class failed for another
reason than the verifier: java.lang.IllegalStateException: the reader
failed during a link`. This is the existing F3 harness-error outcome in
`STATUS.md`'s M5 record and
`tests/fixtures/review/M3-T18/expected/check-patches.tsv`, kept counted by
the person's standing answer `8f20f80f`. This outcome does not require a
context port; changing its classification is outside this task.
The patch and catalog are left unchanged. This is a finding, not a green
full-sweep result and not a stale-context failure.

## Commit validation and hand-off

The required once-only foreground root command,
`./gradlew -q -Pachates.t0=true test :frontend:cli:installDist`, passed,
exit 0, W152.944 s, after the final STATUS update. Its shell reports
user0.986/sys0.136 s; those do not include the Gradle daemon's CPU.
Foreground `make t0` passed, exit 0: W13.8/180 s,
C9.9/f1.00 judged9.9/240 CPU s, Q4/1. The normal pre-commit hook also
runs `make t0`; no hook bypass.

Full output and shell timings of the sweep and five review sets are the
six `.log.gz` files in `m6-t4b-patch-compatibility/`. The root Gradle and
T0 logs are retained there as well. Lane T's cgroup reads
`cpu.max=400000 100000`, `memory.max=7516192768` (7 GiB).
All test suites ran sequentially in the foreground.

No gate or affected deep ran here, and no review was requested. Resume the
builder-trusted acceptance from the former M5-F3a blocker. Its existing
reviewer findings F1/F2 are unchanged. The CF2 finding above and the
static-array applicability gap remain on their existing routes.
