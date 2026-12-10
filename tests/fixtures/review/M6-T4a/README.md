# Review set M6-T4a: step 0 of "Task 4: the design" (closed hierarchies)

The reviewer's probes of KS1 to KS8 (`plan/M6-tasks.md`, "Task 4: the design"; decision "M6-plan", item 6; redesigned after
round 1, decision "M6-T4a-r1", after round 2, decision "M6-T4a-r2", after round 3, decision "M6-T4a-r3", and after round 4, decision "M6-T4a-r4"), written before any text or code. The rounds are in
`docs/reviews/M6-T4a.md`. No file here carries the fixture marker: the reason codes are the text's to name, and the set waits
for the sealed tasks (M6-T4b, M6-T4c) from the switch on.

| File | What it is |
|---|---|
| `kt/Seal4.kt` | a sealed class with a leaf, a nested sealed node and its leaves, a one-leaf sealed class, a sealed interface, an `object` case, a companion, two dispatch shapes; the chain forms KS5 takes and the casts KS3 must refuse; round 2: the node constructor forms of `docs/notes/m6-t4a-r1.md` section 1 and three more (a `String` parameter, a `Double` parameter, nested leaves), and methods that hold a node in a local only (KS7's first form: joins of leaves, copy chains, loops, a reused slot, a field read, a node's method on a leaf) |
| `java/Seal4j.java` | javac's and ECJ's sealed types: a leaf of two hierarchies, a concrete root, an enum leaf, a `non-sealed` case, a leaf and a root whose superclass is `ArrayList`, nested interface roots, a default method, nodes with a field, a constructor argument, a constructor through another; round 2: a class root with a chain of tests, `this(x, 0L)`, a dead local, private root constructors called by nestmates (one through an intermediate node), an enum with constant bodies |
| `tools/Seal4a.java` | compiles the two files with the CLI's compilers and the fixture flags, prints the shapes (nest attributes included), runs every function and constructor on the JVM, and loads ASM-written class files against JVMS 4.7.31 and 5.3.5; round 2 adds a delegation chain's access and resolution (`L14`), a duplicate entry (`L15`), an unwritable leaf (`L16`) and the edges of a test (`L17`) |
| `kt/Seal4r4.kt` | round 4: an `object` case tested with `is` (a plain `instanceof`), the equality form, a node in a local from a variant, and the field types that make a variant open (`float`, an analysed abstract class, a `String`, a `Runnable`, an `int[]`) |
| `tools/Trees4.java` | round 4: the validator's rule on marked records read three ways from the texts (the plan's four bullets as worded, the note's per-entry (c), the six checks V1 to V6) on every document of two alphabets, on random documents of four and six names, and on plants (`F7a` to `F7d`, `F6a` to `F6c''`, `T1` to `T16`, `K1` to `K8`) |
| `kt/Seal4r5.kt` | round 5: an `object` case's identity form (`===`: `getstatic INSTANCE; if_acmp`), its equality forms (`==`, `when (s) { O5 -> }`, `equals`), a `data object` case tested both ways, and an exhaustive `when` of three `is` arms (`typeSwitch`); run on the JVM with both instances and an `A5` |
| `tools/Trees5.java` | round 5: the fourth redesign's one statement of the validator's rule (KS1's table, read as W from the plan's text) against V1 to V6 and round 4's per-entry reading, on forests of 8 and 12 names that V admits, each mutated 1 to 3 times, on random documents with lists of up to 5, and on 8 plants (a chain of 9 nodes, a root listed by its deepest node, a root that lists a root, a node that lists another tree's variant, a wide root, a cycle of 5 below a node, a marked interface, a class below a variant) |
| `expected/probes.txt` | the pin of the driver's output (473 checks) |
| `expected/trees.txt` | the pin of `Trees4`'s output |
| `expected/trees5.txt` | the pin of `Trees5`'s output (no disagreement) |
| `expected/reading.md` | the redesign's verdict for each probe, by hand from KS1 to KS8, before and from promise v4, beside the JVM's outcome; round 3's and round 4's tables at the end |
| `ir/cycle.json` | the `m4-leaf` example with its two records each other's `super`: `run.sh` pins that `validate-ir` admits it today (round 3, F6) |
| `tools/text4a.py` | text round 1: 10e's 17 patches and two `example-m6` documents judged by the reviewer's own reading of the rules' words (V1 to V6, V-SEAL-SYN-1, V-CLS-2 with 2.6.1's reach, V-TEST-1, V-NARROW-1 with 6.1's structured must-analysis); F1 to F3 as checks on `docs/ir-spec.md` and `docs/naming.md`; text round 2: the section found by its title, F1's other half (a tree `instanceof` is step 3 alone) and N4 |
| `reads` | what the set reads outside its directory: the CLI's install (`cli`), the text, and the six pinned reasons F1 reads |
| `run.sh` | runs the driver and compares, then `validate-ir` on `ir/cycle.json`, then `tools/text4a.py`; `--update` rewrites the pins |

