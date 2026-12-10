# M6-T4a, the second redesign after step 0's round 2: the evidence

Architect, 2026-10-13, on branch `M6-T4a` after the reviewer's round 2 (`docs/reviews/M6-T4a.md`, "Step 0, round 2"; the set
`tests/fixtures/review/M6-T4a/`, 301 checks). The redesign is `plan/M6-tasks.md`, "Task 4: the design"; the reasons are decision
"M6-T4a-r2". This note holds what the redesign rests on that the plan does not quote:
- section 1, the pinned JVM's nest test against twenty planted nests, the flags of an `<init>`, and javac's and ECJ's outer host (F4);
- section 2, the definition of a tree from its root, and why it is the solution that round 1 meant (F5);
- section 3, the redesign's verdict for every probe of round 2's set;
- section 4, where each note N10 to N21 went, and the word "variant".

## 1. The nest test, asked of the pinned JVM (F4)

**Why.** F4: KS2.5 dropped a delegation's call and its chain without a link. The verifier checks neither the access nor the
existence of an `<init>` (JVMS §4.10.1.9 checks the receiver and the descriptor). The JVM checks both at the call (§5.4.3.3,
§5.4.4, §6.5 `invokespecial`). L33's link, L19's strict form, leaves nestmates out, and javac's and ECJ's sealed class with a private
constructor calls it from its nested cases through the nest. So the link of a dropped call needs the nest test, exactly as the JVM
applies it, or it refuses javac's default form. This probe asks whether HotSpot's own nest-host determination, read through
`Class.getNestHost()` in a loader that has not run the call, predicts the call's outcome.

**How.** `docs/notes/m6-t4a-r2/Nest.java` writes each case's class files with ASM (version 65 unless the case says otherwise):
- a sealed root `R`: abstract, `PermittedSubclasses`, a private `<init>()V` that calls `Object.<init>()V`;
- a final leaf `L`, whose public `<init>()V` calls its superclass's `<init>()V`;
- where the case says so, an intermediate node `M` and a host `H`, with the nest attributes the case names.

