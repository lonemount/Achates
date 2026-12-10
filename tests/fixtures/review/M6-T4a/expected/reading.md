# The design's verdict for each probe (reviewer, rounds 2 and 3, by hand from KS1 to KS8 as redesigned, decisions "M6-T4a-r1" and "M6-T4a-r2")

"take" means the design lifts the method as the chain, "refuse" that one of its rules refuses it. The JVM column is the pinned
outcome of `expected/probes.txt` on the inputs tools/Seal4a.java runs. "Before v4" is KS7's first form (a node is a type of
locals and stack entries only; a parameter, a result or a field of a node's type is `UNSUPPORTED_TYPE`); "from v4" adds nodes
at the boundary (M6-P1, M6-T4e). The text (M6-T4a) names the codes; M6-T4b and M6-T4c's reviewer steps check their verdicts
against this table. Round 1's reading is in `git show 23ac9657:tests/fixtures/review/M6-T4a/expected/reading.md`. The second redesign (decision
"M6-T4a-r2") changed round 2's verdicts in three rows, each marked **r2** below: `JN`, `JM` and their nested constructors are taken
(the nest test), and `jn`, `jm` are taken before v4. "Leaf" reads as "variant" (N17). The round-3 tables are at the end.

## Hierarchies (KS1), and the links of its table