Round 3 adds to `tools/Seal4a.java`: section 3c, the nest test (`Nest(C, D)` as `Class.getNestHost()` answers it, in a fresh
loader, before and after linking, in both orders) against `new` of the variant on 28 planted nests (the note's `n01` to `n20`
and eight more), and the flags of an `<init>` at 61 and 65; section 3d, the delegation plants (`L18` a dynamic constant as a
push, `L20` a skipped level, `L21` a self-cycle, `L22` the flags a delegation may carry); section 3e, the edges `T17e` to `T17q`
(every `op`, another constant, the constant first, a kill between the test and the cast, a switch on the test, a call between,
the operand stored across the branch); section 4b, every throwable of the pinned standard library against KS4's sentence. To
`kt/Seal4.kt`: a private and a protected primary constructor, three node levels, a data-class variant, `&&` and a loop's
condition. To `java/Seal4j.java`: an outer class as the nest host (`Outer`) and three levels of private constructors (`JD`).

Round 4 (the person allowed it, limited to the validator's rule and the notes' sentences) adds `tools/Trees4.java` and
`expected/trees.txt`, and section 5 of the driver on `kt/Seal4r4.kt`.

Round 5 (the person allowed it, limited to F7's repair and the notes N30 to N32) adds `tools/Trees5.java` and
`expected/trees5.txt`, and section 6 of the driver on `kt/Seal4r5.kt`. It found nothing that rejects: the one statement of the
rule agrees with the six checks on every document tried, and N30 to N32 hold; four notes of wording (`docs/reviews/M6-T4a.md`,
"Step 0, round 5": the drop list's "a class with a record is not throwable" misstates 2.6, which gives a modeled exception class a
record; KS2.2's parenthetical names only the recursive tree; the architect's count of 31 plants is right where round 4 wrote 36;
World reads a library class when a rule asks, not at the index).

## Text, round 1 (the reviewer's round on the text `13e5cef3`; the details are in `docs/reviews/M6-T4a.md`)

`tools/text4a.py`, last in `run.sh`, about 0.1 CPU s. Part A holds on the branch (each patch of 10e is reported by the rule its
row names; both examples break no M6 rule). Parts B to D fail on the branch, one line per member:

- **F1** (part B). 7.3 places every refused `instanceof` ("`instanceof` outside 3.2.4") at step 3, a type row, while section 7's
  untouched step-1 row still names "an `instanceof`" and 3.2.4 says such an `instanceof` "stays". A method that step 1 refuses is
  given no analysis (L12), so no type row is asked of it: on `jpf_regression.MyInteger#equals(Ljava/lang/Object;)Z` (ExDarkoFalse,
  ExDarkoTrue; javac and ECJ goldens) and review/M4's `KRPair#equals` and `KAPt#equals` pins, the parameter row
  (`UNSUPPORTED_TYPE:Ljava/lang/Object;`, step 1) refuses first, and by 7.3 the pinned `UNSUPPORTED_INSN:instanceof` goes. A claim
  false on members (four goldens, two pins); the text names none of the changes. The check passes when an `instanceof` outside
  every closed tree has step 1 alone, or the text names the members' changed reasons.
- **F2** (part C). 7.3 gives a call that selects a method declared on a node "at the instruction, step 4", the lifter's form; by
  7.1 (unchanged) the node's method is in S0 (no row of section 7 refuses an object class's `this`), so with `--closure` the lifter
  lifts the caller and the checker rejects it by `callee-models`, `UNKNOWN_EXTERNAL` at the call's line (`kt/Seal4.kt`
  `callInherited`, `W.g`). A claim false on a member, stage and place only (the code is right).
