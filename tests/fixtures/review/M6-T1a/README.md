# Review set M6-T1a: step 0 on the metadata reader and the `nullable` flag (KN1 to KN5)

The reviewer's step 0 of M6-T1a (`plan/M6-tasks.md`, "Task 1: the design", KN1 to KN5, and "Every text task", item 1; the record is
`docs/reviews/M6-T1a.md`, "Step 0, round 1" on the first form and "Step 0, round 2" on the redesign of decision "M6-T1a-r1"). There
is no text and no code: the probes attack the design. The files carry no fixture
marker (the reason codes are the text's to name) and the set waits under group N's line from the switch on (`plan/M6-tasks.md`,
"Waiting lines at the switch": `tests/fixtures/review/M6-T1a/`).

**The property** (KN3 to KN5; `plan/M6.md`, "Reviewer scope"): a fact of a class's `kotlin.Metadata` sets `nullable` only on the
member whose JVM signature it names, byte for byte, and only to `true`; no flag is ever evidence that a value is not `null`, so
every value the metadata calls non-null is judged by the bytecode and the assumptions, as for Java. And what the form was meant to
take (`plan/M6.md`, task 1: `T?` as `Option`, `!!` as `check.nonnull`, `?:` and safe calls as a `match`) it takes.

**Run:** `tests/fixtures/review/M6-T1a/run.sh [--update] [<repo root>]`. 93 checks, about 18 CPU s (lane L1, two cores). It needs
java, javac, python3 and the CLI's install (`bin/achates --version` builds it): kotlinc (`K2JVMCompiler`, the fixture flags of
`docs/fixture-format.md` section 5), ECJ, the pinned ASM and kotlin-stdlib jars, `achates extract` and `check`. `reads`: `cli` (`cli loaded` before M12-T2d; the declaration says why).
The 36 Facts checks of rounds 1 and 2 and the 11 of round 3 read the metadata with the pinned `kotlin-metadata-jvm` 2.4.20 (`gradle/libs.versions.toml`): the jar from the
install's lib once M6-T1b puts it there, or `ACHATES_KOTLIN_METADATA_JAR`; without it they are skipped and reported, and the exit
code does not change. The pins `expected/facts.txt` and `expected/facts-forged.txt` were written with the jar from Maven Central
(sha1 `779f05a8ace2ec0612af15f12ccc4820284d28e2`).

**Files.**
- `probes/Probe1.kt`: the declarations of the match (KN2) and of the reviewer's question: `?:`, `!!`, `let`, an extension on
  `IntArray?`, `@JvmName`, `internal`, a `UInt` parameter (mangled name), `@JvmOverloads`, `suspend`, type parameters, a typealias,
  platform-typed returns, `@JvmSynthetic`, `vararg`, a nullable return, two aliasing shapes (`aliasK`, `copyThenTest`), a class with
  nullable, `lateinit` and delegated properties, an inner class, a companion with `@JvmStatic` and `@JvmField`, an `object`, an
  interface default method, an enum with a nullable property, two value classes (`Box` over `IntArray?`, `NBox?` over `IntArray`),
  a data class and a constructor with a default.
- `probes/Ctx.kt`: context parameters (stable in Kotlin 2.4: no `-X` flag), with a nullable receiver, a nullable context and an
  unsigned context. `probes/Clash.kt`: a class and its companion with one property name (kotlinc renames the field `w$1`).
  `probes/Clash2.kt`: two declarations of one JVM signature, which kotlinc refuses (no class file carries two facts for one member
  from source). `probes/Probe2.kt`: a nullable return (`inner`) returned by a non-null one through `!!` and through `as`, a nullable
  argument passed along, a field written from a nullable parameter.