| Root | KS1 | Why |
|---|---|---|
| `S` (kotlinc: `A`, `B`, `M`; `M`: `C`, `D`) | a tree; `M` is a node | (a) to (e). `M`'s constructors are delegations (KS2.5), which KS1 no longer reads. **F5**: (b) and (d) are mutually recursive; only the greatest solution makes `M` a node |
| `One`, `Obj`, `V`, `W`, `Comp`, `P1` to `P7`, `PS`, `PD`, `KN` (kotlinc, one level) | trees | abstract, v65, listed leaves final. `Comp`'s static field and `<clinit>` are M5's; `P5` has a field: a tree whose type is open (KS2.1) |
| `I` (kotlinc interface); `R`, `R2` to `R6`/`Mid6`, `RV` (javac, ECJ) | refused: not a node (a), F3/KS8 | the verifier closes no interface's places (`L11`, `L13`) |
| `Conc` | refuse, (a) | a concrete root: `new Conc()` is an instance of the root (`conc(Conc) -> 5`; table link 2) |
| `RL extends ArrayList` | refuse, (b) | a root's superclass is `java/lang/Object` |
| `SF` | a tree; its type and `SFA`'s are open (KS2.1) | a node with an instance field |
| `SC` (`SC(int)` ignores its parameter) | a tree | `SCA`'s `super(1)` calls a delegation |
| `SM` (`this(0)`), `J2` (`this(x, 0L)`), `J3` (javac's dead local), `JN`, `JM` | trees | the constructors are KS2.5's, not KS1's: see the next table |
| `SR` (`SA`, `SB`), javac and ECJ | a tree | the Java class root the set lacked in round 1 |
| `EB` (an enum with constant bodies; javac and ECJ write `PermittedSubclasses` on it, JLS 8.9) | refuse, (b) | its superclass is `java/lang/Enum`; its cases are nestmates |
| ASM `SE` (an empty list) | refuse, (a) | HotSpot does not seal it (`L3`); link 3 |
| ASM `S60`, `S52` (the attribute below 61) | the run stops at CF4 before KS1 | HotSpot ignores the attribute (`L2`); link 3 |
| ASM `SFin` (final, with the attribute) | refuse, (a); Link fails | `ClassFormatError` (`L4`) |
| ASM `SConc`, `SSelf` | refuse, (a); `SSelf` also (c) | both load (`L4b`, `L4c`) |
| ASM `SU` (lists `UU`, which extends `Object`) | refuse, (c) | `UU` loads (`L10`); link 5 |
| ASM `SQ`'s public `other/PQ` | taken, (c): Link(PQ) is linked | JVMS §5.3.5 as HotSpot applies it (`L6`); link 3 |
| ASM `SQ2`'s package-private `other/PQ2` | refuse, (c): not linked | `IncompatibleClassChangeError` (`L6`) |
| ASM `SDup` (lists `ADup` twice) | refuse, (e) | both load (`L15`): the JVM does not check duplicates; the text should say "lists a class twice" |
| ASM `SW` whose listed `AW` has two instance fields named `x` | refuse: `AW` cannot be written, so `SW` cannot either (2.6, rule 4's propagation) and has no record | `AW` loads (`L16`); KS1 (a) should say "an object class" (N10) |
| a listed leaf from a child loader; a second loader's tree | no analysed class: standing condition 1 | `L7a`, `L7b`; link 4 |
| a hidden class below a node | the JVM refuses it | `L8`; link 3 |
| a class of a listed name with other bytes, and its subclass | outside the analysed classes; before v4 unreachable (KS7); from v4 `closed_world`'s case 3 as v4 words it | `L9`; link 4 |
| a subclass of a final class | the JVM refuses it at every version | `L5`; link 6 |
| an unlisted subclass at 61 | the JVM refuses it | `L1`; link 3 |

## Delegations (KS2.5), per constructor form on record

| Constructor | A delegation? | Why |
|---|---|---|
| every root's `aload_0; invokespecial Object.<init>()V; return` | yes | |
| kotlinc's private `()V` of a nested node (`M`, `P4`): `aload_0; aconst_null; invokespecial <super>.<init>(Marker)V; return` | yes | F1's form |
| kotlinc's synthetic `(Marker)V` of every node: `aload_0; invokespecial <own>.<init>()V; return` | yes | |
| kotlinc's `(ILMarker;)V` of `P1`, `P6`, `P7`: `aload_0; iload_1; invokespecial <own>.<init>(I)V` | yes | a load of its own parameter |
| kotlinc's `(Ljava/lang/String;LMarker;)V` of `PS`: `aload_0; aload_1; invokespecial <own>.<init>(String)V` | yes | no `checkNotNullParameter` in the synthetic constructor (measured) |
| kotlinc's `(DLMarker;)V` of `PD`: `aload_0; dload_1; …` | no: `dload` is not a push of KS2.5 | harmless: `PDa`'s own constructor pushes `dconst_1`, a type the IR lacks, so the leaf is refused first (N15) |
| kotlinc's `P7.<init>(I)V` (a secondary constructor): `aload_0; aconst_null; invokespecial <own>.<init>(Marker)V` | yes | |
| javac's and ECJ's `SM()`: `this(0)`; `J2(int)`: `this(x, 0L)` | yes | `iconst_0`; `iload_1; lconst_0` |
| javac's `J3()`: `…; iconst_1; istore_1; return` | no: a store | ECJ drops the dead local: ECJ's `J3()` is a delegation |
| kotlinc's `P2()`: `init { println("x") }` | no: a call and a static read | `new P2a()` prints `x` (measured) |
| kotlinc's `P6.<init>(IILMarker;)V` (a default argument): `iload_2; iconst_1; iand; ifeq; iconst_4; istore_1; …` | no: a branch and a store | `P6a`'s and `P6b`'s constructors call it |
| kotlinc's `P5(I)V`: a `putfield` | no: a field instruction | and `P5` is open |
| javac's and ECJ's private `JN()` called by the nestmates `JN$NA`, `JN$NB`; private `JM()` called by the nested node `JM$Mid` | **r2**: the body is a delegation and the call is a linked delegation call: `Nest(JN$NA, JN)` is yes (`n01`'s shape), `Nest(JM$Mid, JM)` is yes (`n14`'s), `JM$Leaf`'s call of the package-private `JM$Mid()` by L19 (c). Round 2 had F4 here | the JVM allows it through `NestHost`/`NestMembers` (`L14b`); without the nest it throws `IllegalAccessError` at the call (`L14a`), or inside the chain (`L14c`); a constructor the superclass lacks throws `NoSuchMethodError` there (`L14d`) |
| ASM `L14e`: a protected root constructor called by a public listed leaf in another package | the body is a delegation; the call is not linked by L19's form (the owner is not in the caller's package) | the JVM allows it (a subclass); no compiler writes it in the unnamed module (JLS 8.1.6; Kotlin: the same package) |

## Kotlin functions (`kt/Seal4.kt`)

Every function of round 1 but `mk`, `mkC` and `up` takes a node as a parameter, and those three return one: **before v4 every one of
them is refused** (`UNSUPPORTED_TYPE` of the node's descriptor). The "from v4" column is their verdict then. The round-2 functions
hold a node in a local only, and are judged before v4.

| Function | Verdict | Why | JVM |
|---|---|---|---|
| `withElse`, `ifIs`, `nul` | from v4: take | the test on the parameter, the narrowing on the true edge, no assignment between | `A -> x`, else the arm |
| `neg` | from v4: take | the true edge is the `ifne` jump | `A -> x`, else `-1` |
| `mid`, `midThenLeaf` | from v4: take | a test of the node `M`, then of the leaf `C` below it | `M -> 1`; `C -> y`, `D -> 2` |
| `nulAs` | from v4: refuse the cast | no test before the narrowing | `B -> ClassCastException`, `null -> -3` |
| `only` | from v4: take; KS4's arm kept, unreachable in A | the narrowing on the test's true edge | `Only -> v` |
| `two` | refuse (KS5) | `invokedynamic typeSwitch` | `1, 2, 3, 3` |
| `iface` | refuse (KS8) | `I` is an interface | `Object -> 0` (`L11`) |
| `obj` | refuse | `Intrinsics.areEqual` on `O.INSTANCE` (KD2), a static object (M5) | |
| `anyIs` | refuse | the operand's type is `Object`, no class of a tree (KS3.1) | |
| `asIs` | from v4: take | the test as a value | `true`/`false` |
| `twoLocals` | from v4: take | `aload 0; astore 1` puts local 1 in local 0's class; the test on 1 proves the narrowing on 0 | `A -> x` |
| `storeBefore` | from v4: refuse | after `aload 1; astore 2`, local 2 has left local 3's class: the test on 3 proves nothing for 2 | `(A, B) -> ClassCastException` |
| `loopStore` | from v4: refuse | the back edge assigns the tested local (`new B` upcast); the join at the loop head intersects the fact away | `(A, 2) -> ClassCastException` |
| `orBypass` | from v4: refuse | the join of the two true edges holds `A` for local 0 on one and for local 1 on the other: the intersection is empty | `(B, A) -> ClassCastException` |
| `castElse`, `sibling` | from v4: refuse | the narrowing on the false edge; a test of `A`, a narrowing to `B` | `ClassCastException` |
| `handler` | refuse | `EXCEPTION_HANDLER`, before any reading of KS3 | `B -> ClassCastException` |
| `viaBool` | from v4: refuse | the branch is on a local that holds the test's result, not on the test | `A -> x` |
| `plain` | from v4: refuse | no test | `B -> ClassCastException` |
| `disp` | refuse | two selections (`V.f`, `VB.f`): `UNRESOLVED_DISPATCH` (KS6) | `1`, `2` |
| `dispOne` | from v4: take, `cha`, `closed_world` | one selection, `W.g`; before v4 `W.g` itself is refused for its `this` | `7`, `7` |
| `mk`, `mkC`, `up`, `retNode` | from v4: take | a result of a node's type; `checkcast S` of an `A` is L36's upcast, KS2.3's injection | |
| `CompA()` (a constructor entry) | take, before v4 too | a leaf at the boundary; `Comp.<init>(Marker)V` is a delegation, no statement | `Comp.k.size -> 1` |
| `joinTest`, `midJoin`, `kn` | **before v4: take** | `val s: S = if (c) A(x) else B()`: the join of two leaves is the node (L30, the stack variable of L15 typed by the frame); the test on local 2, the narrowing on the true edge | `(true, 5) -> 5`, `(false, 5) -> -1` |
| `upTest` | before v4: take | kotlinc folds the test (a smart cast on a parameter of type `A`): `checkcast S; astore 1; aload 1; checkcast A`, both L36's (N13) | `A -> 5` |
| `chain3` | before v4: take | `s`, `t`, `u` are one class of locals (two copies); the test on `u` proves the narrowing of `s` | `(true, 5) -> 5` |
| `reCopy` | before v4: take | `t` leaves `s`'s class at `t = B()` and rejoins it at `t = s`, after the test: the class holds `A` | `(true, 5) -> 5` |
| `loopNoKill` | before v4: take | the loop head joins the true edge and the back edge, both with `A` for local 3: the fact survives (N12) | `(true, 5, 2) -> 10` |
| `testInLoop` | before v4: take | the test and the narrowing are in one iteration; `t = B()` kills after the use | `(true, 5, 2) -> 5` |
| `reuse` | before v4: refuse | slot 4 holds `a` (a copy of `s`, with `A`) and then `b` (a copy of `u`, with nothing): `assign(l4, load l3)` takes it out of `s`'s class; the narrowing of `b` is unproved | `(true, 0) -> ClassCastException` |
| `onlyLocal` | before v4: take, with no test | kotlinc (K2) folds the exhaustive `when` on a local whose initializer is the leaf: `checkcast One; astore; aload; checkcast Only` (N19) | `9 -> 9` |
| `callInherited` | before v4: refuse, `UNKNOWN_EXTERNAL` | L34 selects `W.g`, whose `this` is a node: refused before v4 (N21); from v4 `exact` on the final receiver | `7` |
| `fieldIs` | refuse | `H` has a field of a node's type (open before v4); from v4 the test's operand is a call result (`H.getS()` twice), no local: no fact (N14) | `H(A) -> 5`, `H(B) -> 0` |
| `new P1a(4)` … `new KN$NB()` | the leaves' constructors are lifted; the delegation they call is no statement; `P2a`'s, `P6a`'s and `P6b`'s callee is no delegation: `UNKNOWN_EXTERNAL` | | all construct |

## Java methods (javac and ECJ write the same chains; ECJ's `handler` pops the exception, `sw`'s switch kind differs)

| Method | Verdict | Why | JVM |
|---|---|---|---|
| `pat`, `patNeg`, `sw`, `cast`, `castElse`, `handler`, `dispV`, `diamond`, `diamondCast`, `enumIs`, `nsIs`, `extIs`, `l6` | refuse | the parameter is an interface (F3/KS8); `sw` is `typeSwitch` too, `handler` `EXCEPTION_HANDLER` | |
| `conc` | refuse | `Conc` is no node, (a) | `Leaf -> 1`, `Conc -> 5` |
| `alIs` | refuse | `RL` is no node, (b) | |
| `sfa` | refuse | `SF`'s type is open | |
| `sma` | before v4: refuse (a node parameter); from v4: take | the test of `SMA` | |
| `mkP`, `mkConc` | refuse | an interface result; a concrete root | |
| `jpat`, `jand` | **before v4: take** | `SR r = c ? new SA(x) : new SB()`: the join is the node; the binding is `instanceof SA; ifeq; aload; checkcast SA; astore`, the narrowing on the true edge; `jand`'s second test reads the binding | `(true, 5) -> 5`, `(false, 5) -> 0` |
| `jsw` | refuse (KS5) | `typeSwitch`, `Objects.requireNonNull`, `MatchException` | |
| `jcast` | before v4: refuse the cast | no test | `(false, 5) -> ClassCastException` |
| `jreuse` | before v4: refuse | as Kotlin's `reuse`: slot 4 is `a` then `b` | `(true, 0) -> ClassCastException` |
| `jn` | **r2**: before v4: take. The constructors are taken (the nest test), the join of `JN$NA` and `JN$NB` is `JN` (L30), the test on local 2, the narrowing on the true edge | javac's nested form | `(true, 5) -> 5` |
| `jm` | **r2**: before v4: take. `new JM$Leaf()` is lifted, its chain dropped; the test of `JM$Leaf` on a local of type `JM$Leaf` | | `1` |
| `eb` | refuse | `EB` is no node ((b): `java/lang/Enum`); `getstatic EB.X` is outside D2's types | `1`, `2` |
| `new J2a()`, `new J3a()` | taken (javac's `J3()` is no delegation: ECJ's is) | | construct |

## ASM tests of KS3.3's edges (`L17`, on kotlinc's `S`, version-49 class files)

| Probe | Verdict | Why | JVM |
|---|---|---|---|
| `T17a`: `instanceof A; ifge L; …; L: checkcast A` | refuse | `ifge` jumps on 0 and on 1: no edge is "where the test is true" (N11) | `A -> 5`, `B -> ClassCastException` |
| `T17b`: `instanceof A; ifeq L; L: checkcast A` | refuse | both edges enter one block: the join intersects the fact away | `B -> ClassCastException` |
| `T17c`: `dup; instanceof A; ifeq L; checkcast A; … L: pop` | take | the copy on the stack is L15's `s0`, assigned `load 0`, so it is in local 0's class; the fact `A` on the fall-through proves the narrowing | `A -> 5`, `B -> -1` |
| `T17d`: `instanceof A; ifne L; checkcast A; … L:` | refuse | the jump edge is the true one; the narrowing is on the fall-through | `A -> -1`, `B -> ClassCastException` |

# Round 3 (the second redesign, decision "M6-T4a-r2"): F4's class, F5's class, the edges, KS4's sentence

## The nest test (KS2.5's `Nest(C, D)`), section 3c of `expected/probes.txt`

Each case plants a root `R` with a private `()V`, a variant `L`, and the nest the case names (the note's `n01` to `n20` as
`docs/notes/m6-t4a-r2/Nest.java` plants them, and `n21` to `n28` of this round). "run" is `new L()`; "nest" is the design's
`Nest(X, Y)` for every private `<init>` of the chain, asked in a loader that has not run the call; "linked" asks after the
variant is linked and initialized, and "dfirst" asks Y's host before X's (the pin prints them only where they differ from "nest":
nowhere). The design takes the call where `Nest` is yes and refuses it where `Nest` is no, so its verdict is the "nest" column,
and the JVM's is "run": on all 28 they agree.

| Case | `Nest` | JVM | What it tests |
|---|---|---|---|
| `n01`, `n06`, `n11`, `n12`, `n13`, `n14`, `n19`, `n21`, `n22`, `n27` | yes | ok | the root as host (`JN`), an outer class (`Outer`), an interface host, a duplicate member entry, the variant as host, the chain through a package-private node (`JM`), a private node called by the variant, a package-private host, three private levels under one host (`JD`), a final host at version 55 |
| `n02` to `n05`, `n07` to `n10`, `n15` to `n18`, `n20`, `n23`, `n24`, `n26`, `n28` | no | `IllegalAccessError` | no attributes, one side only, a host that lists another class, a host not found, a variant at 52, a host in another package, the root not listed, a host with both attributes (it does not load), an array host, a self host, a host at 54, `java/lang/Object` as host, a host that extends itself, the root naming nobody, a member named in another package |
| `n25` (the root names itself as host and lists the variant) | the root does not load: `ClassFormatError`, "Conflicting NestHost and NestMembers" | the same | KS1 (c): Link fails, no tree; the design's `Nest` is never asked |

## F4's class on the compilers' forms, and the delegation plants (sections 1, 2, 3d)

| Probe | Verdict | Why | JVM |
|---|---|---|---|
| kotlinc `SPriv` (a private primary constructor, nested variants) | taken: the variants call the public synthetic `(Marker)V`, which calls the private `()V` of its own class (L19 (c)) | kotlinc writes no `NestHost` and no `NestMembers` on any class of the set: its nested classes go through synthetic constructors, never through a nest | construct; `spriv -> 5, -1` |
| kotlinc `SProt` (an explicit protected constructor with a parameter) | taken: `SProt$X()` pushes `iconst_1; aconst_null` and calls the public synthetic `(ILMarker;)V`, a delegation (`aload_0; iload_1; invokespecial <own>.<init>(I)V`) | | construct |
| kotlinc `S3` (three levels: `S3`, `M3`, `M4`; variants `L2`, `L3`, `L4`) | a tree of three nodes; every constructor a delegation of the marker form | F5's class: the tree from the root holds `M3` through `S3`'s list and `M4` through `M3`'s | `deep(true, 5) -> 5`, `(false, 5) -> 0` |
| kotlinc `SD` (`data class SDA` as a variant) | a tree; `SDA`'s constructor as `A`'s; its `equals`, `copy$default`, `toString` are M6-T3a's and M4's (a `typeSwitch`-free `instanceof` in `equals`) | | `sd -> 5, -1` |
| javac and ECJ `Outer` (a sealed class nested in a class outside it; `NestHost` `Outer` on all three) | taken: `Nest(Outer$S$A, Outer$S)` is yes through `Outer` (`n06`'s shape) when `Outer` is in World | r2, section 1 | `f(true, 5) -> 5`, `(false, 5) -> -1` |
| javac and ECJ `JD` (three levels, every constructor private, `JD` hosts `M2` and `L3`) | taken: `Nest(L3, M2)` and `Nest(M2, JD)` are both yes (`n22`'s shape); `JD.jd`: a test of the node `M2` on a local of type `L3` (a variant), taken before v4 | | `jd -> 2, 1` |
| ASM `L18`: a node's `()V` is `aload_0; ldc <CONSTANT_Dynamic c:I>; invokespecial <own>.<init>(I)V; return` | refused: the push is no constant of section 6's table (`ldc` of a `CONSTANT_Integer` by the raw pool tag); the text must bind KS2.5's pushes to that table, since "ldc of an int" also reads as this instruction (N22) | the bootstrap method runs at the push | `BootstrapMethodError` at `new NL18()` |
| ASM `L20`: the variant's constructor names its grandparent's `<init>` | refused by KS1 (c): Link(`NL20`) is not linked (JVMS §4.10.1.9) | D2, D11 | `VerifyError` "Bad <init> method call" |
| ASM `L21`: a node's `()V` calls its own `()V` on `this` | refused by D9: the chain reaches `Object.<init>()V` with no constructor twice | the verifier takes the current class | `StackOverflowError` |
| ASM `L22`: a `strict varargs synthetic` delegation `([I)V`, called with `aconst_null` | taken: the flags load (D6), `aconst_null` is a push, the parameter is never read | | construct |

## The edges of a test (KS3.3, N11), section 3e: version-49 class files on kotlinc's `S`

| Probe | Verdict | Why | JVM |
|---|---|---|---|
| `T17e`: `ifgt L; L: cast` | take | `gt` against 0 holds for 1 alone on T's edge | `A -> 5`, `B -> -1` |
| `T17f`: `ifle L; cast on the fall-through` | take | `le` holds for 0 alone on T, so F's edge is 1 alone | `A -> 5`, `B -> -1` |
| `T17g`: `iflt L; cast on the fall-through` | refuse | `lt` holds for neither value on T; F's edge is 0 and 1 | `B -> ClassCastException` |
| `T17h`: `iconst_1; if_icmpeq L; L: cast` | take | the constant 1: `eq` on T is 1 alone | `A -> 5`, `B -> -1` |
| `T17i`: `iconst_1; if_icmpne L; cast on the fall-through` | take | F's edge of `ne` against 1 is 1 alone | `A -> 5`, `B -> -1` |
| `T17j`: `iconst_2; if_icmplt L; L: cast` | refuse | `lt` against 2 holds for 0 and 1 | `B -> ClassCastException` |
| `T17k`: `iconst_1; swap; if_icmpeq L; L: cast` | take | the constant first: `cmp(eq, const 1, test)` is the same condition | `A -> 5`, `B -> -1` |
| `T17l`: `ifeq L; aload 1; astore 0; cast local 0` | refuse | `assign(l0, load l1)` puts local 0 into local 1's class, which has no fact | `(A, B) -> ClassCastException` |
| `T17m`: `aload 1; astore 0`, then the test and the cast on local 0 | take | the copy is before the test; the fact is on local 0's class | `(B, A) -> 5`, `(A, B) -> -1` |
| `T17n`: `tableswitch` on the test, `1 -> cast` | refuse (coverage) | only a `branch c T F` proves a fact; no compiler writes a switch on an `instanceof` | `A -> 5`, `B -> -1` |
| `T17o`: the test, then `invokestatic mid(S)` on local 0, then the cast | take | a call assigns no local | `A -> 5`, `B -> -1` |
| `T17p`: `istore 1; iload 1; ifeq L` (the result stored and reloaded) | refuse (coverage) | the branch is on `load 1`, not on the test (`viaBool`) | `A -> 5`, `B -> -1` |
| `T17q`: `aload 0; instanceof A; aload 0; astore 1; ifeq L; cast local 1` | take | the entry `test(load 0, A)` reads local 0, not local 1, so L3 stores nothing; `assign(l1, load l0)` puts local 1 into local 0's class before the branch, and F's edge proves `A` for that class | `A -> 5`, `B -> -1` |

## KS4's sentence against every throwable of the pinned standard library (section 4b)

15 classes of `kotlin-stdlib-2.4.20.jar` have `java.lang.Throwable` among their superclasses. The sentence models a class whose
binary name meets 2.6's rule, whose chain reaches a predefined class through classes of the library, whose constructors of
L35's two descriptors have L35's trivial code, and whose chain is clean.

| Class | KS4 | Why |
|---|---|---|
| `kotlin.NoWhenBranchMatchedException`, `kotlin.KotlinNothingValueException`, `kotlin.UninitializedPropertyAccessException` | modeled | `extends RuntimeException`; `()V` and `(String)V` trivial; `(String, Throwable)V` and `(Throwable)V` never modeled (L35 refuses their call); no `fillInStackTrace`, no `<clinit>` |
| `kotlin.KotlinNullPointerException` | modeled | `extends NullPointerException` (predefined); two trivial constructors |
| `kotlin.io.ReadAfterEOFException` | modeled | `extends RuntimeException`; declares `(String)V` only, trivial |
| `kotlin.NotImplementedError`, `kotlin.jvm.KotlinReflectionNotSupportedError` | not modeled | the chain reaches `java.lang.Error`, neither predefined nor of the library (2.6: no `Error` is modeled); `TODO()` stays refused |
| `kotlin.TypeCastException` | not modeled | `extends ClassCastException`, not predefined |
| `kotlin.io.FileSystemException` and its three subclasses, `kotlin.io.TerminateException`, `kotlin.io.path.IllegalFileNameException` | not modeled | the chain reaches `java.io.IOException` or `java.nio.file.FileSystemException`; the constructors take a `File` or a `Path` |
| `kotlin.time.InstantFormatException` | not modeled | `(String)V` is not trivial (a `checkNotNullParameter` before the super call) |

No class of the library declares `fillInStackTrace` or a `<clinit>`, and every trivial constructor's super call is declared and
accessible (L35 clean (b)). So the sentence models the five whose `new` the JVM completes with nothing but the exception's own
state, and no other: no finding. The text must also say where L35's Link(E) finds `E`'s bytes for such a class (the pinned
library, not the class path of the run: N24).

## The validator's shape check (KS1, F5's class): documents, not programs

The design's four bullets for the validator ("a marked record whose `super` is `java/lang/Object` is a root; every other marked
record is named by the list of its `super`, which is marked; each listed class has a record whose `super` is its lister, and
that is final or marked; no list names a class twice") and its conclusion "so every marked record is reached from a root, and
every marking that passes is the shape of a union of closed trees". Three documents pass the four bullets and are no union of
closed trees (**F6**); none is one the lifter writes, since the Words define a node through a root:

| Document | What passes | Why it is no closed tree |
|---|---|---|
| `ir/cycle.json` with both records marked as nodes, each listing the other (`p.A$Base`'s `super` is `p.A$Sub`, `p.A$Sub`'s is `p.A$Base`) | neither is a root; each is named by its `super`'s list, and its `super` is marked; each listed class's `super` is its lister; no duplicates. The validator admits the cycle today (`run.sh` pins `validate-ir`: valid) | no root: the chain of `super` members never reaches `java/lang/Object` |
| a marked record whose `super` is `java/lang/Object` and whose list is empty | a root with nothing below it | a candidate has at least one entry (KS1 (a)); the inductive has no case |
| a marked record of kind `final` (or `interface`, or `class`) listed by a marked root | "final or marked as a node" admits both; nothing reads `kind` | a node is abstract and not an interface (the Words); a final node is a variant and a node at once, so its row is undefined |

The repair is three bullets: a marked record has kind `abstract`; its list has at least one entry, and each listed class's
record is of kind `final` exactly when it is not marked; and the chain of `super` members from every marked record reaches a
root through marked records (no cycle).

## Round 4: the third redesign's rule on marked records (decision "M6-T4a-r3", F6's class), `tools/Trees4.java`

The third redesign states the validator's rule as KS1's definition read on records (a candidate record, the tree of a root, a closed
tree, the nodes), checked as six conditions V1 to V6 on each marked record, and claims the six are the rule. `tools/Trees4.java` reads
the rule's four bullets as the plan words them (**P**), the note's wording of (c) (**N**: per entry, as KS1 (c) reads class files), and
the six checks (**V**), from the texts and not from the architect's probe; `expected/trees.txt` pins the result. The round-3 documents
and the note's plants, each as the six read them:

| Document | V | Why |
|---|---|---|
| `ir/cycle.json` as it is (no mark) | valid (`run.sh` pins `validate-ir`) | no candidate record, so no tree; M4's rules read the cycle as before (`K6`) |
| `ir/cycle.json`, both records marked, each listing the other | V1, V6 | `p.A$Base` is of kind `class`; neither chain reaches a root (`F6a`) |
| the same, both abstract | V6 | no root (`F6a'`) |
| a marked root with an empty list | V2 | `F6b` |
| a marked `final`, `class` or `interface` record listed by a marked root | V1 | `F6c`, `F6c'`, `F6c''` |
| `T1` to `T16` of `docs/notes/m6-t4a-r3.md`, section 1 | as the note's table says, each | the sweep agrees with the note on every one it reruns (`T9` is `F7d` below, `T13` reads as `T12`: a `super` without a record) |
| `K1` to `K6` of the note, and `K7` (an unmarked abstract class with final subclasses), `K8` (an unlisted class below a node beside a class below a variant) | valid | no candidate record is marked wrongly; `K4`, `K5`, `K8`'s `X` and `Y` are no variants (their records are listed by no marked record) and their types are `UNSUPPORTED_TYPE` by M4's rule |

**F7.** The plan's record-reading of (c) says "every name of it *but the root* has a record whose `super` is the candidate record that
lists it". KS1 (c) on class files, the note's section 1 and V3 read (c) on every entry of every candidate's list, the root's entries
included. The three differ on a root that a list of its own tree names:

| Document | P (the plan's bullets) | V | N (the note), KS1 (c) on class files |
|---|---|---|---|
| `F7a` a root that lists itself (the note's `T15`; `L4c` loads it) | closed tree, nodes = marked: **holds** | V3 | fails |
| `F7b` a root listed by its child | holds | V3 | fails |
| `F7c` the root listed by its child, beside two variants | holds | V3 | fails |
| `F7d` two candidate records of one tree list one class (`T9`) | holds when "the candidate record that lists it" is read as "some lister"; fails when as "every lister" | V3 | fails |

The sweep: on all 431,649 documents of two names (four kinds, lists of up to three) and all 36,264,691 of three names (three kinds,
lists of up to two), and on 1,500,000 random documents of four and six names, **N agrees with V on every document**, and P disagrees
with V on 45, 1,453, 2,119 and 484 of them, every one a root named by a list of its own tree, where P admits and V3 refuses. So the
six checks are KS1's definition read per entry; the sentence that the plan gives as the rule is not, on these documents. The repair is
the note's wording in the plan: "every entry of the list of a candidate record of the tree names a record whose `super` is that
candidate record".

## Round 4: `kt/Seal4r4.kt` (section 5 of `expected/probes.txt`)

An `object` case is a final class with a private constructor, a static `INSTANCE` and a `<clinit>` that makes it; kotlinc lists it
in `PermittedSubclasses`, so by KS1 it is a variant, and by KS2.1 a type (no instance field). Its test by `is` is a plain
`instanceof`:

| Function | Verdict | Why | JVM |
|---|---|---|---|
| `isObj`, `whenIsObj`, `notObj` | from v4: **take** | `aload 0; instanceof O4; ifeq` (or `ifne`): KS3.1's test on a class of the tree, no narrowing, no `INSTANCE` read. "What the form refuses" says `object` cases are refused at their test; this test is taken (the sentence names the equality form) | `O4 -> 1`, `A4 -> 2` (`notObj` the other way) |
| `whenEqObj`, `whenObjA` | refuse | `getstatic O4.INSTANCE; Intrinsics.areEqual` (the sentence's identity form; a static read) | `1`/`2`, `1`/`2` |
| `isObjLocal` | before v4: take | a local of type `S4` from an `A4` (the `checkcast S4` is an upcast, L36: no statement); the test `is O4` on an operand whose analysis type is `A4`, a class of the same tree: taken, always false | `2`, `2` |

The field types of a variant (KS2.2's "the open variants are those with a field of type `double`, of a platform class, or of a node's
type", against `docs/ownership.md` section 3): `F4`'s `f:F` (a `float`) and `Own4`'s `o:Lreview/Open4;` (an analysed abstract class)
make their variants open and are not in the list; `Str4`'s `String` and `Ifc4`'s `Runnable` are platform classes, in the list; `Arr4`'s
`[I` is a primitive array, an owned class, a type. KS2.1's rule decides each, so no verdict changes; the list is not exhaustive.

## Round 5: the fourth redesign's one statement of the rule (decision "M6-T4a-r4", F7's class), `tools/Trees5.java`

W reads the table's right column and the rule under it clause by clause (a candidate record; the tree of one whose `super` is
`java.lang.Object`; (c) for every entry of every candidate record's list, the root's own included; (d); (e) over every list of the
tree; the nodes of a closed tree are its candidate records; the marked records are exactly the nodes). Against V1 to V6 and round 4's
per-entry reading N:

| Documents | Count | W against V | W against N |
|---|---|---|---|
| forests of 8 names that V admits, each judged as built and after 1 to 3 mutations | 400,000 | 0 | 0 |
| forests of 12 names, the same | 400,000 | 0 | 0 |
| random documents of 8 names, lists of up to 5 | 150,000 | 0 | 0 |
| random documents of 12 names, lists of up to 5 | 150,000 | 0 | 0 |
| 8 plants | | as V on all 8 | as V |

The plants: a chain of 9 nodes and a variant (valid); the same with the deepest node listing the root (V3); a root that lists the
other root (V3); a node that lists another tree's variant (V3); a root of 11 variants (valid); a cycle of 5 marked records below a
node (V3, V6); a marked interface record beside a closed tree (V1); a class record below a variant (valid: outside every tree).

## Round 5: `kt/Seal4r5.kt` (section 6 of `expected/probes.txt`)

| Function | Shape | Verdict | JVM on `O5`, `D5`, `A5` |
|---|---|---|---|
| `idObj`, `notIdObj`, `idObjLocal` | `getstatic O5.INSTANCE; if_acmpne` (`if_acmpeq`) | refuse: the static read (the static rule, `UNSUPPORTED_TYPE` on the field's class type, as for a static of a final class with `super` `Object`) and `IDENTITY` (an `if_acmp` of two objects) | `1`/`2`/`2` |
| `eqObj`, `eqObjRev`, `whenObj`, `whenObjLocal`, `instA` | `getstatic O5.INSTANCE; Intrinsics.areEqual` | refuse: the static read and `UNKNOWN_EXTERNAL` (the sentence's equality form) | `1`/`2`/`2`; `instA(A5)` `false` |
| `eqMeth` | `getstatic O5.INSTANCE; invokevirtual S5.equals` | refuse: the static read and the call | `1`/`2`/`2` |
| `whenDataObj` | `getstatic D5.INSTANCE; Intrinsics.areEqual` (a `data object` has its own `equals`: identity, then `instanceof D5`) | refuse, as the equality form | `2`/`1`/`2` |
| `whenIsObj`, `isDataObj`, `isObjLocal` | `instanceof O5` (`D5`); `ifeq` | KS3.1's test (from v4 on the parameter; before v4 on the local) | `1`/`2`/`2`; `2`/`1`/`2`; `isObjLocal(false, A5)` `2` |
| `whenIsObjIsA` | `invokedynamic typeSwitch; tableswitch`, then `new NoWhenBranchMatchedException` | refuse (KS5: `INVOKEDYNAMIC`) | `1`/`3`/`2` |
| `instO` | `getstatic O5.INSTANCE; astore; invokevirtual hashCode` | refuse: the static read and `IDENTITY` | `0` |


## M6-T4e's text (the reviewer step before round 1, 2026-10-23)

Promise v4 is approved and M6-T4e's text is on its branch (docs/ownership.md 3.1, "The boundary (promise v4)", "Dispatch",
"Repeated property reads (N14)"; section 8's node trigger). The "from v4" rows above are read again against that text; the third
column is the product's verdict on M6-T4e's branch (`dce37c612`: kt/Seal4.kt through the install's kotlinc, `extract --closure` of the
rows' methods, `check`). Where the forecast above differs, the text decides and the row says why. Group B's review set
(`review/M6-T4e/Boundary4e.kt`, `Boundary4eJ.java`) holds these forms as judged parts.

| Probe | M6-T4e's text | The product on the branch |
|---|---|---|
| `withElse`, `ifIs`, `neg`, `mid`, `midThenLeaf`, `nul`, `only`, `asIs`, `twoLocals` | take: a node parameter is a type ("A supported node is a type at every ordinary class boundary"); `closed_world`, the parameter names the node | ACCEPTED, `closed_world` |
| `mk`, `mkC`, `up` | take: a node result; `closed_world` | ACCEPTED, `closed_world` |
| `retNode` | **refuse**, `AMBIGUOUS_PATH`: the result joins two fresh variants, the row "two fresh roots at a join" of docs/ownership.md 10, which no node rule changes (a join of two fresh objects of one final value class is refused the same way). The forecast "from v4: take" above does not hold | REJECTED, `AMBIGUOUS_PATH` |
| `H` (a field of a node's type) | a type: "A node-typed field is judged in the same least fixed point ... it is supported when that node is supported" | `H#<init>(Lreview/S;)V`, `H#getS()Lreview/S;` ACCEPTED, `closed_world` |
| `fieldIs` | refuse (N14): the test's operand and the cast's are two results of `H.getS()`, so the cast is no narrowing a test proves | REJECTED, `UNSUPPORTED_INSN:checkcast` (the lifter's, at the second result's cast) |
| `dispOne`, `callInherited` | take: one selected method on a node, judged with its node-typed `this` ("Dispatch"); `closed_world` | ACCEPTED, `closed_world` (and `W#g()I` ACCEPTED, `closed_world`) |
| `disp` | refuse: two selections, `UNRESOLVED_DISPATCH` | REJECTED, `UNRESOLVED_DISPATCH` |
| `castElse`, `orBypass`, `storeBefore`, `viaBool`, `plain`, `loopStore` | refuse: a cast that no test proves | REJECTED, `UNSUPPORTED_INSN:checkcast` |
| `sibling` | refuse | REJECTED, `IDENTITY` (`hashCode` on the cast object, before the cast's own reason) |
| `two`, `obj`, `iface`, `handler` | refuse, as before v4 | `INVOKEDYNAMIC`; `UNSUPPORTED_TYPE:Lreview/O;` and `UNKNOWN_EXTERNAL` of `Intrinsics.areEqual`; `UNSUPPORTED_INSN:instanceof`; `EXCEPTION_HANDLER` |