- **F3** (part D). `docs/naming.md`'s test of a node operand gives `1#32` "exactly for variants below P", and the projection gives
  its payload for "a case below the destination"; the section's "below" is strict ("P or below P" in the sentence beside it), so
  `S` tested as `r.A` gives `0#32` and the narrowing to `r.A` gives `none`, where 3.2.4, the JVM and the section's own snippets
  give `1#32` and `some payload`. A claim false on a member in prose (`m6-tree`'s own test and narrowing); the snippets are right.

## Text, round 2 (the reviewer's round on the repair `8628740c`; the details are in `docs/reviews/M6-T4a.md`)

Every check of round 1 holds on the repair (28 ok). Round 2 adds three, all ok on the branch:

- the validator section is found by its title ("Validator rules for closed class trees"), not by "## 10e.": M6-T3a's approved
  text adds a "## 10e." too, and the architect assigns the numbers at the merge. On a trial merge with M6-T3a (`git merge-tree`,
  each conflict resolved by keeping both sides) the old anchor stopped with a `KeyError` on M6-T3a's `m6-default` patches; the
  new one finds this section under 10e or 10f;
- part B, F1's other half: an `instanceof` of an accessible class in a closed tree is step 3 alone, so section 7's step-1 row
  names only the class in no closed tree (or not accessible). It fails on round 1's text and on a merge that keeps M6-T3a's side
  of the section 7 hunk (the older row beside 7.3), and holds on the merge that takes this branch's row and M6-T3a's step-4 row;
- part A, N4: with every test's class set to each record and to a name with none (86 documents), the dropped test seed adds a
  V-CLS-2 report on 16, each one where V-TEST-1 is reported too. V-CLS-2 is read without the seed, as the repaired text says.

## Finding of round 4 (the details are in `docs/reviews/M6-T4a.md`)

- **F7.** The plan's record-reading of KS1 (c), "every name of it but the root has a record whose `super` is the candidate record
  that lists it", exempts a listed root: a root that lists itself (`F7a`, the note's `T15`), a root listed by its child (`F7b`,
  `F7c`) are closed trees by that sentence, and V3, the note's per-entry (c) and KS1 (c) on class files refuse them; read with
  "some lister", it also admits `T9` (`F7d`). The six checks are right; the sentence given as the rule is not, so "the six are the
  rule" is false on those documents. A claim false on a member (a document the lifter never writes: no verdict of a program changes).
  Three notes of wording: `object` cases tested with `is` are taken, not "refused at their test"; KS2.2's list of open variants
  misses `float` and an analysed open class; KS4's premise that Link(E) has no source for a pinned-library class.

## Finding of round 3 (closed by the third redesign)

- **F6.** KS1's four validator bullets admit markings that are no union of closed trees: a `super` cycle of two marked records
  (no root; `ir/cycle.json` is valid today), a marked root with an empty list, and a marked record of kind `final`, `class` or
  `interface`. The claim "every marked record is reached from a root" is false on the first. Three bullets repair it. The form
  on programs (KS1 to KS8) held every attack of this round.

## Findings of round 2 (closed by the second redesign)

