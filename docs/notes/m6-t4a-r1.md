# M6-T4a, the redesign after step 0's round 1: the evidence

Architect, 2026-10-13, on branch `M6-T4a` after the reviewer's round 1 (`docs/reviews/M6-T4a.md`, "Step 0, round 1"; the set
`tests/fixtures/review/M6-T4a/`, 201 checks). The redesign is `plan/M6-tasks.md`, "Task 4: the design"; the reasons are decision
"M6-T4a-r1". This note holds what the redesign rests on that the plan does not quote: one probe of the pinned compilers (section 1),
the reading of the promise that adds KS7 (section 2), and the redesign's verdict for every probe of the reviewer's set (section 3).

## 1. The constructors of a node, as the pinned compilers write them

**Why.** F1 showed that KS1 (c)'s one byte form refused kotlinc's nested node. The redesign takes the node constructors out of KS1
and gives L33 a class of constructors, *delegations* (KS2.5): the smallest class that holds every form on record. This probe adds
the forms that the reviewer's set does not build: a node constructor with a parameter that is not a property, an `init` block, a
default argument, a secondary constructor, javac's `this(x, 0L)` and a dead local.

**How.** `docs/notes/m6-t4a-r1/K.kt` and `J.java`, compiled by `Probe.java` with the CLI's own compilers and the fixture flags
(`achates.fixture.Compilers`: the pinned kotlinc, javac and ECJ), which prints for each class its version, flags, superclass,
`PermittedSubclasses`, fields and the code of every `<init>`. From the repository root, inside the agent image, about 6 CPU s (5.4 user s measured):
```
lib=frontend/cli/build/install/achates/lib; d=build/m6t4a-r1; mkdir -p $d/src && cp docs/notes/m6-t4a-r1/{K.kt,J.java} $d/src/
javac -nowarn -cp "$lib/*" -d $d/cls docs/notes/m6-t4a-r1/Probe.java
ACHATES_NO_REBUILD=1 java -XX:ActiveProcessorCount=1 -cp "$d/cls:$lib/*" Probe "$PWD/$d" > $d/probe.txt
```
The output is `docs/notes/m6-t4a-r1/probe.txt`. It ran once, on lane L2, on 2026-10-13; nothing touched the store.

**What it shows** (with the reviewer's `expected/probes.txt`, section 1):

| Form | Where | A delegation (KS2.5)? |
|---|---|---|
| `aload_0; invokespecial java/lang/Object.<init>()V; return` | every root's constructor on record, kotlinc's private `()V`, javac's and ECJ's | yes |
| `aload_0; aconst_null; invokespecial <super>.<init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V; return` | kotlinc's private `()V` of a nested node (`review/M`, `P4`): F1 | yes |
| `aload_0; invokespecial <own>.<init>()V; return` | kotlinc's synthetic marker constructor of every node (KD3's marker, its slot never loaded) | yes |
| `aload_0; iload_1; invokespecial <own>.<init>(I)V; return` | kotlinc's marker constructor of a node with a constructor parameter (`P1`, `P7`) | yes |
| `aload_0; aconst_null; invokespecial <own>.<init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V; return` | kotlinc's secondary constructor `constructor(s: Int) : this()` (`P7.<init>(I)V`) | yes |
| `aload_0; iconst_0; invokespecial <own>.<init>(I)V; return` | javac's and ECJ's `this(0)` (`review/SM`) | yes |
| `aload_0; iload_1; lconst_0; invokespecial <own>.<init>(IJ)V; return` | javac's and ECJ's `this(x, 0L)` (`J2`) | yes |
| `aload_0; invokespecial java/lang/Object.<init>()V; return` in `SC(int)`, whose parameter it never reads | javac, ECJ (`review/SC`) | yes |
| `…; ldc "x"; getstatic System.out; swap; invokevirtual println; return` | kotlinc's `init { println("x") }` (`P2`) | no: a call and a static read |
| `iload_2; iconst_1; iand; ifeq L0; iconst_4; istore_1; L0: aload_0; iload_1; aconst_null; invokespecial …; return` | kotlinc's synthetic constructor for a default argument of a node's constructor parameter (`P6`) | no: a branch and a store |
| `aload_0; invokespecial java/lang/Object.<init>()V; iconst_1; istore_1; return` | javac's `J3() { int k = 1; }` | no: a store. ECJ drops the dead local, so ECJ's `J3` is a delegation |
| a `putfield` of the node's own field | kotlinc's `sealed class P5(val y: Int)`, javac's `SF` | refused before: a node with an instance field is open (KS2.1) |

The leaves' constructors are lifted as code (L33, M4), so they need no class: kotlinc's leaf passes its own parameter, a constant
and `aconst_null` to the node's marker constructor (`P1a`, `P1b`, `P5a`, `P6a`, `P6b`, `P7a`).

