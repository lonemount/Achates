# The pinned metadata reader (M6-T1b)

Inspected 2026-10-19 on the task worktree, against the approved text on main
(`docs/ir-spec.md` 6a, KN1 to KN3; `plan/M6-tasks.md`, M6-T1b).

Sources: [the official strict-read API](https://kotlinlang.org/api/kotlinx-metadata-jvm/kotlin-metadata-jvm/kotlin.metadata.jvm/-kotlin-class-metadata/-companion/read-strict.html),
[the official metadata guide](https://kotlinlang.org/docs/metadata-jvm.html), and
the exact [2.4.20 source artifact](https://repo.maven.apache.org/maven2/org/jetbrains/kotlin/kotlin-metadata-jvm/2.4.20/kotlin-metadata-jvm-2.4.20-sources.jar).
The artifact was inspected under `build/m6-t1b-api/`; it is not a build input.
The implementation depends on the catalog's existing `kotlin-metadata-jvm` pin.

## Strict reading and annotation data

`JvmMetadataUtil.Metadata` constructs `kotlin.Metadata` from the seven input
values (kind, version, data1, data2, extra string, package, extra int); null
arguments receive the annotation's defaults. ASM `ClassReader`/`AnnotationNode`
expose the values as alternating names and values; primitive and string array
visits become lists in the tree. Tests round-trip a real annotation through ASM
before reading it. The reader accepts those lists and direct array values, and
drops malformed known values or duplicate element names.

`KotlinClassMetadata.readStrict` calls `JvmReadUtils.readMetadataImpl`.
Version checking and corrupt data report `IllegalArgumentException` (the
library's `InconsistentKotlinMetadataException` extends it). The library's
exception wrapper propagates `VirtualMachineError` and `ThreadDeath`. The task
catches only `IllegalArgumentException` around that one library call; it does
not turn a failure of its own mapping code into missing metadata.

The version check accepts metadata starting at 1.1. Its ordinary upper limit
is the library compiler's next minor version, 2.5; metadata's strict-version
semantics bit lowers that limit to 2.4. **The library compares major and minor
only**, whereas the approved text says through 2.5.0. The reader additionally
enforces that literal interval using `JvmMetadataVersion.compareTo` after a
successful strict read. Thus 2.5.1 supplies no facts even when the library would
read it. The unit test pins both 2.5.0 and 2.5.1. A later expansion to 2.5 patch
versions needs the text's owner to decide the wording first.

Only one visible `Lkotlin/Metadata;` and kinds 1, 2, 5 are considered. A strict
refusal, an invisible annotation, duplication or another kind supplies no facts
and no method diagnostic. Application classes are never loaded by this module;
the only input is the caller's analysed `ClassNode` and document compiler.

## Declaration lists and recorded signatures

`Class.kmClass` holds functions, constructors and properties; `FileFacade` and
`MultiFileClassPart` hold `KmPackage` functions and properties. Each function or
property supplies context parameters before its optional extension receiver;
functions then supply ordinary parameters. Constructors supply their ordinary
parameters. There is no declaration value for the dispatch receiver.

`JvmExtensionsKt` exposes seven optional signatures: function and constructor
`signature`, property `getterSignature`, `setterSignature`, `fieldSignature`,
`syntheticMethodForAnnotations`, `syntheticMethodForDelegate`. Names/descriptors
are used verbatim and only against members of the very same class. The final
two signatures carry no declaration value. A delegated property's field holds
the delegate and carries no field fact. A static field has no IR class-record
slot and carries no flags. Missing signatures name no member.

The library's own metadata says a property's `setterParameter` is optional.
A default setter has none, and its argument type is the property's return type.
Getter attributes are mandatory and setter attributes optional, but neither
supplies a declaration value. A function/property's old `contextReceiverTypes`
list is refused when non-empty. The pin's `Readers.kt` converts old member
context receivers to context parameters; the class-level old list remains
separate and is not a declaration value. Hidden constructor parameters still
fail the descriptor arity check.

`LibraryModelTest` reads the pinned library's own metadata in strict mode, for
every model class that KN1 names and `JvmExtensionsKt`. It inventories model
properties (including optionality and unused properties), all seven signatures,
sealed classifier subclasses and enum variances. Additions, removals and changed
optionality fail that test. Its dispositions state what each optional absence
means. This is stronger than a census of Java getter types, which loses Kotlin
nullability.

## Matching and placement

The reader first counts all signature mentions, even ones it cannot map. Only
one eligible mention can proceed; filtering ineligible mentions first would
let a duplicate win. Arity is checked before any positional types, and every
compared parameter and result must match before any flags are published.

The KN2 array table is read with boxed element forms: `Array<Int>` compares
against `[Ljava/lang/Integer;`, while `Array<IntArray>` compares against `[[I`.
Invariant and OUT projections can be compared; star and IN projections claim
no descriptor set. Expanded types are used, abbreviated types ignored, and a
type-alias classifier at a compared value refuses the member. A flexible type
uses its lower bound. Unknown descriptor forms remain uncompared and grant
no supported IR type.

`MetadataFacts.widen` is KN3's single metadata-to-flags function. It ORs with
existing bits, places nullable only on a marked reference descriptor, and
unsigned only on the exact unsigned classifier's primitive descriptor. Boxed
`UInt?` is nullable, not unsigned; a type parameter is never an unsigned
classifier. No flag applies to the dispatch receiver. The module exposes
immutable flags, not the mutable library model, and does not edit an IR record.

## Verification handoff

The fast tests cover the annotation failures, signature/arity/type guards,
duplicate mentions, receiver offset, boxed/nested arrays, type aliases,
descriptor placement, setter fallback, delegated/synthetic/static members,
and monotone flag placement. The gate-tagged module tests compile the
reviewer's existing Probe1/Probe2, Ctx, Kn12, Kn2r3 and multi-file sources and
read their actual class files with the production reader, including forged
annotations. They do not modify fixtures or run the review set as a record.

Lane T still owns R12, R6, the gate, affected deep, the reviewer's prerequisite
step and the review request. No extraction producer has been activated here.
