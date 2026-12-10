# M4-T2a: exception names that the value format can print

Builder-trusted, 2026-10-07. Source inspection for decision "M4-S2",
item 13, and M4-T2a step 1.2. The candidate below passed the module
acceptance, but was restored after the mandatory t0 scanner failure.
It is preserved, unapplied, in `docs/notes/m4-t2a-step1-candidate.patch`;
the stop is explained in `docs/notes/m4-t2a-step1-scan.md`.

Sources read: `docs/value-format.md` section 7,
`lean/AchatesExec/Bridge/Json.lean` (`Bridge.isClassName`),
`frontend/value/src/main/java/achates/value/Outcome.java`
(`Outcome.Threw.isClassName`), and `docs/ir-spec.md` 2.2, 2.6 and L35.

The value format and both codecs require ASCII identifier segments
`[A-Za-z_$][A-Za-z0-9_$]*`, joined by single dots. Excluding non-ASCII
alone is insufficient: the IR can also write `p.1E`, `p.1pkg.E` and
`p.E-Name`, which the value format refuses. Dollar signs, underscores,
digits after the first character, default-package names and nested
names are permitted.

The candidate `World.modeledException` checks the thrown class's own internal
name against that grammar, with slashes instead of dots. The check is
one iterative pass, without regex recursion or a new module dependency.
A name outside the grammar makes an analysed, IR-writable throwable
class not modeled. Existing L31/L35 scanning then gives
`UNSUPPORTED_TYPE:L<class>;` at its `new`; the ordinary constructor
closure gives `UNKNOWN_EXTERNAL` for its unmodeled constructor.
Object classes retain the IR's name grammar.

The restriction applies to the thrown class's own name. A trivial
ASCII-named exception whose superclass is an IR-writable non-ASCII
exception can still be modeled: the outcome prints the thrown name,
and 2.6's superclass walk still requires writable names and clean,
linked trivial constructors. Its class set retains both class records.

The candidate `ExceptionNameTest` assembles legal JVM classes, runs each caller on
HotSpot, and checks the default M4 block/document entry points. It
covers six refused spellings, six permitted spellings, and an ASCII
subclass of a non-ASCII superclass. It compares exact refusal reasons,
throw statements and class-set names. These are module tests; a
standalone verdict fixture for these spellings remains for the test
writer/reviewer.

The candidate switches the two no-dialect overloads to M4; the committed
tree retains M3 until step 1 passes. Explicit M3 still supports
historical documents and tests. The standalone M1 `lift` entry point
continues to implement its documented straight-line subset.


## Applied on the step-1 retry (2026-10-07)

After scanner repair `28c04395`, the saved spec/World/default/test hunks
are applied as product changes. The exact lift/structure acceptance
passes on these inputs; all 13 exception-name cases are included.
Both no-dialect overloads now use M4. The stop history above remains
for comparison; current validation and handoff are in
`docs/notes/lift-m4-calls.md`, "Step-1 retry after scanner repair".
