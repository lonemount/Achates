# M6-T1c step 2: the lifter's metadata flags and complete documents

Builder-trusted, 2026-10-20, lane L1 (cores 8,10). The committed prerequisite is
`f23c31b6f` (reviewer's list); the base/main is `da7f45ae4`. Main was already an
ancestor at the start, so there was no merge or rule-5 cleanup commit.

## API and specification reading

Read `docs/ir-spec.md` 6a (KN1–KN3, KN5), L29/N7 and 2.7/V-CST-1;
`docs/ownership.md` 5.0 and 6.2; `docs/naming.md` E1–E3; the M5-S3 leftovers in
`plan/M6.md`; and the reader's API/source inspection in
`docs/notes/kotlin-metadata-jvm.md`.

The [official strict-read API](https://kotlinlang.org/api/kotlinx-metadata-jvm/kotlin-metadata-jvm/kotlin.metadata.jvm/-kotlin-class-metadata/-companion/read-strict.html)
reports unsupported versions/corrupt metadata as `IllegalArgumentException`.
The pinned reader already implements that closed form and the exact interval;
this task reuses it, without adding a catch or a metadata interpretation.
`MethodFlags.irParameter` accounts for the leading dispatch receiver; descriptor
positions count arguments rather than JVM local slots (a long uses two slots).
Field facts are keyed by their own declaring class, name and descriptor.

[JVMS 6.5 dup](https://docs.oracle.com/javase/specs/jvms/se21/html/jvms-6.html#jvms-6.5.dup)
duplicates the category-1 value; [ifnull](https://docs.oracle.com/javase/specs/jvms/se21/html/jvms-6.html#jvms-6.5.ifnull)
pops only the tested reference. The existing stack-variable copy therefore
remains. The integration test compares the actual blocks and locals with the
same bytes labelled javac, and checks that the copy survives.

L29 explicitly adopts the exact `(Object,String)V` overload of `checkNotNull`.
The pinned disassembly (`docs/notes/kotlin-intrinsics/Intrinsics.javap.txt`,
lines 346–355) tests the first argument and calls `throwJavaNpe(String)` only
on null. The text-entry guard and translator already pop a message for every
recognized two-argument signature. Recognition now includes this exact row;
wrong descriptors, interface method references and analysed shadows remain
ordinary calls/refusals. No other intrinsic or promise word is added.

## Implementation and boundaries

`KotlinFlags` caches immutable reader facts by analysed owner for a lift run.
It attaches both `nullable` and `unsigned`, only by OR with existing bits;
KN3's classifier-to-flag function stays `MetadataFacts.widen`. Block signatures
are flagged before the structurer, including closure members and shape-only
bodies. The M1 API flags its lifted signatures too. Class-set records use each
analysed class's own metadata, including classes reached only from field or
signature types. Refusals, descriptors, locals, blocks and bytecode operations
are preserved. Java/ECJ/assembler paths do not read metadata.

Both flags are intentionally written here. KN5 defines both and the existing
reader places both. Unsigned is only an interpretation/input-edge fact; this
change adds no unsigned arithmetic or external row.

The list structurer has a constants-taking overload and validates the complete
document. The historical straight-line `Lifter.lift` also takes an explicit
constants list; its old overload means an empty list, and never drops a supplied
list. The M1 subset still refuses static reads, so a nonempty supplied list is
unused and fails V-CST-1. No production path calls that API. `Lifter.culprit`
projects the original constants to the exact triples each checked method reads,
including all structured regions and outlines. The same iterative collector
selects the final extraction's records, retaining its UTF-8 order. Tests pin a
valid first static reader followed by the actual invalid method, distinct
constants per method, all region forms/outlines, and missing/unused records.

## Module expectations and review-owner handoff

The full module run initially passed lift (623) and kotlin (10) and found three
pre-M6 expectations in structure (314 total). The spec's `m3-kotlin` example
now marks `size`'s `a: IntArray?` nullable, by 6a/KN5. In the module test
`ReviewedM3DocumentsTest`, five specifically named M3-T1a `IntrinsicsKt` array
parameters are hand-marked nullable, and assembler `ktTwoArg` has the literal
L29 body `check.nonnull p0; return 1`. The source/metadata reader is not used to
construct these expectations. All methods, code, flags and canonical bytes are
still compared. The historical reviewer-owned pins are untouched; the same
explicit expectations also select deep interpreter cases.

The reviewer's list needs one correction: `review/M6-G5`'s `nn2Itf` is an
`InterfaceMethodref` to the platform *class* Intrinsics. It remains refused;
its existing pins need no change for N7. [JVMS 5.4.3.4](https://docs.oracle.com/javase/specs/jvms/se21/html/jvms-5.html#jvms-5.4.3.4)
requires ICCE when resolving an interface method reference whose owner is not
an interface. The existing `call.itf` guard is retained and a module test pins
this exact new-overload refusal. This is also the existing set's property, and
no set comparison or verdict is changed here.

Gate, R12 (`scripts/gate.sh --prove-keys`), R6 planting if applicable and affected
deep belong to lane T. Group N's waiting lines stay until the planned triage dry
run and activation. No gate or deep run is performed on L1.

## Builder's review-set search

`git grep -l -E 'nullable|unsigned|goldens4|Reemit4|Manifests3c|Spec2|m6Ids' -- 'tests/fixtures/review/*/reads' 'tests/fixtures/review/*/run.sh' 'tests/fixtures/review/*/tools/*'`
matched 116 files in 45 sets. Cross-read with the committed flagged-member lists
and the reviewer's sections 2–4: no additional affected set found. The direct
flag consumers remain M4, M6-T1a, the M3-T1a/M3-T1c kits, M6-T5 and M3-T6;
the golden/prototype consumers are M4-T2a/M4-T2b, M3-T3c, M2-T6a/M2-T1a,
M3-T4a, M4-T4a/M4-T4b and M5-T1c. The hand-flag sets remain M6-T1d and
M6-T1e; activation checks remain M6-F1/F2/F4. M6-G5's interface control is
the correction explained above. Mutation count pins and evidence-header
comparisons remain the triage/reviewer steps the list names. No reviewer-owned
file is edited by this builder step.

The module acceptance command including structure passed in 64.371 s:
623 lift + 10 kotlin + 314 structure = 947 tests, zero failures/errors/skips.
The required root warm-up's first run found the IR module's byte mirror of
`m3-kotlin` still false after the spec example changed; its one nullable bit
was amended to match the spec. No IR validator or comparison changed.

## Required companion key update (outside this role)

Read-only inspection found that `ExtractionMemo.CODE_ANCHORS` names the lift
jar, but neither `achates.kotlin.MetadataFacts`'s jar nor
`kotlin.metadata.jvm.KotlinClassMetadata`'s pinned jar. The Kotlin runtime jar
(`kotlin.Metadata`) is now also tool code the reader executes, independently
of whether a user supplied it on the input class path. A later reader/library
change at fixed lifter code would keep an old extraction key. Separately,
`Affected.GENERATION` omits `frontend/kotlin/`, so a reader-only change could
leave the affected golden selection empty. Both are existing untrusted key
lists, outside `agents/paths.toml`'s builder-trusted allowlist.

The concrete unapplied companion patch is `m6-t1c-key-anchors.patch`: three code
anchors (reader, metadata library, Kotlin runtime) and the generation prefix.
An authorized untrusted builder/human must apply it, pin the new dependencies
in its module tests and read the changed anchor documentation before R12 on
lane T. The patch alone is not a completed/validated fix and no outside-role
source is edited here. The current lift-jar change itself moves existing keys;
that does not satisfy KN1's durable key contract for later reader-only changes.

The root warm-up's next run exposed `ArraysRunTest`'s synthetic union of
Java and Kotlin spec examples, now invalid under KN5 because `size` carries
a true nullable bit. That module test now emits one document per original
compiler and aggregates the same accepted-method, row, array-method and
throwing-row counts. Every original method and input still runs, every
comparison stays exact, all thresholds are unchanged, and no compiler or flag
is relabelled/cleared to make a mixed document valid. Both fixpoint and fuel
variants exercise the corrected document construction.

## Scoped validation

Required foreground root Gradle warm-up passes: 44.714 s, exit 0, after the
spec-mirror and homogeneous-document test amendments above. The first two
attempts (220.895 s, 48.401 s) failed only those task-related expectations. No
MutationNativeTraceTest stop occurred. This is a light-lane check, not a tier
record or budget measurement.

Fixtures build passes in 2.640 s: 2,043 built units, zero deferred parts/errors,
89 waiting parts unchanged; compile memo 1,863 hits, zero compiles. Golden
update passes in 12.242 s and a fresh comparison passes in 3.434 s:
1,956 IR documents, 1,956 manifests, 10,108 Lean modules, all equal, no missing
unlisted file or failure. The 51 changed files and their KN5/KN4/E2 readings
are `docs/notes/m6-t1c-goldens.md`; 47 nullable bits, nine semantic manifest
entries, 13 Lean files in five packages. Every unchanged IR component is
structurally identical, and every changed flag matches the reviewer's committed
TSV. N7 changes no product golden: besides the interface-reference control,
`Refusals.asm` supplies its own analysed Intrinsics shadow, as its source
explicitly says (lines 102–111). Its header/pins remain correct. The kit-only
platform `ktTwoArg` is the N7 module expectation that changes.

Final origin audit before the commit found that an explicitly requested
platform method can reach the translator even though closure/class-set
traversals exclude platform members. `KotlinFlags` therefore takes
`World.Known`, and a single `enabled` predicate requires compiler kotlinc and
`Origin.ANALYSED` before any of its three entry points can reach the reader.
This enforces KN1 at the flag producer itself, including the historical M1
API. A module test uses identical compiled nullable/unsigned methods with
only their class-path origin changed to platform: both block and M1 APIs
leave their flags false. The normal-origin controls already pin true flags.

The preliminary T0 before this origin audit passed: W55.4/180 s, judged
65.1/120 CPU s, f1.00, Q2/1; 4,230 smoke methods / 190,637 rows, zero
mismatches/timeouts/crashes (4,221 memoized). It is not the final-code check;
the origin amendment is followed by module/root checks and the ordinary hook.

The final origin-guard code passes module acceptance plus structure in
74.213 s: **948 tests**, 624 lift + 10 kotlin + 314 structure, zero failures,
errors or skips. The required foreground root Gradle command on that code
also passes, **268.679 s**, exit 0; no MutationNativeTraceTest stop.

## Main's movement during the final checks

At the final recheck main advanced from `da7f45ae4` to `65ea3a18b`, through
`4d6edf63f` and `65ea3a18b` (both only `agents/models.toml`). `git merge-tree
--write-tree --name-only HEAD main` returned a tree and no conflicted path.
`git merge --no-commit main` completed automatically, with only the inherited
model-configuration file staged. No governance file was edited by hand. The
scoped code/goldens are committed with this clean merge, with the ordinary
role-path check and hook. Rule 5's reading of STATUS is recorded separately
after that commit. No source, golden, review pin or plan on main moved.

Final-code golden comparison after the origin guard: exit 0, 11.510 s;
1,956 IR / 1,956 manifest / 10,108 Lean files all equal.

Required foreground Gradle warm-up after the clean merge also passes, exit 0,
0.647 s (up to date). The final-code T0 and each ordinary commit hook follow.

Final-code standalone `make t0` passes after the merge: exit 0, command wall
23.917 s, tier wall **23.2/180 s**, raw/judged **33.3/120 CPU s**, f1.00,
Q2/1. All rows ok. Smoke: **4,230 methods / 190,637 rows**, zero mismatches,
timeouts or crashes; all 4,230 results memoized from the preceding check.
Full output/table: `m6-t1c-data/t0-final.log.gz`; no cap, count, factor or wall
limit changed. This is the lane-L1 hook preparation, not a lane-T gate record.

## Separate rule-5 STATUS reading and final handoff

Code/clean-main merge commit: **`fbc5b7ee6`**, parents `f23c31b6f` and
`65ea3a18b`. Its ordinary hook passes T0: W16.9/180 s, judged24.2/120 CPU s,
f1.00, Q2/1; all rows ok, all 4,230 smoke results memoized, no trace stop.
Hook log and timing are recorded under `m6-t1c-data/commit-code.*`.

After that merge, read `git diff main -- STATUS.md`: five additions and no
deletions, consisting only of this task's progress record, the prerequisite
reviewer's record and the key companion request. Main removed no line that
the union driver restored; nothing needed deletion. `git merge-tree
--write-tree --name-only HEAD main` returned HEAD's tree and no filename.
This separate record changes STATUS/review/notes only, no code or golden.
The required foreground root warm-up runs again before its ordinary hook.
The task remains in progress, with its gate/proof/deep on T and the documented
untrusted companion/owner prerequisites; nothing pushed or activated.

The required foreground root command for this record passes too: exit 0,
**187.242 s**, no MutationNativeTraceTest stop. Its log/timing are
`m6-t1c-data/root-rule5.*`. The normal pre-commit hook decides this commit.