- `tools/Shapes.java`: every member with its flags, its Kotlin null intrinsics and its null tests (`expected/shapes.txt`).
- `tools/Facts.java`: the facts as the library reads them in strict mode (kind, version, each function, constructor and property
  with its JVM signatures, the values in the library's order with their nullability, abbreviated and flexible types), matched to the
  class file's members by exact signature as KN2 says, with the arity of the descriptor against the fact's values
  (`expected/facts.txt`; `expected/facts-forged.txt` for the variants).
- `tools/Forge.java`: variants of `Probe1Kt`: a `d2` string replaced (two facts name `topNullable([I)I`), a method renamed (its fact
  names nothing), a second `kotlin.Metadata`, the annotation made invisible, eight versions. `tools/Invoke.java` runs them on the JVM
  (`expected/jvm.txt`). `tools/Strip.java` removes `outer`'s `checkNotNull` (the class a Java caller or an assembler writes).
- `tools/verdicts.py`: today's lifter and checker on the probes (`expected/verdicts.txt`), with the bodies of `topNullable`,
  `readW`, `copyThenTest`, `outer`, and round 2's `nullStore`, `clearV`, `clearThenUse`, `copyTestParam`, `condMove`, `usual`
  (and `outerCast` since M6-T1c). `tools/slots.py`: every true flag the lifter writes into the probes' documents (`expected/slots.txt`).

**Round 2 (the redesign, decision "M6-T1a-r1").** The same property, with KN4's state: a local bound `Ref(p)` holds the object at `p`
and a group's locals hold one reference (C3 extended), and a `null` meets a slot only where the slot is `nullable`, read by both of
the slot's sides. New files:
- `probes/Kn12.kt`, `probes/Mf1.kt`, `probes/Mf2.kt` (package `review2`): KN2's table on `Array<Int>`, `Array<Boolean>`,
  `Array<UInt>`, `Array<IntArray?>`, `Array<Box>`, `Array<PBox>`, `Array<Rec>`; value classes boxed (`PBox?` over `Int`, `RBox?` over
  `Rec?`) and unboxed (`PBox`, `RBox`, a receiver `Box`); `Int?`, `Unit`, `Unit?`, `Nothing`, a type parameter bounded by `IntArray?`
  or `Rec?`, `vararg`, a function type, `UIntArray?`; KN1's lists on default and explicit setters, `@get:JvmName`, a private property,
  `@JvmField`, top-level properties, an `object` with `@JvmStatic`, an enum, secondary and default constructors, an anonymous object,
  a local function, an `internal` member; a multi-file class (the facade `MF`, kind 4, and its parts, kind 5).
- `probes/Groups.kt` (kotlinc) and `probes/JGroups.java` (javac and ECJ): KN4's shapes: a store of `null` into a nullable field after
  the test of a local read from it (`nullStore`), the same through a callee (`clearV`, `clearThenUse`), the re-reads after them, the
  conditional move and the re-read after it, a re-read across a reading callee, the loops (the test before the allocation, the
  allocation in one arm, a conditional assignment after the allocation, two locals assigned together), a copy of a nullable
  parameter tested and the parameter used, a copy across a reassignment, a maybe-null argument to a writing callee, a part of a fresh
  object returned, a tested parameter's `alen` in an index; the record's usual callee and its caller.
- `tools/Facts.java` now applies KN1's lists (context parameters, the receiver, the value parameters or the setter's value; a non-empty
  `contextReceiverTypes` refuses the member; no field fact for a delegated property) and KN2's three guards and type table as the text
  writes them, and prints a `kn2` line per fact: `ok flags=[…]` with each flag at its position, or `NO FACT (<guard>: <why>)`.
- `tools/Run2.java`: the KN4 probes on the JVM (`expected/jvm2.txt`): the values the model must agree with.
- `tools/census2.py <repo root>`: the census of KN4 (g) over the goldens, by hand (not in `run.sh`, so that the set is not keyed on
  every golden): 124 rows; 99 by the architect's criterion (a test on every `NULL_ELEMENTS` line) in 12 files and 7 sets; 93 by a
  sharper one (only `NULL_ELEMENTS`, a test on every such line, no store of `null` into a row and no `return null` there) in the same
  12 files and 6 sets; 23 callers refused only through one of the 93 (`OwnCalleeAfterNpe` 4 and 2, `OwnCalleeRejected` 2 and 1,
  `review/M3-T3a/Closure` 6, `DeadCall` 4, `review/M3-T3b/Callees` 2, `OverloadScalar` 2).

