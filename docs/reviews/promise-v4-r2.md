status: reviewed, round 2 (promise package v4 after its revision at `910eba7a`: the reviewer neither approves nor rejects; every finding and note of round 1 is answered as the summary's section 8 says; one finding for the person, F1: the new bullet "As the JVM's class loaders read it" and the carried third sentence of KU5 claim that Achates reads every element of the class path as the JVM's loaders do or stops, where task 2's design (KU3, "Not claimed") leaves two forms, a signed jar whose entry changed and a sealed package split across elements, in which the pinned JDK's loader refuses to define a class that Achates reads and the run does not stop; the claim is not false on either (standing condition 1 places the throw), but the sentence is; five notes; the attacks on the reach through a node's list, case 3's clause and its limit, the input rule and 3.1 found nothing that makes the claim false on an execution inside A)

# Promise package v4, round 2: the reviewer's reading

**Reviewer**, 2026-10-13, on branch `M6-P1` at `910eba7a` (round 2's draft; round 1 read `db9ab030` at `7db7041b`), as the promise-package section of `agents/reviewer.md` says. The reviewer neither approves nor rejects; the person decides. No fixture is filed, no review set ran as a record, no store was touched and `make gate` was not run (the brief: probes of seconds in `build/`). Read of the other review: `docs/reviews/promise-v4-second.md` (round 1's second opinion) as the summary's section 8.2 cites it, to check that its S1 and S2 are the findings that rows 29, 30, 10 and 32 answer; nothing of a round-2 second opinion exists yet.

Read: `docs/reviews/promise-v4.md` (my round 1); `git diff db9ab030 HEAD -- docs/promise/` (round 2's change, hunk by hunk) and `git diff main...HEAD -- docs/promise/` (all of v4), with the three files in full around each hunk; `docs/notes/promise-v4-summary.md`, section 8 first, then rows 1, 2, 4, 7, 8, 10, 15, 18, 21, 23, 27 and 28 to 32 of section 3, and section 5 point 7; decision "M6-P1, round 2"; task 4's design on branch `M6-T4a` at its head `38e6c605` ("Task 4: the design": the Words, KS1 with its table and the validator's rule, KS2, KS4, KS6, KS7, KS8) and task 2's design on branch `M6-T2a` at its head `e9956447` ("Task 2: the design": KU3 with CP1 to CP4, "One reading", P2k, "Not claimed", and KU5); `docs/fixture-format.md` 6.3 and 9.1; `docs/ir-spec.md` 2.6, L33 to L35, 7.1 and 7.2 as `main` has them, and its refusal `EXCEPTION_HANDLER`; JVMS SE 21 §5.3, §5.3.2, §5.3.5, §5.4.3.1, §4.10.1.2.

Probes (the pinned JDK, under `build/review-probes/promise-v4-r2/`, git-ignored, about 6 CPU s in all; the output is in the appendix):
- `sealed/`: a package `p` sealed in a jar (`Base`) and continued in a directory (`Sub extends Base`), on one class path in both orders, each class loaded first.
- `signed/`: a jar signed with a fresh key, then its one class entry replaced after signing.
- `deleg/`: a parent loader holding a later build of the node `S` (listing a third final class `D`) and a child loader holding `m`'s class `Keep` and the analysed `S`, `A`, `B`; then two fresh loaders with the platform loader as parent, as `docs/fixture-format.md` 6.3 has them.

## 1. Round 1's findings and notes, against the revision

Each is answered in the text as section 8.1 says. What I checked, sentence by sentence:

| # | Where the revision answers it | Checked |
|---|---|---|
| F1 | `assumptions.md` §3, standing condition 2, the M6 kind | The five classes, each by its binary name, with what writes the first two; `soundness.md` §5 item 1's "lists them" is now true. KS4's "What it models" at `38e6c605` is the same five (held at round 4) |
| F2 | `soundness.md` §5 item 2's last bullet; `assumptions.md` §1, "As the JVM's class loaders read it" | The first draft's "no analysed class lies in one of the library's packages, or Achates stops the run" is gone. The sentence is KU5.3 at `e9956447` with the two changes that section 5 point 7 states, and no other difference (I diffed the words). N16 is answered where the term is defined. Under the new bullet, F2's versioned entry is a class file that the run refuses (CP1), so the promise's "analysed class" and the index agree on it from M6; today's tool is 8.3's business. The bullet itself has a sentence that claims more than KU3 gives: F1 below |
| F3 | `assumptions.md` §5, the bullet for cases 1 and 2, and `soundness.md` §7's leaf-class bullet | One rule, "exact classes": a final or leaf class itself, a node's variants, each in turn; the hook's object and each object reachable through a field checked against the exact classes of the declared class, as the fresh loader defines them. A node-typed input is an object of a variant with that variant's fields, with the node's value for it. The scenario of round 1 (`area(s: Shape)`) now has inputs |
| F4 | `soundness.md` 3.1, the wider bullet | "In cases 1 and 2"; "Cases 1 and 2 exclude one only where …"; the mock-or-proxy sentence gains "and the class is below no node …"; "Case 3 (from M6) is not of this kind. It is a condition on the whole JVM …, whether the activation meets an object of it or not". Round 1's mixed-build scenario (`keep(B())` in a JVM that holds the later `A` and `D`) is excluded by case 3 and by this bullet alike |
| N1 | `same-behavior.md` §2, the node row | "The value of `N`'s type that stands for an object of `V`", "the structure of `V` that the value holds": reads the same under KS2.2's two encodings |
| N2 | `assumptions.md` §1 "Node …", §2 *An example (M6)* | "The pinned JVM" in both |
| N3 | `assumptions.md` §2, case 3 and *The node by its name*; the table's row; `same-behavior.md`'s row; `soundness.md` 3.1 and §7 | The clause "or is the class that the class loader defining the class of `m` (standing condition 1) loads under such a node's name, by defining it or by delegation (JVMS §5.3)", in all six places. Its limit is argued below (section 4) |
| N4 | `assumptions.md` §5, the case 3 bullet | "Which it loads through its parent" |
| N5 | `assumptions.md` §3, standing condition 2, the paragraph *Did not read* | Present; a wording remark in N5 below |
| N6 | not changed | PLAN's and the person's, as section 8.4 says. Nothing to check in the promise |
| N7 | not changed | The person's "names a node"; recorded in round 1, not asked |
| N8 | standing condition 2, the M4 kind | "Called directly or by the constructor of an exception class below it" |
| §4 | summary 8.3 | Brought up to date; one row to add (section 6 below) |

The second opinion's S1 and S2 are answered by rows 29, 30, 10 and 32, as 8.2 says: its program (`node(new V(new D(…)))`) is now the example *A variant's fields*, and case 2 excludes it because `L` is named through `N`'s list and `V`'s field. I agree with section 8's "the reviews do not conflict".

## 2. The property

Unchanged from round 1. Take an accepted method `m` and an execution of `m` that satisfies its A. If the activation names a node `N` (directly, or through a field or a list), every object in a place whose declared type is `N` is of one of `N`'s variants, the final analysed classes that `N`'s list and the lists below it name, so the node row describes it, with the variant's fields and no others, and what those fields reach is described by the rows of their declared types. If the activation calls a method of the pinned Kotlin standard library that has a model, the call behaves as the pinned library's method does (standing condition 2). And no execution that v2 covers leaves A.

## 3. Finding

### F1. "Achates reads every element of that class path as the JVM's class loaders do, and stops the run otherwise" claims what task 2's design declines to claim: two forms in which the pinned JDK's loader refuses to define a class that Achates reads, and the run goes on

**Where.** `assumptions.md` section 1, "Analysed classes", the new bullet: "*As the JVM's class loaders read it* (from M6). Achates reads every element of that class path as the JVM's class loaders do, and stops the run otherwise (`docs/ir-spec.md` 2.6). So in a run that writes a document, the class files that Achates reads from that class path are those from which the loaders can define a class, under the names that the loaders give them, …". `soundness.md` section 5, item 2, the carried KU5.3: "… and Achates reads every element as the JVM's class loaders do (it stops the run otherwise: `docs/ir-spec.md` 2.6), so every class of those packages that the JVM loads from that class path is the pinned standard library's own."

**What is wrong.** KU3 at `e9956447`, "The class path as the JVM reads it", ends with a list headed "Not claimed, with the word that places each: a signed jar whose entry no longer matches its signature, and a sealed package split across elements (`signed-changed`, `sealed`): the JVM defines the bytes the index read or throws `SecurityException`, and standing condition 1 … puts the throw outside A. Neither is F1's class (no other bytes); refusing them would cost signed libraries (7 of 405 real jars)." So under CP1 to CP4 the run does not stop on either form, and in each the loaders read the element otherwise than Achates: Achates reads a class file from which the loaders define nothing. The bullet's first sentence ("as the JVM's class loaders do, and stops the run otherwise") and its second ("the class files that Achates reads … are those from which the loaders can define a class") are false on such a run, and so is the clause of KU5.3 that repeats the first. Measured on the pinned JDK (appendix):
- *A sealed package split across elements.* `sealed.jar` holds `p/Base.class` and a manifest with `Name: p/`, `Sealed: true`; a directory holds `p/Sub.class` (`Sub extends Base`). With the jar first or the directory first, loading `p.Sub` first or `p.Base` first, a `URLClassLoader` with the platform loader as parent throws `SecurityException: sealing violation` and defines one of the two classes, never both. Achates reads both: `Sub` is an analysed class, `Base` no leaf class. The run writes a document.
- *A signed jar whose entry changed.* `x.jar` with `p/X.class` (`f()` returns 1), signed with a fresh key; then `p/X.class` replaced by a recompiled `X` (`f()` returns 2) with the signature files left in place. Loading `p.X` throws `SecurityException: SHA-384 digest error for p/X.class`. Achates reads the new bytes.

**What it costs.** Nothing of the claim. In both forms the JVM defines no class from other bytes, so no name of the library's packages and no leaf or node is shadowed; the sentence's conclusions ("every class of those packages that the JVM loads from that class path is the pinned standard library's own"; standing condition 1's "the class file of that name" has one reading) hold, and the loader's throw breaks standing condition 1 ("the resolution succeeds") or costs coverage (`Base` refused as a leaf class). What is false is a sentence that a reader of a manifest would use to decide what the tool checked: it says a run that writes a document read its class path as the loaders do, and the design says the tool does not check that for a signature or a seal.

The direction the words need is one of the two: every class that the loaders *can* define from that class path has its class file read by Achates, under the name the loaders give it (so no analysed subclass is missed and no trusted name is shadowed from the class path). The other direction, that Achates reads nothing the loaders cannot define, is what CP1 gives for a versioned entry and what a signature or a seal breaks, and the words do not need it.

**What closes it.** In the bullet: "Achates reads every element of that class path as the JVM's class loaders do, or stops the run (`docs/ir-spec.md` 2.6), except that it does not check a jar's signature or a package's seal: there the loaders define the bytes that Achates read, or refuse to define a class (`SecurityException`), which standing condition 1 places. So in a run that writes a document, every class that the loaders can define from that class path is one whose class file Achates read, under the name that the loaders give it, …". In `soundness.md` section 5: "and every class file of that class path from which the JVM's loaders can define a class is one that Achates read, under the loaders' name for it (it stops the run otherwise: …)". KU3's "Not claimed" list is then in the promise where its sentence is, as decision "M6-P1" item 8's rule asks for a design's later text. Wording; A does not change.

## 4. Notes (wording that misstates nothing the claim rests on, or the text's to decide)

- **N1. `soundness.md` section 7 does not say that a node's value carries its variant, so a reader cannot tell what the comparison checks of the node row.** The leaf-class bullet says "The value format writes an object by its declared class's fields (`docs/value-format.md` section 5), so no comparison checks the row's clause 'the object's class is `C` itself'". Read for a node, whose declared class has no fields, that sentence would make every comparison of a node's value vacuous. KS7 says M6-T4e adds "the value format's class tag of a node's value", and the summary's section 1 lists it; the promise says nothing. Scenario: `sealed class S; object B : S(); object D : S()` (two variants with no fields) and `fun flip(s: S): S = if (s is B) D else B`; a format that writes a node's value by the declared class's fields writes the same bytes for `B` and `D`, and a model that returned its argument would pass. One sentence in section 7's bullet: "from M6-T4e the format writes a node's value with its variant, so the comparison checks the variant and its fields; what no run checks is that the variant is the fresh loader's, which the construction of `assumptions.md` section 5 gives". Decision "M6-P1, round 2" item 12 routes the test of two equal variants to M6-T4e; the sentence that says what the check establishes is the promise's.
- **N2. "A class of a later build under a name of the hierarchy, say"** (`soundness.md` 3.1, the narrower bullet). Case 3 speaks of a class below a node and of a class under a *node's* name. A later build's class under a *variant's* name whose bytes do not extend the node is neither: it is outside, and case 3 does not exclude it. That costs nothing: such a class is in no place of the node's type (JVMS §4.10.1.2 and §5.4.3.1 keep it out), and an activation that names the variant itself (`new A(1)` stored into a place of `S`'s type) is linked against it, which standing condition 1's "classes that linking loads" breaks. Wording: "a class of a later build under a node's name, or below one, say".
- **N3. KU5.3's second wording change says more than standing condition 2 says, in the harmless direction.** "Standing condition 2 binds what it does to the pinned library's behaviour, and puts outside A an execution in which it behaves otherwise." The *Behaviour* bullet binds each method *that the activation calls*: a class of the library's packages defined otherwise whose code runs only inside a called method (round 1 of M6-T2a's `inject`: a shadow `Intrinsics.compare` inside `uintCompare`) is bound through that method's outcome, and an execution in which the shadow behaves otherwise without changing the outcome is inside A, with the model right on it. The sentence excludes it. A reader's A is narrower than the words', never wider, so the claim is safe; the design's own wording ("puts an execution that runs it outside A") had the same slack. A wording for the person: "binds the outcome of each method that the activation calls, whatever code runs inside it, to the pinned library's".
- **N4. "Every class of those packages that the JVM loads from that class path"** (`soundness.md` section 5): the program's JVM runs with its own class path, which `assumptions.md` section 1 distinguishes from the run's ("even when the program's JVM loads it from its own class path"). A class of the library's packages that the program's JVM loads from an element Achates never saw is placed, the summary says (section 5 point 7), with "defined in another way", whose parenthesis lists the program's own code, an agent and a JVM option. One word makes it explicit: "(from an element that was not on the class path given to Achates, by the program's own code, an agent, or a JVM option)".
- **N5. The *Did not read* paragraph's enumeration.** "Achates reads some of these methods' class files in their pinned versions: the JDK's for class-hierarchy analysis, and the pinned standard library's to judge a constructor that the lifter drops or to list a model's closure". L34 reads the pinned library's class files too, since 2.6 makes them platform classes (its resolution runs "from the first platform class on"), and L12's Link loads them. The paragraph's point, that "did not read" is said of the code the program's JVM runs, holds whatever the list; "for example" before the list, or "among other reads", keeps it true as the tool grows.

## 5. What I tried that did not break it

**The reach through a node's list** (row 29): an execution in A whose argument has no abstraction.
- *A leaf class in a variant's field* (S1's program): `L` is named through `N`'s list and `V`'s field; case 2 excludes `node(new V(new D(…)))`. Through an intermediate node (`N` lists `M`, `M` lists `V`): `M` is in the set by `N`'s list, `V` by `M`'s, `L` by `V`'s field. A node in a variant's field (`V { N2 n; }`): `N2` by the field rule, its variants by its list, their fields again. A `T?` of a leaf or node type: the `T?` row reaches `T`'s row, and the class is in the set as a field of a class type.
- *A node reached only through a field of a parameter's class* (`Box { N n; }`, `f(Box b)`): `N` by the field rule, then the list. `closed_world` is listed (section 4: the activation names a node).
- *A node reached only through a callee's parameter, result or `this`:* "for `m`, and for each method that `m` calls, directly or not"; a method declared on a node has `this` of the node's type.
- *Inherited fields:* a node declares none (KS2.1 refuses one), so a variant's fields are its own; the final-class row's "inherited ones included" has nothing to add.
- *A variant that is not a type* (a field of type `double`, of a platform class, of a node's own tree): the node is no type (KS2.2), so no place has its type and the reach is moot.
- *A listed class that is neither final nor a node, or has no record:* KS1 (c) and (d) refuse the tree; the class is not marked, and the set has no node to reach through.
- *An object of a variant from another loader in a field:* `ClassCastException` at the store or `VerifyError` at the link (round 1's probe 4); not in A by standing condition 1.
- *Case 1 with the reach:* a `cha` call on a receiver of a node's type whose class is a later build's variant: the later variant is outside and below the node, so case 3 excludes the execution; G1 and G2 of L34 stay empty for a node (KS6).

**Case 3's clause and its limit** (rows 4 and 30): a run of the harness that it puts outside A, or a class under a name of the hierarchy that it misses.
- *The harness.* Each run's loader is fresh with the platform loader as parent (`docs/fixture-format.md` 6.3), defines `m`'s class and each node's name from the build's bytes, and delegates nothing but the platform's names. Probe `deleg/`, second part: `f1`'s `S` and `f2`'s `S` are two classes; `f2`'s `Keep` resolves its own. So the class that the loader of `m`'s class loads under the node's name is the analysed one in every run, and no run after the first is outside A.
- *By delegation.* Probe `deleg/`, first part: a parent loader holds a later `S` listing `A`, `B`, `D`, and the child holds `Keep` and the analysed `S`, `A`, `B`; `Keep`'s `S` is the parent's (`getPermittedSubclasses` says `[A, B, D]`), and `keep(new D())` returns the `D`. The child's own `S.class` is never read. The clause's "by delegation" is what excludes it; without those words a reader could take "the class that the loader defines" and miss this run. Standing condition 1 ("all defined by one class loader") excludes it too; the clause says it where the node is.
- *A later build under a variant's name:* N2 above (harmless).
- *A later build under an intermediate node's name:* the intermediate node is in the set through its parent's list, so "such a node's name" covers it.
- *A class under the node's name that another loader defines:* its objects are not instances of `m`'s `S` (`ClassCastException`, round 1's probe 4); the bullet says case 3 does not speak of it, which is right.
- *`Lookup.defineClass` in `m`'s loader under the node's name:* before the name is loaded, it is "the class that the loader … loads under such a node's name, by defining it", outside, excluded; after, `LinkageError` (duplicate definition), nothing created.
- *The node never loaded:* `node(null)` on a JVM that has not loaded `N`: no class is loaded under the name, the clause is vacuous, the model's `none` is right.
- *Timing:* "created … before or during the activation" governs both halves of the case; a class the loader loads after the activation ends is neither.

**The input rule** (rows 10 and 32).
- A parameter or field of a node's type: a variant, each in turn, with its own fields; of an intermediate node's type: the variants below it (section 1's recursive definition); of a final or leaf class: itself; a field of a primitive array: no class, no rule; a `nullable` place: `null` is no object, and the rule speaks of objects.
- A hook returning a variant of another loader, or a class of the build under a listed name with other bytes: the first fails "as the fresh loader defines them"; the second cannot exist in the fresh loader, which defines the build's bytes.
- The model value "the node's value for that variant" is the node row's; `soundness.md` section 7 repeats the rule in the leaf-class bullet. What section 7 does not say is N1.

**`soundness.md` 3.1's sentence on case 3.** "It is a condition on the whole JVM: it excludes an execution in which such a class below a node exists, or in which the loader of `m`'s class has loaded a class outside the analysed classes under the node's name, whether the activation meets an object of it or not": the same two halves as case 3, with "exists" for "created before or during the activation", and the narrower bullet says the same with the clause. Round 1's F4 scenario reads one answer now.

**KU5.3 as carried** (row 21): the words are `e9956447`'s with the two changes of section 5 point 7 and no other. The first ("the pinned standard library's own") has an antecedent in the promise; the second is N3. The "from M6" and "or Achates stops the run" rest on CP1 to CP4 and P2k, with no text yet, which 8.3 records; the pinned jar itself passes CP1 (its one versioned entry is `META-INF/versions/9/module-info.class`, a module descriptor; checked in `/cache/achates/gate/install/…/lib/kotlin-stdlib-2.4.20.jar`). What the sentence claims beyond the design is F1.

**Standing condition 2's five classes and *Did not read*.** The five are KS4's at `38e6c605`; round 1's probes showed the pinned kotlinc writing `new kotlin/KotlinNothingValueException` itself after a `Nothing` call and the four trivial constructors in the pinned jar; `kotlin.io.ReadAfterEOFException` has `(String)V` only, so "a constructor that L35 models" names what exists. A program's copy of one of the five with another superclass chain (an `Error` below the same name) cannot change an outcome inside an activation: the IR has no exception handler (`EXCEPTION_HANDLER`), a thrown object leaves the activation and is compared by its binary name, and `instanceof` or `checkcast` on a platform class is refused; standing condition 1's third bullet and standing condition 2's *Resolution* bullet place the rest. N5 is wording.

**The rest of round 2's diff.** The table's row, the listing's "or names a node", the row of `same-behavior.md` (encoding-neutral, case 3 as it is, "So on an execution in A, each object in a place of `N`'s type is of a variant"), `soundness.md` 6.1 and section 7's `closed_world` bullet: each says what case 3 and the node row say, and I found no sentence that contradicts another.

## 6. Sentences that depend on a part still in review

Summary 8.3 is right as far as it goes. One row to add:

| Sentence | Rests on | Status | Can it make the sentence false? |
|---|---|---|---|
| `assumptions.md` §1, "As the JVM's class loaders read it"; `soundness.md` §5, "reads every element as the JVM's class loaders do" | KU3's "Not claimed" (a signature, a seal), which the sentence does not carry | the design's text at `e9956447`; task 2's round 3 is next | yes, today and from M6 (F1); the claim is not affected |

And for 8.3's first row: if task 2's round 3 changes CP1 to CP4 (one of the 30 forms read otherwise), both sentences change with it, as the summary's rule says.

## 7. For the person

- F1 is one sentence in two places, a carry of KU3's own "Not claimed" list into the promise; A does not change. It is of the kind round 1's F2 was: a mechanism stated as a fact beyond what the mechanism gives. The two probes of the appendix show the forms on the pinned JDK.
- N1 is a sentence of `soundness.md` section 7 that says what the test checks of a node's value; without it the section reads as if the node row's first clause were unchecked.
- N2 to N5 are wording.
- Round 2's three changes that are more than wording (the reach, case 3's clause with its limit, the input rule) held every attack I made on them (section 5), and nothing in the revision was found that makes the claim false on an execution inside A. The reach closes the second opinion's S1 at the smallest cost, and the limit on case 3's clause is what keeps the harness's runs inside A, which probe `deleg/` shows from both sides.

## Appendix: the probes

`build/review-probes/promise-v4-r2/sealed/`: `jarsrc/p/Base.java` (`public class Base { public int v; }`), `dirsrc/p/Sub.java` (`public class Sub extends Base { public int tag; }`), `manifest.txt` (`Name: p/`, `Sealed: true`), `sealed.jar` built from `jar/`, `dir/` compiled against it, `run/Probe.java` (a `URLClassLoader` with the platform loader as parent, both orders, each class first). Output:

```
jar,dir load p.Sub first: java.lang.SecurityException: sealing violation: can't seal package p: already loaded
jar,dir load p.Base first: java.lang.SecurityException: sealing violation: package p is sealed
dir,jar load p.Sub first: java.lang.SecurityException: sealing violation: can't seal package p: already loaded
dir,jar load p.Base first: java.lang.SecurityException: sealing violation: package p is sealed
```

`build/review-probes/promise-v4-r2/signed/`: `src1/p/X.java` (`f()` returns 1) into `x.jar`, signed by `jarsigner` with a key from `keytool -genkeypair` (self-signed; the warning is the only output), then `x-tampered.jar`, a copy whose `p/X.class` is `src2`'s (`f()` returns 2), updated with `jar uf` after signing; `run/Probe.java` loads `p.X` through a `URLClassLoader` with the platform loader as parent and calls `f()`. Output:

```
signed, untouched:
loaded, f() = 1
signed, p/X.class replaced after signing:
load p.X: java.lang.SecurityException: SHA-384 digest error for p/X.class
```

`build/review-probes/promise-v4-r2/deleg/`: `v1/p/{S,A,B}.java` (`public abstract sealed class S permits A, B`, `final class A { int x }`, `final class B`), `m/p/Keep.java` (`static S keep(S s)`; `which()` prints `S`'s loader and `S.class.getPermittedSubclasses()`), `v2/p/{S,D}.java` (`S permits A, B, D`, `final class D extends S { int z }`), compiled into `out1/`, `outm/` and `out2/`; `run/Probe.java`: a parent `URLClassLoader` "later" over `out2/` and a child "fresh" over `outm/` and `out1/`; then two loaders `f1`, `f2` over `outm/` and `out1/` with the platform loader as parent. Output:

```
Keep's loader: fresh; S as Keep resolves it: java.net.URLClassLoader@70dea4e [class p.A, class p.B, class p.D]
keep(new D()) returned an object of class p.D loaded by later
f1's S == f2's S as Keep resolves it: false; f2's Keep: java.net.URLClassLoader@2a84aee7 [class p.A, class p.B]
```

(The loader printed by `which()` is the parent "later" in the first line and `f2` in the third: `URLClassLoader.toString()` prints no name.)