**The class cannot be smaller.** Each of its elements is a form above: a constant of type `null` (kotlinc's marker), `int` (`SM`)
and `long` (`J2`); a load of a parameter (kotlinc's `P1` and `P7`, javac's `J2`); a call of a constructor of the node's own class
(the marker constructors, `this(…)`) and of its direct superclass. **It need not be larger** for anything on record but `P6` and
javac's `J3`, which it refuses: nothing that kotlinc, javac or ECJ writes for a sealed class's own constructor without a default
argument, an `init` block or a statement needs a branch, a store, a call of anything else or a field instruction, and each of those
can do what the model leaves out (a call, a throw, a loop).

## 2. Promise v2 has no row for a value of a node's type (KS7)

`docs/promise/same-behavior.md` section 2: "A JVM value and a model value are equal when the row of the JVM value's declared type
says so." Its rows are the primitive types, the unsigned and `T?` rows of M6, arrays, "object of a final class (M4)", "object of a
leaf class `C` (M4)" and exceptions. A sealed class is abstract: it is neither a final class nor a leaf class (`assumptions.md`
section 1: a leaf class has `kind` `class`, "neither final, abstract nor an interface"). So a parameter, a result or a field whose
declared type is a node has no row, the model is applied to no abstraction of it (`soundness.md` section 2, "applied to the
abstraction of the arguments at entry"), and an accepted method with one would have no claim. M6-plan's KS2 and the reviewer's
round 1 read the leaves' rows for it; the row of the *declared* type governs.

Promise v2 words M6's other constructs: the `nullable` and `unsigned` rows, `nonnull(p)`'s waiver, and `closed_world`'s case 3 ("a
match over a closed hierarchy"). Case 3 excludes the classes outside; it gives no equality. The value format agrees with the
reading: an abstract class is not codable (`docs/value-format.md` section 5), and "the value format writes no class", so two leaves
with equal fields (`review/B` and `review/D`, both with none) would compare equal (`soundness.md` section 7).

Hence KS7: until the person approves a v4 with the row, a node is a type of locals and stack entries only, and a leaf (a final
class) is a type everywhere, by v2's row for a final class. Section 3 gives the verdicts for both.

## 3. The redesign against every probe of the reviewer's set

"Before v4" is KS7's first form, which runs from the text on; "from v4" adds nodes at the boundary (M6-T4e). "JVM" is the pinned
outcome of `expected/probes.txt` on the set's inputs. A row agrees with the JVM when every method taken computes what the JVM does
on every input in A; a refusal always agrees. No row stands against the redesign. The codes are the text's.

### Hierarchies and loading (KS1)

| Probe | Redesign | Why | JVM |
|---|---|---|---|
| kotlinc `S` (`A`, `B`, `M`; `M`: `C`, `D`) | a tree | (a) to (e); `M`'s constructors are delegations (F1 closed by KS2.5, not by KS1) | the four leaves, nothing else (L1) |
| `One`, `Obj`, `V`, `W`, `Comp` | trees | as `S`; `Comp`'s static field and `<clinit>` are M5's (L38), and its companion is KD2's | |
| kotlinc `I`, javac and ECJ `R`, `R2`, `R3`, `R4`, `R5`, `R6`/`Mid6`, `RV` | refused: an interface is no node (F3) | an interface's places hold any class (L11, L13) | `call(Object) -> ok 0` |
| `Conc`, ASM `SConc` | refused, (a) | not abstract: `new Conc()` is an object of the root | `conc(Conc) -> 5` |
| `RL extends ArrayList` | refused, (b) (N1) | a root's superclass is `java/lang/Object` | |
| `SF`, kotlinc `P5` | the tree is closed; the node type and its leaves are open (KS2.1) | a node with an instance field | |
| `SC` (`SC(int)` ignores its parameter) | a tree; `SCA`'s constructor takes it (a delegation) | was refused by round 1's (c); the call changes nothing on the JVM either | |
| `SM` (`this(0)`) | a tree | delegations | |
| ASM `SE` (an empty list) | refused, (a) (F2) | HotSpot does not seal it | `XE` loads (L3) |
| ASM `S60`, `S52` (the attribute below 61) | the run stops before KS1: the reader's CF4 (`docs/ir-spec.md` 2.6) | HotSpot ignores the attribute there | unlisted subclasses load (L2) |
| ASM `SFin` (final, with the attribute) | refused, (a), and Link fails | | `ClassFormatError` (L4) |
| ASM `SSelf` (lists itself) | refused, (a) (concrete) and (c) (its superclass is `Object`, not itself) | | loads (L4c) |
| ASM `SU` (lists `UU`, which extends `Object`) | refused, (c) (N2) | | `UU` loads, `SU` is not its superclass (L10) |
| ASM `SQ`'s public `other/PQ` | taken by (c): Link(PQ) is linked | JVMS §5.3.5 as HotSpot applies it (N6) | loads (L6) |
| ASM `SQ2`'s package-private `other/PQ2` | refused, (c): Link(PQ2) is not linked | | `IncompatibleClassChangeError` (L6) |
| a listed leaf from a child loader; a second loader's tree | no analysed class: standing condition 1, one loader | | refused / a second tree (L7a, L7b) |
| a hidden class below a node | the JVM refuses it | | refused (L8) |
| a class of a listed name with other bytes, and its subclass | outside the analysed classes; before v4 unreachable (KS7: every object in a node's place is a leaf the activation names); from v4 `closed_world`'s case 3 as v4 words it | KS1's table, link 4 | load (L9) |
| a subclass of a final class | the JVM refuses it at every version | KS1's table, link 6 | refused (L5) |

### Kotlin functions (`kt/Seal4.kt`)

Every function below but `mk`, `mkC` and `up` takes a node as a parameter; `mk`, `mkC` and `up` return one. So **before v4 every one
of them is refused** (KS7: `UNSUPPORTED_TYPE` of the node's descriptor). The column gives the verdict from v4 on.

| Function | From v4 | Why | JVM |
|---|---|---|---|
| `withElse`, `ifIs`, `nul` | take | the test on the parameter, the narrowing on the true edge, no assignment between | `A -> x`, else the arm |
| `neg` | take | the true edge is the `ifne` jump | |
| `mid`, `midThenLeaf` | take | a test of the node `M`, then of the leaf `C` below it | `M -> 1`; `C -> y`, `D -> 2` |
| `nulAs` | refuse the cast | no test before the narrowing | `B -> ClassCastException` |
| `only` | take; KS4's arm unreachable in A and kept | the narrowing on the test's true edge | `Only -> v` |
| `two` | refuse (KS5) | `invokedynamic typeSwitch` | |
| `iface` | refuse | `I` is an interface (F3) | `Object -> 0` (L11) |
| `obj` | refuse | `Intrinsics.areEqual` on `O.INSTANCE` (KD2), and a static object (M5) | |
| `anyIs` | refuse | the operand's type is `Object`, no class of a tree (KS3.1) | |
| `asIs` | take | the test as a value | |
| `twoLocals` | take | `aload 0; astore 1` puts local 1 in local 0's class; the test on 1 proves the narrowing on 0 (N3) | `A -> x` |
| `storeBefore` | refuse | after `aload 1; astore 2`, local 2 has left local 3's class: the test on 3 proves nothing for 2 (N3) | `(A, B) -> ClassCastException` |
| `loopStore` | refuse | the back edge assigns local 2 (`new B` upcast); the join at the loop head intersects the fact away | `(A, 2) -> ClassCastException` |
| `orBypass` | refuse | the join of the two true edges holds `A` for local 0 on one and for local 1 on the other: the intersection is empty | `(B, A) -> ClassCastException` |
| `castElse`, `sibling` | refuse | the narrowing on the false edge; a test of `A`, a narrowing to `B` | `ClassCastException` |
| `handler` | refuse | `EXCEPTION_HANDLER`, before any reading of KS3 | |
| `viaBool` | refuse | the branch is on a local that holds the test's result, not on the test | |
| `plain` | refuse | no test | |
| `disp` | refuse | two selections (`V.f`, `VB.f`): `UNRESOLVED_DISPATCH` (KS6) | `1`, `2` |
| `dispOne` | take, `cha`, `closed_world` | one selection, `W.g` | `7`, `7` |
| `mk`, `mkC`, `up` | take | `checkcast S` of an `A` (and of a `C` to `M`): L36's upcast, KS2.3's injection | |
| `CompA()` (a constructor entry) | take, **before v4 too** | a leaf at the boundary; `Comp.<init>(Marker)V` is a delegation, no statement | `Comp.k.size -> 1` |

### Java methods (`java/Seal4j.java`, javac and ECJ)

| Method | Redesign | Why |
|---|---|---|
| `pat`, `patNeg`, `sw`, `cast`, `castElse`, `handler`, `dispV`, `diamond`, `diamondCast`, `enumIs`, `nsIs`, `extIs`, `l6` | refuse | their parameter is an interface (`R`, `R3` to `R6`, `RV`): F3. `sw` is `typeSwitch` too, `handler` `EXCEPTION_HANDLER` |
| `conc` | refuse | `Conc` is no node (a) |
| `alIs` | refuse | `RL` is no node (b) |
| `sfa` | refuse | `SF`'s type is open (a field) |
| `sma` | before v4 refuse (a node parameter); from v4 take | `SM` is a tree; the test of `SMA` |

### What the set does not yet build, for round 2

The set has no Java *class* root with a chain of tests (every javac and ECJ chain is on an interface), no method that is taken
before v4 with a test (a leaf parameter upcast in the method, then tested), and none of section 1's constructor forms. Round 2's
reviewer brings the set to the redesign; these are candidates, not verdicts.