Round 2's table (the record has the detail):

| # | What | Result |
|---|---|---|
| F1 (r2) | KN4 (d): a store of `null` (a `const null`, a `Null`, an `M` whose value is `null`) into a `nullable` field is not a write in the form: section 5's row keeps "effect: none" and no `write(q)`, and (a)'s event 2 is section 4's "the move and the copy". `F.nullStore` (`t := this.v; if (t != null) { v = null; return t[0] }`) is accepted with `t` bound `Ref((P(0), .v))` across the store; the emitter reads `t[0]` through the path, finds the `none` the store wrote, and `Java.iaload` throws where the JVM returns 41 (`jvm2.txt`). `F.clearV` is accepted with `writes` empty while the field changes; `F.clearThenUse` is the same through the summary (43). A claim false on a member; soundness | finding |
| F2 (r2) | KN2's table: `kotlin/Array<T>` to `[` and T's gives `[I`, `[Z`, `[I` for `Array<Int>`, `Array<Boolean>`, `Array<UInt>`, whose descriptors are `[Ljava/lang/Integer;`, `[Ljava/lang/Boolean;`, `[Lkotlin/UInt;` (a boxed element): the guard refuses `arrInt`, `arrBool`, `arrUInt` whole and `b: IntArray?` loses its flag. A claim false on a member; coverage | finding |
| F3 (r2) | KN2 and N8: "a member with a position of a value-class type gets no fact" is false where kotlinc boxes the value class: `pboxN(p: PBox?)` is `Lreview2/PBox;`, `rboxN(p: RBox?)` `Lreview2/RBox;`, `Array<Box>` `[Lreview2/Box;`; the class rule matches and the flag lands, rightly. Unboxed (`pbox` as `I`, `rbox` as `Lreview2/Rec;`, `nboxParam`, `boxParam`, `extOnBox` as `[I`) the table mismatches and the member gets no fact. A claim false on a member; the flag is right | finding |
| F4 (r2) | KN1's setter list: the library's `setterParameter` is absent for a default setter (`setV`, `setDv`, `setTop`, `setMfTop`, `Ob.setSp`, `Acc.stash`) and present for an explicit `set(v)` (`setDs`); as written the arity guard refuses every default setter, and the setter's value is the property's `returnType`. A claim false on a member; coverage | finding |
| census | the same 124 rows; 99 and the 12 files and 7 sets as the text says; 93 by the sharper criterion, 23 callers; `own-off-null-elements-maybe-null-use` is in the catalog | pass |
| P1-P9 (r2) | the loops (`prevTestFirst`, `condAlloc`, `twoLocals` taken and sound; `staleAssign` refused by the allocation rule) under kotlinc, javac and ECJ; `copyTestParam` (the clause on the group that holds `p` is what takes it, and it is sound), `aliasK`, `reassign`; the boundary (`passToWriter`, the conditional move and its re-read, `twiceAcrossCall`, the multi-file facade's `mfTwo` closed by the `return` rule); (c) against today's record and R11; `alenIdx`; E1 to E3 against `docs/naming.md`; KN1's order (`ctx`, `ctxN`, `ug`), context parameters on constructors refused by kotlinc, kind 5 parts, `@JvmStatic` in an `object`, mangled `internal` members, local functions, `@get:JvmName`; unmapped positions refuse nothing; no flag removes a refusal | pass |
| R2-N1 to R2-N9 | a nullable `kotlin/Int` in the table's words; type-parameter positions bounded by a nullable type (the harness); unsigned arrays; multi-file facades; static fields with facts; a slot-held group that loses its last local; the copy of an `M` into a value-class slot in E2; `$annotations` methods; `rbox` as P1's second instance | notes |

**Round 3 (the second redesign, decision "M6-T1a-r2"; `docs/reviews/M6-T1a.md`, "Step 0, round 3").** The property with the write
rule (a′): after every statement a usable binding and a held slot denote the location they denoted before it; KN2's placement reads
the mark and the descriptor only; KN1's values that may be absent have a meaning. No finding. New and changed files:
- `tools/Facts.java` is the architect's `docs/notes/m6-t1a-r2/Facts3.java` (the setter's value falls back to `returnType`, the two
  synthetic signatures get no fact, the third guard compares a position only against the descriptors the JVM allows for its type and
  places each flag by the descriptor), with one line for a class-level `contextReceiverTypes` (R3-N2). `expected/facts.txt` changes on
  44 `kn2` lines of `review` and `review2`, the architect's count; `getSp$annotations()V` is the one line from a fact to no fact.