- **F4.** KS2.5 drops a delegation's call and its chain without asking that any call of them is linked. The verifier checks no
  access and no existence of an `<init>`; the JVM throws `IllegalAccessError` for a private constructor of another class without a
  nest (`L14a`), inside the chain too (`L14c`), and `NoSuchMethodError` for one the superclass lacks (`L14d`). With the link
  (L33's form), javac's and ECJ's nested form, a private root constructor called by its nestmates (`JN`, `JM`), is refused.
- **F5.** KS1 (b) and (d) define "node" through each other; the least solution has no intermediate node (kotlinc's `M`, javac's
  `JM$Mid`), the greatest has the tree. The text must say which (a tree read from a root).

## Findings of round 1 (closed by the redesign)

- **F1.** KS1 (c) named one constructor form; kotlinc's nested node writes `aload_0; aconst_null; invokespecial <super>.<init>(Marker)V`
  (`review/M`). Now KS2.5's delegations.
- **F2.** An empty `PermittedSubclasses` list seals nothing on the pinned JVM (`load L3`). Now KS1 (a): at least one entry.
- **F3.** A sealed interface root admits an object of any class through the verifier's interface loophole (`L11`, `L13`). Now KS8:
  nodes are classes.

## What the JVM does (pinned, for `docs/notes/permitted-subclasses.md`)

- The attribute is read at version 61 and above only; below, an unlisted subclass loads (`L2`).
- An unlisted subclass, implementation or subinterface is refused with `IncompatibleClassChangeError` whatever the subclass's own
  version (`L1`); a hidden class too, since its name carries a suffix (`L8`); a listed class defined by another loader too, since it
  is in another run-time module (`L7a`); a second loader that defines the whole hierarchy makes a second one (`L7b`).
- A public listed subclass in another package of the same module loads; a package-private one does not (`L6`; JVMS 5.3.5).
- A class of a listed name with other bytes loads by its name (`L9`); a listed class that does not extend the root loads (`L10`);
  a concrete root and a root that lists itself load (`L4b`, `L4c`); a final class with the attribute is a `ClassFormatError` (`L4`);
  a class listed twice loads, and so does its root (`L15`); a listed class with two instance fields of one name loads (`L16`).
- A subclass of a final class is refused at versions 49 and 65 alike (`L5`).
- `instanceof` of a package-private leaf from another package: `0` on `null` without resolution, `IllegalAccessError` otherwise (`L12`).
- A constructor's `invokespecial` is checked for access and existence at the call, not by the verifier: a private constructor of
  another class is `IllegalAccessError` unless the two are nestmates by `NestHost`/`NestMembers` (`L14a`, `L14b`, `L14c`); a
  protected constructor of a superclass in another package is allowed (`L14e`); a missing one is `NoSuchMethodError` (`L14d`).
- javac and ECJ write `PermittedSubclasses` on an enum with constant bodies (`EB`, JLS 8.9); its cases are nestmates.
- kotlinc's synthetic marker constructor carries no `checkNotNullParameter` for a `String` parameter (`PS`); nested leaves call
  the marker constructor, not a private one (`KN`); K2 folds `s is A` on a parameter of type `A` (`upTest`) and an exhaustive
  `when` on a local whose initializer is the leaf (`onlyLocal`) into a `checkcast`; a smart cast on a `val` property reads the
  getter twice (`fieldIs`).
- `kotlin.NoWhenBranchMatchedException` (v52) extends `java.lang.RuntimeException` directly; its `()V` calls `RuntimeException.<init>()V` alone.
- Round 3, for `docs/notes/nestmates.md`: `Class.getNestHost()` of the caller and of the callee's class, asked in a fresh loader
  that has not run the call, equals the outcome of the call on 28 nests, whichever is asked first and whether or not the variant
  was linked first (`n01` to `n28`); a package-private, a final, an interface, a version-55 host and the variant itself can host
  (`n11`, `n13`, `n21`, `n27`); `java/lang/Object` as host, a host that extends itself, a host in another package, a member named
  in another package, and the root naming nobody are each the class's own host (`n23`, `n24`, `n10`, `n28`, `n26`); a class with
  both attributes is a `ClassFormatError` (`n16`, `n25`: a root with both never loads). kotlinc writes no nest attribute at all:
  nested variants of a sealed class with a private or protected constructor call its public synthetic marker constructor
  (`SPriv`, `SProt`). javac and ECJ write `NestHost` on every class of a nested hierarchy, naming the outermost class (`Outer`,
  `JD`), and three private levels run through one nest.
- Round 3, for KS2.5: an `ldc` of a `CONSTANT_Dynamic` with descriptor `I` runs its bootstrap method at the push (`L18`); a
  constructor that names its grandparent's `<init>` fails verification (`L20`); a `()V` that calls itself overflows the stack
  (`L21`); a `strict varargs synthetic` `<init>` loads and runs (`L22`); `static`, `final`, `synchronized`, `native`, `abstract`
  and `bridge` on an `<init>` are each a `ClassFormatError` at 61 and 65.
- Round 3, for KS4: 15 classes of the pinned standard library are throwable; five meet KS4's sentence, and none declares
  `fillInStackTrace` or a `<clinit>` (`stdlib-throwable` lines).
- Round 4: kotlinc compiles `s is O` on an `object` case to `instanceof O` (`isObj`, `whenIsObj`, `notObj`), and `O ->` in a `when`
  with a subject to `Intrinsics.areEqual(s, O.INSTANCE)` (`whenEqObj`, `whenObjA`); the `object` class is final, listed, with a
  private `()V`, a static `INSTANCE` and a `<clinit>`; `val s: S = if (cc) a else A()` writes a `checkcast S` on the `A` (`isObjLocal`).
  kotlinc writes no nest attribute on any class of `kt/Seal4r4.kt` either.

## The merge of `main` and the renumbering (details in `docs/reviews/M6-T4a.md`, "The merge of `main`")

The limited round on the merge commit `602a6cbd` ("Order", item 4.2) and the renumbering commit `8ef69be4` (decision
"M6-T4a-number", item 5). `tools/merge/check.sh [--update] [<repo root>]` is not run by `run.sh`: it needs the repository's history,
which the gate's copy of the tree lacks. It rebuilds Git's automatic merge of the merge commit's parents (`git merge-tree
--write-tree`; the tree id depends on whether the parents are named by full or short ids, since the conflict labels are in the
files), then checks (1) the merge commit equals it outside `docs/ir-spec.md` and `docs/ownership.md`; (2) in those two,
`regions.py` and `threeway.py` (M6-T3a's, copied unchanged) read the text outside the conflict regions verbatim and in order and
every line of either side present in each region or the base's, and `order.py` (new) adds each side's order, the multiset bound
and a verdict per region against the base; (3) `renumber.py` reads `git show -U0` of the renumbering commit: nine line pairs,
each `10e` to `10f` alone, at exactly item 3's places, then the counts of `10f` (4, 2, 1) and the `10e` lines equal to `main`'s.
The output is pinned in `expected/merge.txt`. Plants read by hand (not pinned): a word changed outside a region (segment not found),
a sentence dropped inside region 3 (one ours line neither in the resolution nor in the base), a word changed inside region 2 (a line
from neither side; `threeway.py` shows the edit against the base), a renumbering with a stray tenth pair and a listed place left
(two BAD lines). The set's labels keep "10e" for the text as reviewed (decision item 4); `tools/text4a.py` finds the section by its
title and reads it under 10f (`run.sh .` ok at `2bf48aca`, W10.8 s).
