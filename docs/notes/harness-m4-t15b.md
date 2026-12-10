# M4-T15b: partial harness and the missing classification API

Builder, 2026-10-06, branch `M4-T15b`, base `e58d9493`.

Continuation: `docs/notes/object-runner-m4-t15b.md` records the completed
integration after the trusted API and the merge of main. The partial-state
statements below are this earlier session's handoff.

The task implements PLAN sections 7, 9.2 and 10.3 and the M4-T15b brief.
This session leaves the task in progress. It adds no object execution path to
`jvm-run` or `diff`, and changes no fixture or trusted component.

## The checker API

`frontend/own/src/main/java/achates/own/TypeClasses.java` is the single classifier
of the class records. It decides VALUE, OWNED and OPEN from fields, finality,
superclass and the dependency fixed point. The whole class and all its query
methods are package-private. `OwnChecker.check` exposes `Checked`, which has a
manifest and per-method resolutions, without class classifications.

The harness cannot decide owned versus value from `ClassTable.Kind`: that enum
only carries the class-file final/class/abstract/interface spelling. In
particular, coding a subclass without its inherited fields would be wrong, and
shared immutable values must not count in a footprint. The table must be built
only from the checker's supported type classes, as reviewer N1 of M4-T15a asks.

Requested trusted change: a read-only public API, for example
`OwnChecker.classify(List<Ir.ClassRecord>)`, returning a public VALUE/OWNED/OPEN
enum by binary class name. It should delegate to the existing `TypeClasses`,
include open records, and have no dependency on the harness or value codec.
M4-T16d's leaf rule then reaches consumers through the same query. The actual
API name is the trusted builder's choice. Its classification must not be copied
into untrusted code or inferred from one synthetic method's verdict.

Trusted continuation (builder-trusted, 2026-10-06): the query is now
`OwnChecker.classify(doc.classes())`, returning a read-only `TypeClasses`
snapshot with public `TypeClasses.Kind` and `kind(binaryName)`. Pass the whole
validated document's class records; an absent name is OPEN. The implementation,
module tests and validation are in `docs/notes/own-classification-m4-t15b.md`.
The integration below remains the builder's next step.

## CLI class records

Both `IrRewrites` document constructors now preserve `classes`: the candidate
validator needs them too, otherwise it rejects a valid rewrite of a method with
a class-typed parameter. The regression requires a comparison to be changed
and the resulting document to validate, covering both constructors.

`PackagePlan.mergedDocument` keeps the union of the members' class records in
UTF-8 order, deduplicates identical records, and refuses differing records of
one name. `mergedModules` emits and checks that same document. Tests cover a
class parameter, a subclass record that rule 4 reaches, duplicate records,
conflicts, and ordering. The subclass record matters even when no method names
the subclass: losing it would change the analysed world for the leaf rule.

## Object input helper

`ObjectInputs` takes a codec class table and the loader of the run. Its caller
must eventually build that table from the checker API above. It calls the exact
declared class's `gen(int)` first; otherwise a no-argument constructor and field
filling, with the existing scalar edge values and array lengths 1, 2, 4, 8.
Default object construction stops at depth 3; an unsatisfiable nonnull graph
returns empty. Hook errors, missing builders and runtime subclasses are fixture
errors. Checks continue past a null field to detect a later subclass too.

The [Java 21 Field API](https://docs.oracle.com/en/java/javase/21/docs/api/java.base/java/lang/reflect/Field.html)
says access suppression permits reading record and hidden-class final fields,
but does not permit writing them. This helper reports reflection failures as
fixture errors; it does not use internal allocation or overwrite record fields.
A hook can create an immutable record's input, but connecting its exact object
to the worker and codec still belongs to the runner integration below.

The [Java 21 Class API](https://docs.oracle.com/en/java/javase/21/docs/api/java.base/java/lang/Class.html)
describes hidden classes as having names outside binary-name lookup. The hook
regression uses `Lookup.defineHiddenClass` on the builder's own compiled test
class, then the `getClass() == declaredClass` check refuses that result, as it
does an anonymous subclass at the root or inside a field.

Footprint independence and hook freshness are not yet checked by this helper:
they need the classification API. It is not connected to an execution path.

## Call-overlap check (5)

`HeapMonitor.callEntry(args, ownedClasses)` opens one `CallOverlap`; arguments
include the receiver. The supplied runtime `Class` set must be the checker's
owned classes in this run's loader. Primitive and nested arrays are tracked
automatically; value objects and other objects are outside these footprints.
Each argument's reachability uses identity and counts an object once per
argument, even with multiple paths or cycles. At return, overlapping objects'
own fields/elements are compared, primitives by value and references by
identity. A caller attributes the returned `rule 5:` findings to its activation.
Tokens are independent for nested/recursive calls. M4-T6 will weave their use
into fixture calls, including exceptional returns; the accepted-method
differential does not open them.

Tests cover the seven requested cases and additional reference replacement,
cycles, repeated paths, restored writes, shared value objects and exceptions.
The existing four checks are unchanged until their footprint integration.
The helper is nested under `HeapMonitor`, so the existing monitor content hash
includes its class files and invalidates results when it changes.

## Continuation

After the trusted classification API, build class tables and owned runtime
sets from it. Extend all four differential monitor checks to object footprints
and immutable-value sharing. Connect object input generation and shapes to
`DiffUnits` and `Diff`; extend `MethodId`, `WorkerMain`, `JvmRunner` and the CLI
for instance receivers, constructor results, object outcomes and typed posts.
Carry every new dependency through the JVM and differential memo keys. Finish
`docs/fixture-format.md` 6.1, 6.2 and 9.1 and `docs/testing.md` 2.2 and 7 with the
integrated behavior. Exercise the model at M4-T2a's activation, as the brief says.
Only then can M4-T15b move to Done. No review request is required for the
untrusted partial changes in this session.

## Validation in this session

The acceptance command passes: 310 tests in 37 suites, 86.019 s wall.
The gate ran once and ended only over budget at 602.3 s; every completed step
passed and no set exceeded its CPU cap. Its complete table and the checks cut
or never started are in `docs/runs/M4.md`, "M4-T15b partial harness". It was not
rerun. The API and runner integration remain unfinished irrespective of these
test results.

Five post-change T0 attempts ended only over budget in the affected smoke
differential. Its standalone report then passed all 8,169 methods and 413,049
rows, with no mismatches or errors. The unchanged-budget T0 subsequently
passed in 10.3 s, reusing all 8,169 results. `docs/runs/M4.md` records the attempts
and the report.
