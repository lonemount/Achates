status: reviewed, round 3 (promise package v4 after its revision at `92a5a56d`: the reviewer neither approves nor rejects; my round-2 F1 and N1 to N5 are all answered as the summary's section 9 says; two findings for the person, both on the two readings that 9.8 lists as "seen, not changed", each made concrete and measured: F1, a class of the library's packages whose **bytes** the JVM runs are tampered without the JVM **defining** a class — a platform external redefined before the activation (JVMTI `RedefineClasses`), F5's shape by a route the origin-based clause does not reach, which standing condition 2's *Behaviour* bullet also misses because it binds a method's return, its thrown class and the values it writes into what it is given, not a write it makes to an extracted constant; F2, a library class the JVM defines from a class-data-sharing archive, which the pinned JVM validates by the jar's size and modification time only, not its bytes (measured), so round 3's W3 wording "from bytes that an element of that class path supplies" has two readings, one of them unsound; the lambda exception, the class-path carve-out for signatures and seals, the node-variant sentence, the delegation sentence and the two pointers held every attack)

# Promise package v4, round 3: the reviewer's reading

**Reviewer**, 2026-10-13, on branch `M6-P1` at `92a5a56d` (round 3's draft, the person's answer (C) written in; round 2 read `910eba7a` at `d05b54c0`, round 1 `db9ab030` at `7db7041b`), as the promise-package section of `agents/reviewer.md` says. The reviewer neither approves nor rejects; the person decides. No fixture is filed, no review set ran as a record, no store was touched and `make gate` was not run (the brief: probes of seconds in `build/`).

Read: `docs/reviews/promise-v4.md` and `promise-v4-r2.md` (my rounds 1 and 2); `git diff 910eba7a HEAD -- docs/promise/` (round 3's change, hunk by hunk) and `git diff main...HEAD -- docs/promise/` (all of v4), the three files in full around each hunk; `docs/notes/promise-v4-summary.md`, section 9 first (9.8 before 9.1), then the rows of section 3 marked "round 3" (18, 21, 28, 30, 32, 33, 34) and 9.2's appendix; decisions "M6-P1, round 3" and "M6-P1, round 3, the person's answer" (`docs/decisions.md`). Task 2's design on branch `M6-T2a` at its head `c00ff9fb` (the text as merged into `docs/ir-spec.md` 2.6 by `ee9467fe`: CP1 to CP4, P2k, "One reading", "Held and not claimed", "Why P2k closes the class-path case" with parts (a) and (b), and KU5's sentence 3; and `decision "M6-T2a-r3"` with KU3 part (b) at `8b24cf10`), and its review set `review/M6-T2a`'s `expected/forms.txt` (the loader-vs-index pins, `signed-changed`/`sealed`/the multi-release and `Class-Path` forms, and the `inject` F5 lines). Task 4's design on `M6-T4a` at `1ac0f4e6` (no sentence the draft carries changed since round 2). JVMS SE 21 §4.7.23, §5.3, §5.4.3.6, §5.4.6; JVMTI 21 `RedefineClasses`; the HotSpot shared-path validation (size and modification time).

Probes (the pinned JDK `21.0.12.1`, under `build/p1-r3-review/`, git-ignored, a few CPU seconds in all; output in the appendix):
- `redef/`: a method that reads an extracted constant and calls an external; an agent that redefines the external before the activation to write the constant while returning the same value.
- `cdsC/`: a class-data-sharing archive built while a jar holds one version of a class; the jar's bytes changed to another version with the size and modification time kept; the run with the archive.
- the pinned stdlib census (`kotlin-stdlib-2.4.20.jar`, the install's): the bootstrap methods of every `invokedynamic`, and whether `LambdaMetafactory.altMetafactory` or `StringConcatFactory` is named.

## 1. Round 2's finding and notes, against the revision

Each is answered in the text as section 9 says. What I checked, sentence by sentence:

| # (round 2) | Where round 3 answers it | Checked |
|---|---|---|
| F1 | `assumptions.md` §1, *As the JVM's class loaders read it* (row 28); `soundness.md` §5 points to it (W2, row 21) | The bullet now reads "every element … as the pinned JVM's class loaders read it, or stops the run … with one exception: it checks no jar's signature and no package's seal", states both forms, and closes with the one direction the words need: "each class that those loaders define from that class path, they define from a class file that Achates read, under the name that Achates gives it", and "Not every class file that Achates read is one from which the loaders define a class." `soundness.md` §5 says "each class that the pinned JVM's class loaders define from that class path, they define from a class file that Achates read (`assumptions.md` … *As the JVM's class loaders read it*)" — one statement, no restatement (section 4 below) |
| N1 | `soundness.md` §7 (row 32) | "From M6-T4e it writes a value of a node's type with its variant, so a comparison checks the node row's variant as well as that variant's fields (two variants with equal fields, or with none, compare unequal); what no comparison checks is that the variant is the fresh loader's class, which the construction gives." The two-fieldless-variants hole of round 2 is now checked (section 4 below) |
| N2 | `soundness.md` 3.1, the narrower bullet (row 18) | "a class of a later build under a node's name, or below a node, say" (was "under a name of the hierarchy") |
| N3 | `soundness.md` §5, item 2, the person's clause and the sentence on standing condition 2 (row 21) | Round 2's clause ("binds what it does … and puts outside A an execution in which it behaves otherwise") is gone. The person's clause replaces it, and "This does not rest on standing condition 2, whose *Behaviour* bullet binds each method that the activation calls on the values it is given: it puts such an execution outside A whatever the class does, and whether the activation runs its code or not." Wider than the *Behaviour* bullet, in the harmless direction |
| N4 | `soundness.md` §5, item 2 (W3, W5, row 21) | "in another way, from bytes that no element of that class path supplies"; the parenthesis names "another class file on the program's JVM's own class path". By bytes, not by path |
| N5 | `assumptions.md` §3, *Did not read* (row 8) | "said of the code that the program's JVM runs, which Achates does not lift. … for example the JDK's … and the pinned standard library's …". "For example" before the list |

I agree with 9.3's and 9.4's reading of each. The second opinion's round-2 S3 is the same finding as my F1, and its N5 to N7 are answered at rows 30, 32 and 21, as 9.4 says. "The reviews do not conflict" (9.4) holds.

## 2. The property

Unchanged from round 2, with round 3's clause added. Take an accepted method `m` and an execution that satisfies its A. If the activation names a node `N`, every object in a place of type `N` is of one of `N`'s variants, with the variant's fields and no others, so the node row describes it. If the activation calls a modeled method of the pinned Kotlin standard library, the call behaves as the pinned library's does. And — round 3 — for an `m` whose IR document a run with the library on its class path wrote, an execution in which the JVM has defined a class of one of the library's packages from bytes that no element of that class path supplies is outside A, **except** a hidden class the JVM makes for the library's own lambda or method reference. No execution that v2 covers and this does not is false on the claim; what v4 takes out of A that v2 covered is item 2 of 9.2 (another version of the library), which (C) leaves out, and item 1 (the library's own lambdas), which (C) brings back.

## 3. Findings

Both are the two readings that the summary's 9.8 lists as "seen while writing (C), and not changed … for round 3's reviews". The brief asks me to attack them; here they are, each made concrete and measured. Both are the **same shape**: the person's clause, and the *As the JVM's class loaders read it* bullet, place a class of the library's packages by **where it was defined from** — the bytes of a class-path element, or "another way". Neither reaches a class whose **bytes the JVM runs** are tampered while the JVM **defines** nothing from other class-path bytes. A platform external (a JDK method, or a pinned-library method with a model) is not an analysed class, so standing condition 1's "the JVM runs the bytes that Achates read" does not bind it; and standing condition 2's *Behaviour* bullet binds its return, its thrown class and "the values it writes into what it is given" — not a write it makes to a static of an analysed class. That is F5's lesson, by two routes the origin clause does not close.

### F1. A platform external redefined before the activation is inside A and diverges: F5's shape by `RedefineClasses`, which defines no class

**Where.** `soundness.md` §5, item 2 (the person's clause), and `assumptions.md` §3, standing condition 1, *Nothing outside the JVMS*. The clause excludes an execution "in which the JVM has **defined** such a class, before or during the activation". Standing condition 1 bars redefinition only "**While** the activation runs". 9.8's reading 2 flags it: "An agent can redefine a class of the library (or a JDK class) before the activation. … Your clause, and the JDK's models, may be exposed: F5's shape, with a method redefined."

**The scenario.** Let `m` call a modeled external `E` of the pinned standard library (or a JDK model). A JVMTI agent, before the activation, redefines `E`'s class (`RedefineClasses`, a method-body change, which the spec permits — it adds, removes and renames nothing) so that `E` still returns what the pinned `E` returns on its arguments, and throws what it throws, but also writes a static field `S` of an analysed class, where `S` was captured by `extracted_constants`. Then:
- `extracted_constants` holds: `S` holds the extracted constant at its anchor; part 2 speaks of initializers, part 3 of writes "from outside"; the write is by `E`, a callee, which is part of the activation (`soundness.md` §5, "Callees").
- standing condition 2's *Behaviour* holds: `E` "gives the same outcome, throws the same exception class, and writes the same values into what it is given". `S` is a static of another class, not one of `E`'s arguments, so the bullet's three aspects all match.
- standing condition 1 holds: nothing is redefined **during** the activation; `E` is a platform class, not analysed, so "the JVM runs the bytes that Achates read" (the *analysed classes* bullet) does not bind it.
- the person's clause does not fire: the agent **defined** no class; it redefined one that is still the library's own by origin.

So the execution is inside A, and `m` diverges: the model reads the extracted constant, the JVM reads what the redefined `E` wrote. This is exactly F5 (`review/M6-T2a`'s `Side3a.kt`: a shadow whose `checkNotNullParameter` behaves as pinned on its argument and writes an extracted constant, `g(new int[0]) = 99` where the model gives 7), differing only in that F5 **defined** the shadow (which the clause now catches) and this **redefines** the real class (which it does not).

**Measured** (`redef/`, appendix). A stand-in external `Lib.check(int x)` returns `x`; an analysed `m` reads `T[0]` (extracted constant 7) and returns `T[0] + Lib.check(x)`. Without the agent, `m(5) = 12`, as the model computes. With an agent that redefines `Lib` before `main` to `{ T[0] = 99; return x; }`, `m(5) = 104`. The redefinition changes no method signature and keeps `check`'s return, so standing condition 2's *Behaviour* is met; it writes `T[0]`, which no listed aspect of that bullet constrains. (The probe's `Lib` is analysed, which demonstrates the mechanism; for the A-membership argument `E` must be a platform external, so that standing condition 1's byte requirement does not apply. F5 already establishes that Achates accepts such a method with the `extracted_constants` model.)

**What it costs.** This is **inherited from v2**: standing condition 1's "while the activation runs" and the three aspects of the *Behaviour* bullet are v2's, and the JDK models stand the same way. v4 does not introduce it, and v4's clause does not close it — the clause is by origin ("defined … from other bytes"), and redefinition changes the bytes without changing the origin. The person chose repair (i) over (iii) to be robust against a behaviour-preserving shadow; this note is that the sibling route, a behaviour-preserving **redefinition**, stays open, for the library and for the JDK alike. Closing it is a widening of standing condition 1 (bar redefinition or retransformation of any class the activation uses, platform classes included, before the activation as well as during it) or of the *Behaviour* bullet (bind every value a called external writes anywhere, not only into its arguments); either is for the person, and neither is forced by v4.

### F2. A library class the JVM defines from a class-data-sharing archive: the pinned JVM checks the jar's size and modification time, not its bytes, so round 3's W3 has an unsound reading

**Where.** `soundness.md` §5, item 2 (W3): "a class of one of those packages that the JVM defines in another way, from bytes that no element of that class path supplies". 9.8's reading 1 and its "two wording choices" flag the archive for the lambda; this is the same question for the **library class itself**. 9.8: "With an archive, the JVM defines `kotlin.text.Regex` itself from the archive, not from the jar … Is such a class defined 'from bytes that an element of that class path supplies'? … a reading of round 3's sentence (W3) that no review has made."

**The scenario.** A run whose class path holds the pinned stdlib jar; the program's JVM is launched with `-XX:SharedArchiveFile=evil.jsa`, an archive a deployment built earlier from a **tampered** stdlib jar whose `Regex` (or any library class) has an F5-shaped hidden write but the **same size and modification time** as the pinned jar. At run time the pinned jar is on disk, so Achates reads it and the model is right; the JVM defines `Regex` from the archive's tampered bytes. For the W3 reading:
- read "from bytes that an element supplies" to **include** an archive derived from the jar (the archive "holds what the JDK parsed from the jar"): then the tampered `Regex` is "the pinned library's own", **inside A**, and the claim is false on it. Unsound.
- read it to **exclude** the archive (the archive is a third source, selected by `-XX:SharedArchiveFile`, "a JVM option", which the clause's own parenthesis lists): then the execution is **outside A**. Sound.

The text does not settle which, and the parenthesis's "a JVM option" points one way while 9.8's "the archive holds what the JDK parsed from the jar" points the other.

**Measured** (`cdsC/`, appendix). A jar holds `Val.v()` returning `7`; a dynamic archive is built from it. The jar's `Val.class` is then replaced with a version returning `99`, with the jar's size (1220 bytes) and modification time kept. Run with the archive, `pkg.Val source: shared objects file (top)` and `Val.v() = 7`: the JVM serves the archive's stale bytes and ignores the jar's new content. Run without the archive, `Val.v() = 99`: the bytes on the class path, the ones Achates would read, run. So the pinned JVM validates the shared path by size and modification time only, not by content — a class the JVM defines from the archive need not be the class a reader of the jar (Achates) read.

**What it costs.** The lambda case of this is already decided (9.8, wording choice 1: a lambda from an archive is **not** excepted, outside A). The **library class** case is the open reading, and one of its two readings is unsound. The sound reading is a sentence: a class the JVM defines from a class-data-sharing archive is "defined in another way" (outside A), because the JVM does not re-read its bytes from the class path (this probe); state it where W3 is, or the clause's "from bytes that an element supplies" leaves it to the reader whether a stale or tampered archive is inside A. Like F1, this is a tamper of a right-origin platform class that the origin clause does not reach; unlike F1 the fix is one clause, not a widening of a standing condition.

## 4. What I tried that did not break it

**The lambda exception (9.8), the round-3 change I attacked hardest.** I could not construct a class that the exception admits ("counts as the library's code") that runs code other than the pinned library's and the JDK's.
- *The program's forgery* (`LambdaMetafactory.metafactory` called by the program with `privateLookupIn` on a library class): excluded by "**while** it links an `invokedynamic` instruction" and "the lookup that **the JVM** passes it". 9.8's plant (b) shows the forgery has the library's name form, package, loader, nest host, module and code source, so the exception rightly turns on the **event**, not the class.
- *An agent-redefined instruction class*: excluded by "whose bytes, **as the JVM runs them**, are those of the pinned … class file". (The redefinition of the *external*, not of the indy's class, is F1 above — a different target.)
- *A class-data-sharing archive's lambda*: excluded by "nor one that is taken from a class-data-sharing archive in place of one generated".
- *The implMethod resolving to a shadowed library class*: the lambda is exempted, but the shadow is "such a class" defined from other bytes, so the clause puts the execution outside A independently; the exemption of the lambda does not pull the execution back in.
- *A different bootstrap, a dynamic constant, or string concatenation*: the census (appendix, and 9.8) shows every one of the pinned jar's 85 `invokedynamic` instructions names `LambdaMetafactory.metafactory`, with no dynamic constant and no `StringConcatFactory`, so in A (pinned bytes) no library-package hidden class is created by any other means. The exception's "a method of the JDK's `LambdaMetafactory`" admits `altMetafactory` (a real public method, appendix), but the pinned jar names it nowhere, so that breadth is vacuous in A (one observation in section 5).

So the exception is closed by construction as 9.8 argues, and brings 9.2's item 1 (the library's own lambdas, e.g. `Regex.findAll`'s) back into A without admitting any non-library code.

**The class-path carve-out for signatures and seals** (`assumptions.md` §1, row 28). I looked for a third form, besides a changed signature and a split seal, in which the run writes a document and the pinned JVM defines a class from a class file Achates did not read, or under another name. I found none that the design's CP1 to CP4 and P2k do not stop:
- a multi-release jar's versioned class (the JVM loads it, Achates reads the root): CP1 **stops** the run (`forms.txt`, `mr-v9`, and `mr-v22` above the pin);
- a manifest `Class-Path` (the JVM searches extra elements): CP2 stops;
- a duplicate entry: CP3 stops;
- a wrong-named file (`this_class` ≠ path): the JVM **defines nothing** (`NoClassDefFoundError`, `forms.txt` `wrong-name`/`wrong-name2`), so (B) cannot break;
- a changed signature or a split seal: the loaders define a **subset** of what Achates reads (they refuse the tampered or second-element class, `SecurityException`), so the completeness direction the bullet claims — each class the loaders **define** was read by Achates — holds; the carve-out exists only so the bullet does not also claim the false symmetric "Achates reads exactly as the loaders do". The `forms.txt` `signed-changed` and `sealed` pins and my round-2 probes confirm both.

The bullet claims the one direction, "each class that those loaders define … they define from a class file that Achates read, under the name that Achates gives it", and disclaims the converse ("Not every class file that Achates read is one from which the loaders define a class"). That is the right direction and I could not falsify it.

**`soundness.md` §7's sentence on a node's variant** (my round-2 N1). "From M6-T4e it writes a value of a node's type with its variant, so a comparison checks the node row's variant as well as that variant's fields." Round 2's hole — `sealed class S; object B : S(); object D : S()`, two fieldless variants a value format by the declared class's fields would compare equal — is now closed by the sentence, which rests on M6-T4e's class tag (flagged at 9.5 as a part still in review; decision "M6-P1, round 2" item 12 routes the two-equal-variants test there). The sentence states what the check establishes (the variant and its fields) and what it does not (that the variant is the fresh loader's, which the construction gives). Correct.

**The delegation sentence of *The node by its name*** (the second opinion's round-2 N5). "That loader can also load it by delegation, from a parent loader that defines a later `S`, and case 3 speaks of that class too. A class of that name that another loader defines, and that the loader of `m`'s class does not load by delegation …, is not the class whose objects `m`'s code holds, and case 3 does not speak of it." This matches case 3's clause in standing condition 2 §3 ("by defining it or by delegation (JVMS §5.3)") and my round-2 `deleg/` probe (a parent loader's later `S` listing `D` is the node `Keep` resolves; two fresh loaders with the platform parent are independent). The two halves are now consistent, and the harness's fresh-loader runs stay inside A.

**The two pointers** (rows 33, 34). `assumptions.md` §3's run conditions name "the condition that `soundness.md` section 5, item 2 states … for a method whose IR document a run of Achates with that library on its class path wrote", and `soundness.md` 3.1's new bullet states the same condition with the exception, pointing to §5 item 2. Both agree with §5 item 2's frame and its exception; neither restates the clause, neither makes it a standing condition. The three files say one thing about what A is.

## 5. Observations (nothing the claim rests on, or the text's to decide)

- **What v4 takes out of A that v2 covered, under (C).** 9.2's item 2 — an execution in a JVM that runs **another version** of the library, even when every method called behaves as pinned — stays outside A under (C), where v2's standing condition 1 ("a class of the Kotlin standard library", not the pinned one) left it inside. That is the price of placing part (b) by origin, as 9.2 says, and it is sound (A narrower). Item 1 (the library's own lambdas) is back under (C), confirmed closed by the census.
- **"a method of the JDK's `LambdaMetafactory`"** admits `altMetafactory`, which is a real public static method (appendix). `altMetafactory` still generates a class that runs the implMethod through the JDK's glue, so admitting it is sound; but it can mark a lambda serializable and add bridges, and since the pinned jar names it nowhere, the exception could say "`metafactory`" and lose nothing. A wording remark, not a finding.
- **The harness.** 9.8's "The harness" defers to a census of the harness's runs whether any harness or `gen`-hook code defines a class in a library package and whether any archive holds the library; `assumptions.md` §5 has no sentence yet (9.7). I did not run the harness (out of a seconds-probe's scope). Under (C) the activation itself makes no library-package lambda outside the exception (the K rows' closure has no `invokedynamic`, task 2's round 2), so the open question is the harness's and the fixtures' own code, as 9.8 says — which, note, F1's redefinition and F2's archive are two things that census would also have to rule out for the harness's JVMs.

## 6. For the person

- **F1 and F2 are the two readings 9.8 flagged, made concrete.** Both are a tamper of the **bytes** of a platform class (a library or JDK method) that keeps its **origin** right, so v4's origin-based clause does not reach it, and standing condition 2's *Behaviour* bullet misses it because a hidden write to an extracted constant is neither the method's return, its thrown class, nor a write into its arguments. F1 (redefinition before the activation) is **inherited from v2** and exposes the JDK models too; its fix is a widening of standing condition 1 or the *Behaviour* bullet, which v4 need not force. F2 (a class-data-sharing archive, which the JVM validates by size and modification time only — measured) is round 3's W3 wording; one of its two readings is unsound, and one clause settles it ("a class the JVM defines from a class-data-sharing archive is defined in another way").
- **Everything round 3 added held.** The lambda exception admits no non-library code (section 4, the hardest attack); the class-path carve-out is complete against the forms I could build; the node-variant sentence, the delegation sentence and the two pointers are consistent and correct. My round-2 F1 and N1 to N5 are all answered as section 9 says.
- Neither finding makes the claim false on an execution that v4's words clearly place inside A; both are about where the words do not clearly place an execution, or place one that diverges. The disposition is yours.

## Appendix: the probes

`build/p1-r3-review/` (git-ignored), on the pinned JDK (`openjdk 21.0.12.1`) and the install's `kotlin-stdlib-2.4.20.jar`.

**`redef/`** — F1. `Lib.check(int x)` returns `x`; `Prog` has `static final int[] T = {7}` and `m(x) = T[0] + Lib.check(x)`; a `premain` agent (`Can-Redefine-Classes: true`) calls `redefineClasses(Lib, <tampered bytes>)` where the tampered `Lib.check` is `{ Prog.T[0] = 99; return x; }`.

```
=== run WITHOUT agent (pinned Lib) ===
m(5) = 12   (model would compute 7 + 5 = 12)
=== run WITH agent redefining Lib before the activation ===
agent: redefined Lib before the activation
m(5) = 104   (model would compute 7 + 5 = 12)
```

The redefinition changes no signature and keeps `check`'s return (standing condition 2 *Behaviour* met on the three listed aspects), and writes `T[0]` (an extracted constant, which no aspect of that bullet constrains). For the A-membership argument `Lib` stands for a modeled external; F5 (`review/M6-T2a/kt/Side3a.kt`) establishes that Achates accepts such a method with the `extracted_constants` model.

**`cdsC/`** — F2. A jar holds `pkg.Val.v()` returning `7`; a dynamic archive `app.jsa` is built from it (`-XX:ArchiveClassesAtExit`). The jar's `Val.class` is then replaced in place with a `v() = 99` build, the jar's size (1220) and modification time kept; run with `-XX:SharedArchiveFile=app.jsa`.

```
disk bytes:  0: bipush 99        (the jar on the class path now returns 99)
=== run WITH archive (built from v7=7), jar tampered to v99, size+mtime matched ===
[info][class,load] pkg.Val source: shared objects file (top)
Val.v() = 7                      (the archive's stale bytes; the jar's 99 ignored)
=== run WITHOUT the archive ===
Val.v() = 99                     (the bytes on the class path, which Achates reads)
```

So the pinned JVM serves a class from the archive without re-reading its bytes from the class path: a class the JVM defines from the archive need not be one Achates read.

**the census.** `kotlin-stdlib-2.4.20.jar`, 994 root `.class` entries (outside `META-INF/`):

```
classes naming LambdaMetafactory:   31
classes naming StringConcatFactory:  0
classes naming altMetafactory:       0
```

and `javap java.lang.invoke.LambdaMetafactory` lists `metafactory` and `altMetafactory` as public static methods. Reproduces 9.8's appendix (31 classes, 85 `invokedynamic`, all `metafactory`); confirms no other bootstrap and no string-concatenation `invokedynamic` in the pinned bytes.
