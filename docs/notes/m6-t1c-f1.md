# M6-T1c: F1 repair before round 1

Builder-trusted, 2026-10-21, lane S1 (cores 12–15, Q4/1, 7 GiB).
Starting HEAD `9b0021a40`, main `32b473402` already merged. The person’s
2026-10-20 about 22:25 -0700 standing instruction lets the operator take
recommendation (a) in the third reviewer wait: the owners repair F1 and F3
before round 1; F2 does not block. This step repairs F1. The builder’s F3
patch rebase, then the reviewer’s pins, remain next. No gate in this step.

## Specification and API inspection

Read PLAN §§3, 4, 6, 7, 8; `docs/ir-spec.md` L29 and §§7, 7.1; the review’s
step-before-round-1 section 8/F1 and third wait; the previous M6-T1c lifter,
golden, merge and lane-T notes. L29 gives a text entry only to a String
`ldc` immediately followed in the same block by the exact supported
`invokestatic`. There is no adopted message form for a null entry, a local
message or an intervening instruction. Such a call must receive a reason,
rather than abort extraction. A method that otherwise reaches translation receives the existing
UNKNOWN_EXTERNAL reason for its unmodeled call form. No intrinsic signature, assumption
word or same-behavior comparison is added or widened.

Inspected [JVMS 6.5 invokestatic](https://docs.oracle.com/javase/specs/jvms/se21/html/jvms-6.html#jvms-6.5.invokestatic)
and [ldc](https://docs.oracle.com/javase/specs/jvms/se21/html/jvms-6.html#jvms-6.5.ldc):
static arguments retain descriptor order and are popped at the invocation;
a String constant pushes a reference. Neither rule turns a null or a
String loaded from a local into L29’s special text entry. Read the pinned
`Intrinsics.javap.txt`, `checkNotNull(Object,String)`: the message is read
only on its null arm. That behavior does not authorize another L29 form.

## Repair and regressions

`TypeRows` checks the message form before translation, using the existing
`Refusal.textEntry` rule and exact intrinsic signature recognition. For a
method that steps 1 and 2 permit, a two-argument intrinsic without L29’s
text entry has no adopted model: the method receives UNKNOWN_EXTERNAL
with the exact callee id and instruction offset/line. Its closure callers
are then refused by the existing propagation. A method already refused by
step 1 or 2 is not given this analysis-stage check, as section 7 requires.
Literal-message and one-argument calls retain their previous checks.
Call scanning, closure expansion and `Translator.intrinsic` (including
its invariant check) are unchanged by the final repair.

The new module regression covers all three two-argument signatures,
direct null, a null local, a null across a block, a String parameter,
a literal separated by nop, the supported literal and a plain control.
It checks exact reason lists/offsets in M3 and M4, with and without
closure, and separately a caller-only closure entry. Unsupported callees
become refused records and their callers receive UNKNOWN_EXTERNAL.
Reviewer probes already cover direct null, `checkNotNullParameter`, the
literal control and a closure caller; no reviewer fixture is edited.
An independent verdict fixture for a null/local/block message to
`checkNotNullExpressionValue` is still absent; the module regression
covers it meanwhile.

Two intermediate approaches were rejected by exact existing tests, with
no existing comparison changed. A broad platform guard failed M3’s
`OtherCompilersTest.aStepRangeCallsTheLibraryAndIsRefusedAsAnUnknownCalleeAlone`,
which pins that historical API’s expansion of other library calls. A
subsequent call-scan approach passed lift/Kotlin and reached the CLI recipe
finding, but the root warm-up found `ReviewedM3DocumentsTest`’s unchanged
assembler Intrinsics pin: ktNop and ktSplit must retain their unsupported
ldc reason alone, since section 7 skips step 3 for them. Adding ordinary
call sites had added UNKNOWN_EXTERNAL. The final analysis-stage check
preserves both exact contracts. Earlier candidate module logs are
`modules.*` and `modules-final.*`; the failed warm-up is `root-required.*`
and `root-initial-structure-failure.json`. Final-code checks use
`modules-repaired.*` and `root-final.*` below. These were implementation
findings before any commit or hook, not reasons to change a pin.

## Validation

All commands run in the foreground on lane S1. Complete outputs and JSON
command/timing/load records are in `m6-t1c-f1-data/`.

| Command | Result | Wall seconds |
|---|---|---:|
| `./gradlew -q :frontend:lift:test :frontend:kotlin:test :frontend:structure:test :frontend:cli:test :frontend:cli:installDist` (final code) | RED, exit 1, solely CLI `NearMissCommandTest` (below) | 313.894 |
| `./gradlew -q :frontend:lift:test :frontend:kotlin:test` (plan acceptance) | PASS, exit 0, up to date | 0.872 |
| `ACHATES_NO_REBUILD=1 bin/achates fixtures build --out build/fixtures` | PASS, exit 0; 2,043 units, zero errors/deferred parts, 89 waiting parts unchanged, 1,863 compile hits | 2.534 |
| `ACHATES_NO_REBUILD=1 bin/achates fixtures golden` | PASS, exit 0; 1,956 IR, 1,956 manifests, 10,108 Lean modules equal; none missing/failing | 14.952 |
| `ACHATES_NO_REBUILD=1 bash tests/fixtures/review/M6-T5/run.sh .` (alone) | PASS, exit 0, all ok, unchanged set/pins/comparisons; historical jars absent, that optional check skipped | 3.084 |
| CLI extraction of reviewer's `TwoArgNoText.asm`, all five entries, then caller-only `--closure` | PASS, both extractions exit 0; exact refusals and lifted controls | 1.821 |
| `ACHATES_NO_REBUILD=1 bin/achates evidence --all` | PASS, exit 0; 12,428/12,428 pass; all 1,956 saved results equal; zero stale/differing/missing | 39.076 |

The final module reports (`modules-repaired-reports.json`): lift 627 fast +
25 gate-tagged tests, Kotlin 10 fast + 5 gate-tagged tests, structure 314
fast + 1 gate-tagged test, CLI 550 fast + 43 gate-tagged tests. Every test passes except the one CLI test below.
No errors or skipped tests. A module's default `test` depends on its
`gateTest` task (`JavaModulePlugin`); this is not `make gate`. No make gate,
R12, affected deep, waiting-line activation or reviewer-set update ran.

**Separate owner finding, not hidden by the passing scoped checks:**
`frontend/cli`'s `NearMissCommandTest.allRecipesRejectWithOnlyIntendedCodeAndControlsAcceptUnderAllCompilers`
fails its unchanged exact comparison. The generator uses seed 1, count 11,
features m4. Only these two Kotlin expectations fail:

- `gen.G0003#probe()[I`: expected NULL_ELEMENTS, actual ACCEPTED.
  `NearMissPrograms`' `null-elements` recipe is `fun probe(): IntArray? = null`.
- `gen.G0004#probe(Lgen/G0004Box;)V`: expected NULLABLE_FIELD, actual ACCEPTED.
  Its `field-nonnull` recipe stores null into the Kotlin box's nullable field.

KN5 (`docs/ir-spec.md` 6a) supplies the nullable flags, and ownership 5.0/6.2
permits these nullable boundaries. These recipes no longer establish the
claimed violation on this branch. Java/ECJ still give all eleven intended
rejections; Kotlin gives nine. The other 42 CLI gate-tagged tests pass.
All three full module runs reproduce this finding. This is the **untrusted
builder's generator recipe/CLI integration step**, outside this role's
allowlist, before a green full-module/gate claim; it is not repaired by
changing a comparison or code. The complete failure message/trace is in
`modules-repaired-reports.json` and `modules-initial-nearmiss-failure.json`.

The CLI probe documents are retained as `probe-direct.ir.json` and
`probe-closure.ir.json`: `cnn2Null` and `paramNull` are UNKNOWN_EXTERNAL at
offset 2; `cnn2Ldc` and `plain` lift; the closure has just the caller and
refused `cnn2Null`, with UNKNOWN_EXTERNAL at caller offset 1. Both commands
produce valid documents and exit 0. This repairs the extraction stop that
F1 described, without adopting a message form absent from L29.

Evidence reads 10,127 differential results and reports its existing 87
stops, zero pending/failing methods. **No saved evidence result differs in
this step, so no new triage re-save is required.** The five evidence
changes already on the branch are retained byte for byte (inventory below).

The final-code scoped logs use the `*-final` names above (the full module
command is `modules-repaired.*`). The required foreground item-11 root
command and `make t0` precede the commit; their results are appended below. The ordinary hook still decides
the commit. No budget, cap, probe quiet CPU, input count or hook changes.

## Golden inventory

All 15,976 tracked golden paths were read from main, starting HEAD and the
working tree. 15,920 equal main. The 56 existing differences are 19 IR,
19 manifests, 13 Lean modules and five evidence results, all unchanged
by this repair. `m6-t1c-f1-data/goldens-all.tsv.gz` names every path with
main/HEAD/working blob ids and its text authority;
`goldens-deltas.tsv` expands each of the 56 differences.

The 51 IR/manifest/Lean paths exactly match the prior named inventory in
`m6-t1c-golden-paths.txt` and the per-method reading in
`m6-t1c-goldens.md`: KN5’s nullable bits, ownership 5.0/6.2’s resulting
verdicts, and E1–E3’s emitted forms. The five evidence paths are the
committed triage results for OwnKtNullableField, OwnNullFieldSetter,
OwnNullReturn, FieldDefaults and review/M4/KRejects (`b17b018af`,
`72f8b3411`), each derived from its header and the same flag rules.
No golden is edited by this step.


## Commit checks

After the final STATUS edit, the exact required item-11 foreground command
`./gradlew -q -Pachates.t0=true test :frontend:cli:installDist` **PASS,
exit 0**, W325.171 s (`root-final.{log,json}`). No MutationNativeTraceTest
stop: no new M6-flake3 occurrence in this session. The earlier root failure
was this repair’s intermediate reason-list change, repaired above; the
final root command passes every fast module test, including the unchanged
ReviewedM3DocumentsTest comparison.

Standalone foreground `make t0` **PASS, exit 0, total ok**:
W40.8/180 s, raw C53.9 CPU s, f1.73, judged31.1/S240 CPU s, Q4/1.
Every row ok, zero mismatch, timeout or crash. The normal pre-commit hook
runs T0 again and decides the commit; no bypass. Full output/table and
command record: `t0.log.gz` / `t0.json`. No source or test is edited after these
passing commands. The note/review text records their results.

Final path checks confirm that every tracked golden remains starting
HEAD’s bytes and that no fixture, review set, comparison, budget, governance
file or build file was edited. `git diff --check` passes. The F1 scope is
complete; **M6-T1c remains in progress**, with the exact requested handoff
line in STATUS. The builder’s F3 rebase is next, followed by the reviewer’s
pins; the separately recorded generator recipes also need their builder
before any full-module green claim. No gate, affected deep or activation
was run, and nothing is pushed.

Large raw logs and raw logs containing trailing spaces are archived with
byte-preserving gzip, verified by decompression: `fixtures-build-final.log.gz`, `fixtures-build.log.gz`, `review-m6-t5-final.log.gz`, `review-m6-t5.log.gz`, `t0.log.gz`. No output line is normalized.