- `probes/Kn2r3.kt` (package `review3`, 54 classes): the forms the compared sets might lack: a scalar, an unsigned type, `Unit`, a
  value class or an array returned by an override of `Number`, `Comparable`, `Serializable`, `Any` or a type parameter; generic
  instantiations at parameters and properties; constructors with a value-class or unsigned parameter; bounds, varargs, receivers,
  fields, `Nothing?`, a value class over `Int?`, `@JvmName` accessors, a data class, an enum, an `object`, every box.
- `probes/Groups.kt` gains `nullStoreJoin` (a store of `null` in one arm, a re-read after the join), `scalarStoreKeepsHold` (a scalar
  store through the tested local, then a re-read) and `storeBack` (the slot's object stored back): `expected/verdicts.txt`,
  `expected/jvm2.txt` (`tools/Run2.java`).

Round 3's table:

| # | What | Result |
|---|---|---|
| (a′) | the four ways against `docs/ir-spec.md` 3.3 (only a `store` and a `call` change the heap); a `Null` base is `⊥` at V-NN-1's check and an `M` base is refined by it; rule 4's shapes at a call, a constructor's, a `this(…)`, a cycle's, the JDK rows'; covering with an index local; the census's 17 calls (`KRejects.swap`: the getter's result is a fresh root) and 18 rows; moves of held roots and the allocation rule; `nullStoreJoin`, `scalarStoreKeepsHold`, `storeBack` | pass |
| KN2 | 54 classes, no member refused by the third guard; every override form in its set (a scalar boxed for `Number`, `Comparable`, `Serializable`, `Any`, `T`; `UInt` and a value class unboxed and mangled; `Unit` as `V` for `T`; `UInt?` and `Unit?` as their class); every flag on a box, a class, an array or the unsigned type's primitive; a misorder of uncompared positions costs coverage only | pass |
| KN1 | `self-model.txt` against the reader's reads: every absent value has a meaning; `KmClass`, `KmPackage` and `KmClass.contextReceiverTypes` are what the test would not read (the pinned kotlinc cannot write a class-level context receiver; an older one's is a hidden constructor parameter, refused by the arity) | pass, R3-N2 |
| r2 F1-F4 | `nullStore` and `clearThenUse` `AMBIGUOUS_PATH`, `clearV` taken with `writes` `[this]`; `arrInt`, `arrBool`, `arrUInt` facts; `pbox`, `rbox`, `nboxParam`, `boxParam`, `extOnBox` facts with the right flags; default setters' facts | answered |
| R3-N1 | a constructor with a value-class or unsigned parameter carries a `DefaultConstructorMarker` (a Kotlin caller passes `null`): the arity refuses the fact, the `IntArray?` beside it loses its flag; for N8 | note |
| R3-N2 to R3-N5 | the model test's containers; `T : UInt` erased to `I` with no `unsigned`; the value's binding read before `write(q)`; a slot held in one state only at a join | notes |

**The table.** The record has the detail; these are the lines.

| # | What | Result |
|---|---|---|
| F1 | KN4 as written: a `nullable` parameter or field is a maybe-null binding, unusable at every use, the `nullcmp` included (`docs/ownership.md` 4); `topNullable`, `bang`, `withLet`, `ext`, `readW`, every group-N row of the catalog, would be REJECT. The form needs the maybe-null state and its refinement; kotlinc's `dup; ifnull` tests one local and dereferences a copy (`verdicts.txt`), so a refinement of the tested local alone takes nothing, and one of every local with the same binding makes C3 false on `aliasK` | finding |
| F2 | The boundary of a maybe-null value: the caller's binding of a nullable call result (`outer` stripped: `t1 = call inner; return t1` would be accepted with a non-nullable return and return `null`), a maybe-null argument to a nullable parameter (`passAlong`), a store into a nullable field, the `returns` kind | finding |
| F3 | Context parameters: not among KN1's values; the descriptor and the library put them before the extension receiver (`ctx(Lreview/Ctx;[II)I`), against KN2's "an extension receiver first"; with KN1's list every such function has an arity mismatch and no fact | finding |
| P1 | The reviewer's question: `boxParam(b: Box)` is a plain `[I` with no entry check (a non-null value class over a nullable type delivers `null`): no flag, `nonnull(b)` as for Java; the `lateinit` getter is refused today; a platform-typed return is a flexible type whose lower bound is not marked nullable; a type parameter bounded by `Any?` is not marked nullable; `x as IntArray` is `checkNotNull(Object,String)`, refused today | pass |
| P2 | The match: mangled (`unsignedParam-qim9Vi0`, `boxParam-Q7OERjk`), `@JvmName`, `internal`; `@JvmOverloads` overloads and `$default` have no fact; `@JvmStatic`'s static copy in the outer class has none; a companion property's field is in the outer class and its fact names no member of the companion; enum, inner-class, `suspend` and value-class members have hidden parameters, caught by the arity rule; a delegated property's field is the delegate's; a typealias is read expanded | pass |
| P3 | Forgeries: two facts on one member and a fact naming none are visible to a KN2 reader; strict mode refuses versions below 1.1.0 and above 2.5.0 and reads 1.1.0 to 2.5.0; two annotations read as the first, an invisible one gives none; the JVM runs every variant unchanged | pass |
| N1-N9 | Notes for the text: what the reader does when strict mode refuses; two annotations; `@JvmSynthetic`; the delegate field; the validator's compiler condition for fields; `this`; `checkNotNull(Object,String)` (KI3); coverage of companions, overloads, `DefaultImpls`; the lifter's copy | notes |

**Text, round 1 (the reviewer's round on the text; `docs/reviews/M6-T1a.md`, "Text, round 1").** The property: `docs/ir-spec.md`
1, 2.6, 4, L29, 6a, V-FLAG-1 and V-CLS-1 and `docs/ownership.md` 2 to 10 say what decision "M6-T1a-r2" says and nothing more, with
R3-N1 to R3-N5 as inputs, and the inventory of 6.2 (rule 3 (c)) names every written part that the rules read. The set ran unchanged
on the branch (93 ok) and gains one check:
- `tools/inventory.py <repo root>` reads `expected/nullable-parts.txt` (one part per line: a path, a recorded selector, and the name
  to look for when it is not the file's stem) and `docs/ownership.md` from the `### 6.2` heading to the next `## ` heading, and
  passes a part when one line of the section holds both the name and the selector verbatim, as the section's own entries do
  (`` - `kotlin/ownership/OwnNullStoreRow.kt` — `clear([[I)V` ``). It prints each part as `named` or `MISSING`; `reads` declares
  `docs/ownership.md`. On the branch at `c7610acf` every one of the 22 parts is missing (F1): the test writer's
  `OwnNullFieldSetter.set([IZ)V` and `OwnNullReturn`'s two returns, whose headers the rules move while 6.2 calls them unchanged
  controls; `review/M4`'s `KRHold#<init>()V`, pinned `REJECT NULLABLE_FIELD@38` at the store of `null` into its `KRPt?` field, which
  5.0 admits once the field is flagged, and the `T?` parts of `KAccepts` and `KRejects`; `review/M4-T3a`'s `Wrap` (nullable
  value-class fields), `review/M3-T1a`'s and `review/M3-T1c`'s `T?` parameters, `review/M3-T4b`'s `sizeOrNeg`, `review/M3-T6`'s
  `deep` (a `return null` under a `T?` return); and `review/M5-T2a`'s pin of today's raw U+0085 in a checker detail, which the new
  sentence of section 7 changes. A repair in 6.2's own entry form passes the check (tried on a scratch copy of the text).

| # | What | Result |
|---|---|---|
| F1 (text r1) | 6.2's inventory omits parts on record whose verdicts, pins or models the rules move, and calls two moved parts unchanged controls: `tools/inventory.py`, 22 missing | finding |
| F2 (text r1) | M5-T11's text notes (`plan/M6-tasks.md`, M6-T1a, "It also takes") are neither in the diff nor mentioned; M5-T11 has no branch | finding (scope, wording only) |
| KN1-KN5, E1-E3 | every list, guard, table, binding, refinement, write, boundary row, validator rule and reason code of the design is in the text, and nothing more; the L29 row verified on the pinned stdlib (`checkNotNull(Object,String)` → `throwJavaNpe` → `java.lang.NullPointerException`); R3-N1 as the design (the arity refuses, nothing invented); R3-N2 to R3-N5 in the text; the 12 files and 7 sets of the census byte for byte; the four F-branch heads as named | pass |

**Text, round 2 (the repair `9c840cef`; `docs/reviews/M6-T1a.md`, "Text, round 2").** The round is limited to the repair: is 6.2's
inventory complete by its stated search (rerun as a stronger one), are the 84 additions right, is M5-T11's separation stated, the
five notes, nothing else changed. The set ran unchanged on the branch (94 ok) and `expected/nullable-parts.txt` gains two parts:
- `review/M5-F3a/expected/plant.tsv` pins the control table of `tools/F3aProbes.java` whole, today's verdicts of every probe, and
  the repair's search script never reads a `.tsv` (its suffix list is `.kt .java .asm .py .sh .txt .json`). Two of its rows are
  maybe-null uses that section 4's refinements admit, the very shapes the inventory calls admitted for `JGroups#condAlloc(I)I` and
  for M4-T1d's `p.G#bad(I)I`: `F3aOwn#useMaybeTested(I)I` (`t = null; if (n > 0) t = new int[n]; return t == null ? 0 : t.length`,
  `Null ⊔ Ref((A(s))) = M((A(s)))`, refined at the `nullcmp`) and `F3aOwn#useMaybe([IZ)I` (`t = c ? a : null; return t[0]`,
  `M((P(0)))` refined by the lifter's `check.nonnull`). Their `REJECT NULL_ELEMENTS` moves to ACCEPT, and the plant
  `own-off-null-elements-maybe-null-use` then changes nothing for them. On the branch at `9c840cef` both are `MISSING`: **93 ok,
  1 failed** (24 parts pinned). The other `.tsv` tables under `tests/fixtures` hold no pin the rules move (M5-F3b's plant table
  pins the lifter's constant rules only; the rest hold no NULL reason and no accepted method can hold a null store today).

| # | What | Result |
|---|---|---|
| F1 (text r2) | the repair's search excludes `.tsv`; `review/M5-F3a`'s pinned `useMaybeTested(I)I` and `useMaybe([IZ)I` move and are not in 6.2 | finding (false on members) |
| the stronger search | every `.kt` under `tests/fixtures/{kotlin,review,public,regression}` with a `T?` parameter, return or field (47 files); every tracked file under `tests/fixtures` holding `NULLABLE_FIELD` or `NULL_ELEMENTS` with no suffix filter (136 under review, the goldens by the round-1 census, two `.tsv`); the builder's Facts projection; the U+0085 and two-argument `checkNotNull` hits; each ledger row's selector found verbatim in 6.2 (113 of 113) | one gap (F1); the 84 additions spot-checked hold |

**Text, round 3 (the repair `206efe6e`; `docs/reviews/M6-T1a.md`, "Text, round 3"): approved, no finding.** The round is limited
to the repair: the search complete by its stated method, the M5-F3a entry, the census restated, 6.2's sentence, nothing else
changed. The set ran unchanged on the branch: **94 ok** (24 of 24 parts named). No fixture added. Round 2's row above says "136
under review": the count is 137 (`git grep` at `9c840cef` and at `206efe6e`), my miscount.

| # | What | Result |
|---|---|---|
| the search, rerun | the builder's script gives its committed output exactly (18,595 tracked, 887 matching, 250 records); my `git ls-files -z \| xargs -0 grep -l -a -E 'NULLABLE_FIELD\|NULL_ELEMENTS'` gives the same 545 files (137 under review); 161 new hits = 131 `.lean` (comment lines; 242 pairs all among the 250 records), 27 `.md`, 2 `.tsv`, 1 `.kts`, none lost | pass |
| beyond the expression | the 121 tracked sources holding `null` that the expression misses (`return null`, `c ? a : null`, `f(null)`): goldens hit through the IR's `"value":"null"`; the probes without goldens (M3-T1a `programs/Alias`, M3-T6 `Overflow`/`Recurse`, M5-T2c `PB`, M4-T15b hooks) move nothing | pass |
| the M5-F3a entry | both selectors, 4's refinements and E3, rows 59-60 to ACCEPT, rows 155-156 gone, 151-154 stay (5.1 rule 1, 6 `null-elements`, 5's return row), the 12 other controls keep their pins; 115 ledger rows, all in 6.2 | pass |
| N8 | rows 161-162 (`own-off-null-elements-store`'s `storeNull`/`storeNullLocal`, `ACCEPT w=`) become `ACCEPT w=m` by 6's "still calls `write(q)`"; 6.2 claims nothing of them and gives the table to M6-T1e's reviewer step | note (wording only) |
| N9 | 6.2's "null constant/store" is the expression's four spellings; "exact expression ... in `-round3.md`" is in the script and the output, linked from it | note (wording only) |

**M6-T1e reviewer step (2026-10-20).** `expected/verdicts.txt` takes the readings that M6-T1e implements (26 lines: KN4's refinements and the write rule, flagless), and eight named checks say the M6 reading instead of "today"; the readings that need a flag stay until M6-T1c.

**M6-T1c owner update (2026-10-21).** With the lifter's flags (KN1 to KN3, KN5), `expected/verdicts.txt` takes the readings that need a flag: 14 lines (`nullRet`, `inner` twice: ACCEPTED, a null at a nullable return; `outer` ACCEPTED with its `!!` and `NULL_ELEMENTS` stripped, an `M` at an unflagged return; `outerCast` lifted by L29's M6 row, N7, and ACCEPTED, its body pinned; `clearV`, `clearThenReread`, `condMove`, `condMoveThenRead`, `nullStoreJoin`, `nullStoreReread` ACCEPTED, `v` being `nullable`; `nullStore` `AMBIGUOUS_PATH` alone, KN4 (a′)), as `docs/reviews/M6-T1c.md`'s list predicted; `expected/slots.txt` pins the flags (each the reader's, `review/M6-T1c/expected/flags-k.tsv`; none in the Java documents), and the named checks that quoted the flagless readings say the flagged ones, each with the flag it reads.
