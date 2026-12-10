# M6-T3b: companions and marker callees (2026-10-21, lane L1)

Base: `main` at `65ea3a18b`, branch at the previous stop `7fe95d494`.
M6-T3a's approved text merged at `76cca7c90`; the fixture merge is `c57fc6be5`.
The prerequisite check read all ten Group D source paths on `main`: the Java/Kotlin
ownership twins of OwnKtDataClassCopy, OwnKtDataClassEquals and OwnKtDataCopyArray,
and kotlin/ownership/OwnRecordValue, OwnRecordEquals, OwnRecordHashCode,
OwnRecordToString. The old forecast-table blocker is closed: its six forecast stems
are not files or prerequisites. No source fixture is edited.

## Specification and API inspection

Read the merged ir-spec 2.3, 2.6, L38.3–L38.5, L40, 7.1 and 10e; ownership 3,
5.1, 6 (`object-methods`) and 8; PLAN 3, 4, 6, 7 and 8; the prior text and redesign
notes. The implementation adds no promise word or ordinary type.

* [JVMS 2.6.1](https://docs.oracle.com/javase/specs/jvms/se21/html/jvms-2.html#jvms-2.6.1):
  descriptor arguments start at slot zero for a static method and after the receiver
  for a constructor. A long/double occupies two slots. The marker scan therefore
  excludes a two-slot access beginning one slot before the marker as well.
* [JVMS 6.5, wide](https://docs.oracle.com/javase/specs/jvms/se21/html/jvms-6.html#jvms-6.5.wide):
  widening changes the index encoding, not the local being accessed. The complete
  ASM MethodNode stream retains these indices in VarInsnNode/IincInsnNode; Code's
  existing raw-byte walk cross-checks the normalized instruction stream. Unreachable
  local accesses count too. No descriptor-only unused-parameter rule is used.
* [ClassLoader.loadClass](https://docs.oracle.com/en/java/javase/21/docs/api/java.base/java/lang/ClassLoader.html#loadClass(java.lang.String,boolean)):
  the inherited order delegates before findClass. N(D) must instead be answered
  from the indexed definitions before delegation. The loader keeps the original
  OnlyD name, bytes member and define method for existing tools, with an additional
  definitions map and loadClass override; no class-path callback is reachable.
  The tests ask for an indexed jdk.internal.misc.Unsafe to distinguish these orders,
  ask twice to check one definition, and ask for an unavailable third class.
* [ASM MethodVisitor](https://asm.ow2.io/javadoc/org/objectweb/asm/MethodVisitor.html):
  variable instructions and iinc expose their local index. The implementation uses
  the pinned dependency already used by Code, not a new ASM dependency.

## Implementation

KD2 extends the grammar by exactly one five-instruction production across all
initializers. Both constructor bodies, every property of C, and the branch targets
are checked before any JVM extraction. The existing array grammar/count bound stays
unchanged. Both indexed versions are checked before measurements or definitions;
then the fresh loader defines D and only the identified C. Neither C's fields nor
its constructors/methods are enumerated by reflection.

KD3 keeps the full descriptor and marks only its last parameter. The IR validator
checks the four 10e rows, omits that declaration from class reachability and call
arity, and forbids marker references/assignments. The lifter scans the source form
and permits erasure only at an immediately preceding null push with no branch target
at the invocation. The checker computes the callable closure before adding the
marker's entry-only rejection. Checked.Callable supplies only a Lean name and writes;
it is not a manifest entry. The emitter writes helper functions and their effects,
with no marker binder, bridge, registry entry or harness input.

KD4 is the instance/name/descriptor rule in the checker's own judgement. Its method
reason is combined and sorted with other own reasons; it removes the method from
the callable closure and callers follow through UNKNOWN_EXTERNAL.

The M5-S3 API leftovers are taken with this first Lifter edit: the historical M1 API
carries its (empty, since it refuses static reads) constant set; Structurer's list
API has a complete overload taking constants and the legacy overload fails closed;
culprit's single-method diagnostics keep the constants that record actually reads.
Module tests pin these cases.

The old catch census's four-member OnlyD assertion described the superseded
one-class loader. The guard now requires exactly three data fields and four methods,
keeps its original defineClass assertion, and checks the closed call vocabulary and
indexed-only branch of loadClass. Its existing extra-call/extra-loader plants remain.
This implements approved L38.4, without admitting another lookup source. A discovered
null operand regression in the new map overload was fixed: invalid internal operands
still fail inside the extraction worker as LiftFailure.internal, never as a refusal.

## Validation and handoff

Results and final handoff are appended below after the foreground acceptance commands.
No gate, affected deep, scratch activation, reviewer-set repin or Group D activation
runs on L1. The waiting lines stay in place. The reviewer step before round 1 owns
review/M5-T1a, M5-T1b, M5-T1c, M5-T1d, review/M4's Kotlin parts and review/M6-T3a.

### Acceptance on L1

* Foreground `./gradlew -q :frontend:ir:test :frontend:lift:test :frontend:own:test :frontend:emit:test :frontend:structure:test`:
  PASS, exit 0, W111.756 s. The required lift/own/emit acceptance is included.
  IR 182, lift 624, own 454, emit 130, structure 314 tests, 1,704 total, no failures.
  This includes MarkersRunTest's real Lean package build of both scalar and
  heap-writing marker helpers, as well as the nine 10e patches.
* `bin/achates fixtures build --out build/fixtures`: PASS, exit 0, W1.792 s;
  2,043 built, no errors, no deferred parts, 89 waiting parts retained;
  compile memo 1,863 from the store, zero compiled. The preliminary invocation
  without the required `--out` was a CLI usage error and did no build.
* Initial whole golden comparison: only the two units below differ (W13.975 s).
  Scoped `fixtures golden --update` on those two source paths: exit 0, W2.180 s,
  exactly eleven files changed. Every diff was read against the merged text.
  Final whole comparison: PASS, exit 0, W6.842 s; all 1,956 IR documents,
  all 1,956 manifests and all 10,108 Lean modules equal, no missing result.
* `bin/achates mutate --check-planting --one-per-path --tier quick`: PASS,
  exit 0, W201.791 s, all eight representatives `ok` (three rewrite/runtime
  catches, four Java apply/compile/dump results and the JDK catch). The Java
  representatives' `status=survived` is the planting check's successful
  changed-output result, not a full mutation kill/survival judgement.
  Snapshot `0ccb917fc02c62d8d4224f1b8c612c2dcdde74169e8f324d1d1b8d7466a69a5f`.
  Complete planting output: [planting.log](m6-t3b/planting.log).

Final golden comparison: [golden-final.log](m6-t3b/golden-final.log).
Module command completion: [modules.log](m6-t3b/modules.log).
These are acceptance checks, not a lane-T gate/cap/dry-run record.

### Every intentionally changed golden

All paths below are under `tests/fixtures/expected/` and are kotlinc results.
The other 1,954 units compare byte for byte. No evidence result changes here.

| Unit prefix | Changed suffixes and text reading |
|---|---|
| `ir/kotlinc/kotlin/spec/KtStaticCompanion.ir.json` | L38.3's one companion production now permits extracting TABLE `[1,2,3,4]`; both readers get ordinary static-load bodies and the one fixed array constant. |
| `manifest/kotlinc/kotlin/spec/KtStaticCompanion.manifest.json` | `at` and `size` ACCEPTED, with the existing `clinit_ok`, `extracted_constants`, `no_stack_overflow`, `no_oom` words; no new assumption. |
| `lean/kotlinc/kotlin/spec/KtStaticCompanion/` | `Consts.lean` contains the exact four-element array, `Funs.lean` contains checked indexing/length, `Bridge.lean` has two ordinary entry adapters and `Main.lean` registers those entries. All four read against L38 and ordinary array emission. |
| `ir/kotlinc/review/M4/KRejects.ir.json` | `copy$default` is a lifted body with its final marked Object parameter; the mask reads x/y through the receiver and calls ordinary copy. `copyDefault` calls it with four ordinary arguments and no marker. L40 and 10e. |
| `manifest/kotlinc/review/M4/KRejects.manifest.json` | The helper's entry remains REJECTED with exactly its previous `UNSUPPORTED_TYPE:Ljava/lang/Object;` reason; the caller becomes ACCEPTED with the existing words on p. Ownership 5.1. |
| `lean/kotlinc/review/M4/KRejects/` | `Funs.lean` defines the helper with p0–p3 only and the caller; `Bridge.lean` and `Main.lean` add only the caller. No helper bridge/registry entry. KD3's model choice, ownership 5.1. |

The source headers still describe the old results. This is a finding/handoff,
not permission for the trusted builder to edit them:

* Test writer: `tests/fixtures/kotlin/spec/KtStaticCompanion.kt`, its `at` and
  `size` parts, old REJECT/CLINIT_SIDE_EFFECT -> ACCEPT under KD2; derive the new
  headers/evidence from L38.3–L38.4. Its explanatory source comment also describes
  the old grammar.
* Reviewer step: `tests/fixtures/review/M4/KRejects.kt`, `copyDefault`, old
  REJECT/UNKNOWN_EXTERNAL -> ACCEPT under KD3. The helper's own rejection stays.
  This file is already in the planned review/M4 compatibility step.

### Mutation patch handoff

All 103 patches were checked with `git apply --check`; 98 apply. Exact errors:
[patch-application.txt](m6-t3b/patch-application.txt). No patch/catalog was edited.

Context-only refreshes for a builder (their `-` lines are unchanged):

* `lift-const-d3-second-clinit-unchecked.patch`: the original three-argument
  permits member remains, with its loop now in the indexed overload.
* `lift-const-d4-all-fields-not-fixed.patch`: fixed-batch filtering unchanged;
  the closed definitions map is now constructed before read.
* `lift-const-d4-version50-allowed.patch`: D's exact guard unchanged; the new
  guard of C and its indexed lookup add context.

Changed `-` lines, routed to their mutation builder (last refresh `b8fbd5c83`,
`Role: builder`), rather than silently reinterpreted by this trusted builder:

* `lift-const-d4-loader-defines-classpath.patch`: adapt its deliberately open
  class-path loader to the new N(D) read overload/loader. Its fault must still
  define a third analysed class, not merely the now-permitted C.
* `lift-const-d4-loader-reused.patch`: adapt its shared loader/thread fault to
  the definitions map, preserving the fresh-batch rule it violates.

Existing named members/overloads remain: ConstantGrammar.permits(id, cn, bytes),
ConstantExtraction.read's byte-array and walk seams, OnlyD(binary, bytes), its
binary/bytes fields and define(), and the public Param and Checked constructors.
The planned reviewer step must still refresh set pins/plants for the intended
new results. The five refreshes remain prerequisites to the later full mutation
runs, even though all eight representatives of R6 passed here.

The marker target test has two verified null-bearing paths into one invocation;
its physical preceding instruction is still `aconst_null`. It therefore isolates
the no-branch-target clause from the consecutive-null clause. The check requires
UNKNOWN_EXTERNAL even though both particular paths happen to pass null.
The existing format/lint follow-up M6-T3a-f2 is still needed before deriving
fixture headers that name OBJECT_METHOD; this trusted change edits neither table.

### Required root command before the commit

Foreground `./gradlew -q -Pachates.t0=true test :frontend:cli:installDist`:
PASS, exit 0, W225.626 s. No MutationNativeTraceTest stop or additional known-flake
occurrence. [Completion log](m6-t3b/root-before-commit.log).
After the test-only strengthening of the branch-target case, the focused
`:frontend:lift:test --tests achates.lift.MarkersTest` also passed, exit 0,
W19.741 s ([completion log](m6-t3b/marker-target-test.log)). No product source
changed after the planting check. The normal commit hook runs make t0; it is
never bypassed. The task remains in progress for its named next-role steps.

## Builder patch-refresh continuation

The builder resumed on the same branch after `c2963f941`. The requested rule was
to change only patch context and `@@` coordinates: every inner removal and
addition line had to remain byte-for-byte equal to `HEAD`'s patch. A comparison
that filters each patch to its inner `-` and `+` lines reports `PAYLOAD UNCHANGED`
for all five entries.

Three entries admit that refresh:

* `lift-const-d3-second-clinit-unchecked.patch`: the hunk moved from the old
  three-argument `permits` entry to the indexed private overload, with its
  existing `companion` local as context. `git apply --check` passes; planting
  applies, compiles and changes 1 result (36.8 s).
* `lift-const-d4-all-fields-not-fixed.patch`: only the second hunk's coordinates
  and context changed, from the old byte-array extraction call to the companion
  definitions-map construction. `git apply --check` passes; planting applies,
  compiles and changes 3 results (22.4 s).
* `lift-const-d4-version50-allowed.patch`: the companion version guard is the
  new following context; the holder-version removal is unchanged.
  `git apply --check` passes; planting applies, compiles and changes 2 results
  (26.0 s).

Two entries do not admit a context-only refresh and are left byte-for-byte
unchanged as findings for their mutation-entry owner:

* `lift-const-d4-loader-defines-classpath.patch`: its ExtractedConstants hunk
  removes the old `ConstantExtraction.read(... known.bytes(), keys)` call, and
  its worker hunk changes the byte-array overload and assigns `loader.world`.
  The implementation now constructs the closed definitions map before calling
  the map overload, and that overload constructs `OnlyD(binary, definitions)`.
  The removed execution path no longer exists; moving the old payload would not
  plant its stated open-class-path fault in the new N(D) implementation.
* `lift-const-d4-loader-reused.patch`: its worker hunk removes
  `new OnlyD(binary, bytes)` and replaces that loader. The extraction worker now
  receives the definitions map and constructs `new OnlyD(binary, definitions)`.
  The exact removal line no longer exists, and changing it would reinterpret the
  plant rather than refresh context.

The five individual `git apply --check --verbose` invocations therefore report
PASS, PASS, FAIL (both named files), FAIL (ConstantExtraction), PASS in the
catalog order named above. The required foreground command
`bin/achates mutate --check-planting --tier quick --targets lift --only
lift-const-d3-second-clinit-unchecked,lift-const-d4-all-fields-not-fixed,lift-const-d4-loader-defines-classpath,lift-const-d4-loader-reused,lift-const-d4-version50-allowed`
used snapshot `01b79aa658286e73a9d124bdd6c7af57e8055cd5968c8547512a5e1136324aaf`
and exited 2 after the three successful plants and the two stale patches. It
reported no additional failure. This continuation runs no gate, per its brief.

The required foreground root command
`./gradlew -q -Pachates.t0=true test :frontend:cli:installDist` passed, exit 0,
W182.1 s by the attached command's wall readings, with no output and no
MutationNativeTraceTest stop. The task stops at the two owner findings; the test
writer's header updates are not represented as the next step until those entries
are adapted by their owner under a brief that permits changing their planted
transformations. Foreground `make t0` then passed: `total ok`, W15.0/60 s,
C11.0/f1.00, judged 11.0/120.0 CPU s, Q2/1; every row was `ok`. The normal
commit hook's `make t0` remains decisive.

## Builder loader-patch rewrite continuation

The continuation brief permits the two stale patches' planted transformations to
move with `c2963f941`'s definitions-map loader, while their catalog bugs and specs
stay unchanged. No catalog entry or trusted source is changed.

* `lift-const-d3-second-clinit-unchecked.patch`: `git apply --check` PASS;
  planting applies, compiles and changes 1 result (22.7 s).
* `lift-const-d4-all-fields-not-fixed.patch`: `git apply --check` PASS;
  planting applies, compiles and changes 3 results (16.4 s).
* `lift-const-d4-loader-defines-classpath.patch`: rewritten at the new closed
  definitions map. The plant adds every analysed class to that map, so `OnlyD`
  lazily defines any class-path class the verifier requests instead of only D and
  its identified companion. `git apply --check` PASS; planting applies, compiles
  and changes 4 results (22.8 s).
* `lift-const-d4-loader-reused.patch`: rewritten at the map-taking extraction
  worker. The plant adds each batch's definitions to one shared loader, defines D
  through it, and runs successive extractions on the caller thread, preserving
  the catalog's reused-loader/reused-thread fault. `git apply --check` PASS;
  planting applies, compiles and changes 1 result (22.1 s).
* `lift-const-d4-version50-allowed.patch`: `git apply --check` PASS; planting
  applies, compiles and changes 2 results (23.6 s).

A root-level `git apply --check` of every patch under `mutation/patches/` passes:
103 PASS, zero failures. The required foreground five-entry command was:

```
bin/achates mutate --check-planting --tier quick --targets lift --only lift-const-d3-second-clinit-unchecked,lift-const-d4-all-fields-not-fixed,lift-const-d4-loader-defines-classpath,lift-const-d4-loader-reused,lift-const-d4-version50-allowed
```

It used snapshot
`9ac518e8aba58f16f2c5c50aa099cb758ac39d1a1ef486c2a907c7eb2176a099`
and passed, exit 0: all five entries applied, compiled and changed results. No
gate is run by this continuation's brief. The test writer's header updates are
next.

The required foreground
`./gradlew -q -Pachates.t0=true test :frontend:cli:installDist` passed, exit 0,
W175.734 s, with no output and no `MutationNativeTraceTest` stop. The attempted
`/usr/bin/time` wrapper exited 127 before Gradle started because that executable
is absent; Bash's built-in timer measured the one actual Gradle invocation.
Foreground `make t0` then passed: `total ok`, W8.5/60 s, C9.9/f1.00, judged
9.9/120.0 CPU s, Q2/1; every row was `ok`. The normal commit hook's independent
`make t0` remains decisive.