For each case it prints three lines, each from a fresh loader of its own (the platform loader as parent, the case's bytes by name):
- "run" is `new L()`;
- "nest" is the prediction without running anything: every call of the chain from a class X to a private `<init>` of its superclass Y is allowed when `X.getNestHost() == Y.getNestHost()`, with X's host asked first;
- "linked" is the same prediction after the leaf is linked and initialized.

`docs/notes/m6-t4a-r2/OuterProbe.java` compiles `Outer.java` with the CLI's own compilers and the fixture flags
(`achates.fixture.Compilers`: the pinned javac and ECJ). It prints each class's version, nest attributes, `PermittedSubclasses`
and constructors, and runs `Outer.f`. From the repository root, inside the agent image, about 3 CPU s in all:
```
lib=frontend/cli/build/install/achates/lib; d=build/m6t4a-r2/note; mkdir -p $d/cls $d/src && cp docs/notes/m6-t4a-r2/Outer.java $d/src/
javac -nowarn -cp "$lib/*" -d $d/cls docs/notes/m6-t4a-r2/Nest.java docs/notes/m6-t4a-r2/OuterProbe.java
java -XX:ActiveProcessorCount=1 -XX:+UseSerialGC -XX:-UsePerfData -XX:TieredStopAtLevel=1 -cp "$d/cls:$lib/*" Nest > $d/nest.txt
ACHATES_NO_REBUILD=1 java -XX:ActiveProcessorCount=1 -cp "$d/cls:$lib/*" OuterProbe "$PWD/$d" > $d/outer.txt
```
The outputs are `docs/notes/m6-t4a-r2/nest.txt` and `outer.txt`. They ran on lane L2 on 2026-10-13, on the pinned JDK
(Temurin 21.0.12.1), and `Nest` twice, byte-equal; nothing touched the store.

**What it shows.** In every case the prediction, before the call and after a link, equals the call's outcome: "cases 20, the nest
test agrees with the run on 20".

| Case | The nest | `new L()` | Hosts (X → host) |
|---|---|---|---|
| `n01` | `L`'s `NestHost` is `R`, `R`'s `NestMembers` lists `L` (javac's `JN`) | ok | `L`→`R`, `R`→`R` |
| `n02` | no attribute | `IllegalAccessError` | each its own |
| `n03` | `L` names `R`, which has no `NestMembers` | `IllegalAccessError` | each its own |
| `n04` | `R` lists `L`, which has no `NestHost` | `IllegalAccessError` | each its own |
| `n05` | `L` names `R`, which lists another class | `IllegalAccessError` | each its own |
| `n06` | a third class `H` lists both, both name it (javac's and ECJ's outer class) | ok | both → `H` |
| `n07` | `H` lists `L` only | `IllegalAccessError` | `L`→`H`, `R`→`R` |
| `n08` | both name a host that is not found | `IllegalAccessError` | each its own |
| `n09` | `L` at version 52 names `R`, which lists it | `IllegalAccessError` | each its own: below 55 the attribute is not read (CF4 stops the reader there) |
| `n10` | `H` in another package lists both | `IllegalAccessError` | each its own |
| `n11` | an interface `H` lists both | ok | both → `H` |
| `n12` | `R` lists `L` twice in `NestMembers` | ok | `L`→`R` |
| `n13` | `L` hosts `R` (`R`'s `NestHost` is its subclass) | ok | both → `L` |
| `n14` | `M`, package-private, calls `R`'s private constructor; `R` lists `M` and `L` (javac's `JM`) | ok | `M`→`R` |
| `n15` | as `n14`, `R` does not list `M` | `IllegalAccessError` in the chain | `M`→`M` |
| `n16` | `H` has both `NestHost` and `NestMembers` | `IllegalAccessError` | each its own (`H` does not load) |
| `n17` | `L` names an array class as its host | `IllegalAccessError` | each its own |
| `n18` | `L` names itself | `IllegalAccessError` | each its own |
| `n19` | a private constructor of `M` called by `L`, all below `R`'s nest | ok | `L`→`R`, `M`→`R` |
| `n20` | a third class at version 54 lists both | `IllegalAccessError` | each its own: below 55 the attribute is not read (CF4) |

**The flags of an `<init>`** (the table's D6). The same program loads a final class whose `<init>()V` has one more flag, at
version 61 (the lowest a node can have: CF4) and 65. `static`, `final`, `synchronized`, `native`, `abstract` and `bridge` are each
a `ClassFormatError` ("has illegal modifiers"). `strict`, `varargs` and `synthetic` load, link, and `new` completes. So no flag
that could make a call throw, take a monitor or run no code reaches a class that KS1's Link linked.

**javac's and ECJ's outer host** (`outer.txt`). A sealed class nested in a class outside it, with a private constructor and nested
cases (`Outer.S`, `Outer.S.A`, `Outer.S.B`), is written by both compilers with `NestHost` `review/Outer` on all three. `Outer`'s
`NestMembers` lists them, and `S.A(int)` and `S.B()` call `S`'s private `()V`, a delegation. `f(true, 5)` gives 5 and
`f(false, 5)` gives -1 on the JVM for both compilers. So a rule that took only the root as host would refuse a default form of
both compilers. The reviewer's `JN` and `JM` are the root-host form, and these are the same calls with another host.

**What follows for the design** (KS2.5):
- *Ask the JVM, not the attributes.* `n09`, `n11`, `n12`, `n13`, `n16`, `n17` and `n20` are each a place where a rule that read
  `NestHost` and `NestMembers` as text would need a clause of HotSpot's (the version, the format check of a host with both
  attributes, an interface host, a subclass host, a duplicate entry, an array). `Class.getNestHost()` is HotSpot's
  `InstanceKlass::nest_host`. The access check of a private member of another class (`Reflection::verify_member_access`,
  through `has_nestmate_access_to`) compares the two hosts that it gives. So the prediction is not a model of the check; it is
  the check's own input.
- *A loader that has not run the call answers as one that has.* The "nest" and "linked" lines agree with each other and with
  "run". The tool asks in a loader of its own, so this is the property it needs.
- *The program's JVM, in one loader, answers as the tool's.* The determination reads C's bytes, D's bytes and each named
  host's, resolved by name. A `NestHost` reference is in its class's run-time constant pool (JVMS §5.4.4), so its resolution is
  a step of linking that class, whenever it happens (JVMS §5.4). By standing condition 1 ("The classes that linking loads"),
  each host that the program's JVM loads or tries to load for C or D, which the activation uses, is found with World's bytes or
  is a JDK class. The tool's loader defines the same bytes for the name. Where the tool cannot find a host, it says no, and the
  call is refused.

## 2. The tree from its root (F5)

**Round 1's clauses** (b) and (d), read as a definition of the set X of nodes:
- (b) a node's superclass is `Object`, or a node whose list names it;
- (d) each class that a node lists is final or a node.

These are conditions on X, and many sets meet them.
- The empty set does, so the least solution has no node at all.
- A set of roots alone does not: a root that lists an abstract `M` needs `M` in X by (d), and `M` needs its lister in X by (b).
- So the least set closed under "(b) and (d) hold" (the reading an implementer takes by induction, "a class is a node when…")
  never holds `M`. kotlinc's `S` with its nested `M`, javac's `JM` with `JM$Mid`, and the plan's "`is M` arm" are then refused.

**The redesign** (KS1, the Words) defines nothing through "node":
- a *candidate* is read from its own class file (an analysed object class, abstract, not an interface, a non-empty list);
- the *tree* of a candidate R that extends `Object` is the smallest set that holds R and every class that a candidate in the set
  lists. That is a least fixpoint, but of membership, which needs no node;
- the tree is *closed* when (c), (d) and (e) hold of it. Each is a condition on its members and their class files.
- the nodes are the candidates of closed trees.

**It is the greatest solution of round 1's clauses.**
- *Each candidate of a closed tree meets (b) and (d) against the set N of all such candidates.* R extends `Object`. Every other
  member's superclass is its lister, a candidate of the same closed tree, by (c). Every listed class is final or a candidate of
  the tree, by (d).
- *Every solution X is inside N.* Take a candidate in X. Following (b) up its superclasses stays in X, and ends, because a cycle
  of superclasses does not link. It ends at a candidate R that extends `Object`. Then (d), applied from R down through X, puts
  every member of R's tree in X or among the final classes, and (c) holds for every list because X's members meet (c). So R's
  tree is closed, and the candidate is in N.

So the redesign is round 1's intent with the solution named. **The closure argument** (KS1's table) is an induction down the
tree along the object's superclass chain. Links 2 to 6 hold at each node because the node is a candidate of a closed tree. Link 7
ends because the chain is finite.

**The validator** reads the same induction in the records. A root is a node record whose `super` is `java/lang/Object`. Every
other node record is named by its `super`'s list, and that `super` is a node record. Each listed class has a record whose
`super` is its lister, and which is final or a node record. No list names a class twice. A marking that passes is the shape of
a union of closed trees, and the JVM facts of (a) and (c) are the lifter's.

## 3. The second redesign against every probe of round 2's set

"Before v4" is KS7's first form; "from v4" adds nodes at the boundary (M6-T4e). Every row of `expected/reading.md` that this
table does not name has the verdict that the reviewer's reading gives, by the same rule, with "leaf" read as "variant". No row
stands against the redesign: each method taken computes what the JVM does on every input in A, and a refusal always agrees.

| Probe | Round 2's reading | The second redesign | Why | JVM |
|---|---|---|---|---|
| kotlinc `S` (`A`, `B`, `M`; `M`: `C`, `D`) | a tree only under the greatest solution (F5) | a tree; `M` is a node | the tree of `S` holds `M` through `S`'s list; `M` is a candidate | the four variants (`L1`) |
| `mid`, `midThenLeaf` | from v4: take, under F5's reading | from v4: take | `M` is a node by the definition, not by a choice of solution | `M -> 1`; `C -> y`, `D -> 2` |
| `midJoin` | before v4: take, under F5's reading | before v4: take | as above | |
| javac and ECJ `JM` (`JM$Mid`, `JM$Leaf`) | a tree only under the greatest solution | a tree; `JM$Mid` is a node | as `S` | |
| `JN` (javac, ECJ): `JN$NA(int)`, `JN$NB()` call the private `JN()` | refused, F4: the call is not linked | taken: `Nest(JN$NA, JN)` is yes (`n01`'s shape), and `JN()` is a delegation | `NestHost` `JN`, whose `NestMembers` lists both | construct |
| `JM$Leaf()` calls `JM$Mid()` (package-private), which calls the private `JM()` | refused, F4 | taken: L19 (c) for the first call; `Nest(JM$Mid, JM)` is yes for the second (`n14`'s shape) | | construct |
| `jn` | before v4: the test taken, the method refused at `new` | **before v4: take** | the constructors are taken; the join of `JN$NA` and `JN$NB` is `JN` (L30); the test on local 2, the narrowing on the true edge | `(true, 5) -> 5` |
| `jm` | as `jn` | **before v4: take** | `new JM$Leaf()`; the test of `JM$Leaf` on a local of type `JM$Leaf` | `1` |
| ASM `L14a`: the leaf calls the root's private `()V`, no nest | refused (F4's repair) | refused: `Nest` is no | D4 | `IllegalAccessError` |
| ASM `L14b`: the same, with `NestHost` and `NestMembers` | taken only with a nest clause | taken: `Nest` is yes | D4 | ok |
| ASM `L14c`: inside the chain, the intermediate node calls the root's private `()V`, no nest | refused (F4's repair) | refused: the chain's call is not linked, so `NM14c`'s `()V` is no delegation | D4 | `IllegalAccessError` |
| ASM `L14d`: the chain names `ND14d.<init>(I)V`, which `ND14d` does not declare | refused (F4's repair) | refused: "D declares" fails | D3 | `NoSuchMethodError` |
| ASM `L14e`: a protected root constructor, a public variant in another package | refused by L19's form (N18) | refused (D5): coverage, not soundness | N18 | ok |
| javac and ECJ `Outer` (r2's, `outer.txt`) | — | a tree; `S.A(int)` and `S.B()` taken: `Nest` is yes through `Outer` (`n06`'s shape), when `Outer` is in World | the host is a class outside the tree | `5`, `-1` |
| ASM `SW` (`AW`: two instance fields `x`) | refused by 2.6's propagation | refused by (c): `AW` is no object class (N10) | | `AW` loads (`L16`) |
| ASM `SDup` (lists `ADup` twice) | refused, (e) | refused, (e): a list that names a class twice (N16) | | loads (`L15`) |
| `EB` (an enum with constant bodies) | refused, (b) | refused, (b): its superclass is `java/lang/Enum`, so it is no root and in no tree (N20) | | `1`, `2` |
| `T17a`: `ifge` | refused | refused: `ge` against 0 holds for 0 and 1, no edge proves `A` (N11) | | `B -> ClassCastException` |
| `T17b`: both edges into one block | refused | refused: the block meets T's edge (nothing) and F's (`A`) (N11) | | `B -> ClassCastException` |
| `T17c`: the tested value kept on the stack | taken | taken: `s0` is `assign(s0, load 0)`, in local 0's class | | `A -> 5`, `B -> -1` |
| `T17d`: `ifne`, the narrowing on the fall-through | refused | refused: `ne` proves `A` on T's edge only | | `B -> ClassCastException` |
| `loopNoKill`, `testInLoop` | before v4: take (with N12's start) | before v4: take: the greatest solution keeps `A` on the back edge (N12) | | `10`, `5` |
| `loopStore` | from v4: refuse | from v4: refuse: the back edge assigns the tested local, and the meet at the head drops `A` | | `ClassCastException` |
| `dispOne` | from v4: take, `cha` | from v4: take, `cha`; before v4 refused (N21) | `W.g`'s `this` is a node | `7` |
| `callInherited` | before v4: refuse | before v4: refuse (N21) | | `7` |
| `fieldIs` | refuse | refuse; from v4 M6-T4e's text says so, or extends the analysis (N14) | the operand is a call's result | |
| the default arm of `only` | from v4: kept, unreachable in A | from v4: kept; the class by KS4's sentence (N19) | `NoWhenBranchMatchedException`'s `()V` is trivial | |

**The plants that this redesign adds, for round 3:** `n01` to `n20` and the flags of `<init>` (section 1, as ASM class files),
and `Outer` (javac and ECJ). The reviewer may take them into the set; their verdicts are the "run" column and section 1's
reading.

## 4. Where each note went, and the word

- **N10** ("an analysed object class"): KS1's Words and (c). A listed class that cannot be written now fails (c) in one step,
  and the validator's "each listed class has a record" never meets a document without one.
- **N11** (the edge by L16's `op`; both edges into one block): KS3.3, "The edges" and "Meeting over edges, not blocks". The rule
  reads the condition over the test's two values, so it decides every `op` and constant, not a list of opcodes.
- **N12** (the loop head's start): KS3.3, "The start", with the soundness argument for the greatest solution, and the
  validator's `loop` rule on the structured form.
- **N13** (K2 folds a decidable test): KS3.4, a measured form. Nothing changes.
- **N14** (a smart cast on a `val` property): M6-T4e's section. Before v4 the class with the field is open anyway.
- **N15** (a `double` parameter, `PD`; `PS`): KS2.5's "What it refuses". Nothing is lost, since `PDa` is refused first, by
  `dconst_1`.
- **N16** ("lists a class twice"): KS1 (e), with why each class but the root is named once.
- **N17** ("leaf" collides with the promise's "leaf class"): the word is now **variant**, in the design, in M6-T4a's to M6-T4e's
  entries, and in the v4 sentences under "Needs a human". Those sentences keep their meaning; only the word changes. "Case" was
  the reviewer's suggestion, but `closed_world` has numbered cases and the inductive has cases, and a manifest's reader meets
  all of them.
- **N18** (a protected root constructor across packages): KS2.5's table, D5, and "What the form refuses".
- **N19** (KS4's class rests on M6-T2a): no design of task 2 has the sentence (KU3 lists `invokestatic` closures, and E3's
  grammar has no constructor), so KS4 states it. L35's "trivial constructors" asks every constructor of the class to be `()V` or
  `(String)V`. `kotlin.NoWhenBranchMatchedException` also declares `(String, Throwable)V` and `(Throwable)V` (`javap` on the pinned
  `kotlin-stdlib-2.4.20.jar`), so L35 read as written would refuse it. KS4's sentence reads "every constructor" over L35's two
  descriptors, since L35 refuses a call of any other at its site. Standing condition 2's *Behaviour* covers the program's copy;
  its list of kinds is completed in v4's draft, as wording.
- **N20** (the enum with constant bodies): KS1 (b) and "By the class file, not by the compiler", and "What the form refuses".
- **N21** (before v4 no method declared on a node is called): KS6 and KS7. Before v4 the construct is a test and a narrowing
  over a local, the injection, and the variants' own methods. M6-D1 reads "a node of locals only" with that.

**The promise question** stays with the person as written (decision "M6-T4a-r1", item 4; "Needs a human"). No finding of round 2
requires a change of meaning. Two wording lines join M6-P1's draft: "variant" for "leaf" (N17), and standing condition 2's list of
kinds (N19, KS4). Neither is a choice.
