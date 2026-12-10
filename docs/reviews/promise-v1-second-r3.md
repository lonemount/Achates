status: findings for the person (neither approved nor rejected; PLAN §11.7)

# Promise package v1: second opinion, round 3 (M3-T9d)

**Role:** promise-second-opinion, with the reviewer prompt (`agents/models.toml`). 2026-10-03, branch `M3-T9d` at `1a57a23`. Round 1 is `docs/reviews/promise-v1-second.md` (S1 to S19). Round 2 is `docs/reviews/promise-v1-second-r2.md`: S2 half open, and S20 to S24. New findings continue the numbering at S25.

**Read:**
- `docs/promise/{soundness,assumptions,same-behavior,licenses}.md` as revised, and `git diff M3-T9c...M3-T9d -- docs/promise/`;
- my round-1 and round-2 files;
- `docs/notes/promise-v1-revision.md`: its header, the lead paragraph of section 4, and sections 4.2 to 4.4. Not sections 1 to 3, and not 4.1;
- decision "M3-T9d"; the M3-T1a, M3-T1b, M3-T9d and M3-S3 parts of `plan/M3-tasks.md`; "Carried from M3-T9d" in `plan/M4.md` to `plan/M7.md`;
- for S25: PLAN §11.1 and §11.2, decision "M0-decide" item 1, `agents/models.toml`, `git log -- frontend/ir`, and the scope paragraph of `docs/reviews/M2-T1a.md`;
- `docs/ir-spec.md` section 0 (the version rule).

**Not read:** `docs/reviews/promise-v1.md`, `promise-v1-r2.md` and `promise-v1-r3.md`, and section 4.1 of the revision note.

**What this round saw of the first review:**
- The person's prompt says "section 4" of the revision note. The plan's line for this step (`plan/M3-tasks.md`, "Commands") says sections 4.2 to 4.4. I read 4.2 to 4.4 and the lead of section 4, which lists the sources checked and counts the reviewer's findings. I did not read 4.1.
- Decision "M3-T9d" and the table in 4.2 name, for each change, the reviewer's round-2 finding it answers (N1 to N6), in a phrase each.
- `STATUS.md`, which every session reads first. A grep for the task id showed the first 600 or so characters of the line for the reviewer's round 3. That line says that N1 to N6 are closed. It names the first new finding, N7: `soundness.md` 6.4 does not list Jackson's streaming parser (`jackson-core`) as trusted. I read no further. S25 is about the same row of 6.4, but makes another point. See "Where this meets the reviewer's round 3".

**Severity**, as in rounds 1 and 2:
- **A**: a state that A allows, on which the claim is false or has no fixed meaning.
- **B**: a term that is undefined or defined twice, or a rule that a later milestone needs and the lock would freeze.
- **C**: clarity, or a limit of the evidence that the text should state.

## Summary

The revision does what each round-2 finding asked:
- The text closes four of the six findings: S2, S20, S22 and S23.
- It closes S21 in intent. A *changed* class that linking loads is now outside A by the words. A *missing* one is outside A only by the example in the same bullet (S26).
- It closes S24 for the round-2 scenario. A case next to it is still inside A (S28).

The new text is careful, and none of it widens A where the model would be wrong. I found five new points. None is graded A.

### Round-2 findings

| # | Sev | Round-2 finding | Round 3 |
|---|---|---|---|
| S2 | A | Half open: a missing *method* of code that Achates did not read | **Closed** by standing condition 2, "Resolution". Probe P2b's run is outside A |
| S20 | A | A class whose initialization failed before entry | **Closed.** `clinit_ok` covers each time a class is needed, and an erroneous class meets none of its three cases. P6 and P6b are outside A |
| S21 | A | Verifying a callee's class loads classes that no lifted method names | **Closed in intent.** P7 with a changed `Derived` is outside A by the words. P7 without `Derived` is outside A by the example only: the rule speaks of classes that the JVM loads, and a missing class is never loaded (S26) |
| S22 | B | No license file covers a class file in a jar | **Closed.** S27 is new, and comes from the same sentence |
| S23 | C | The IR document is not tied to `achates extract` | **Closed** |
| S24 | C | "While the activation runs" orders writes in time | **Closed** for its scenario. Two writes from outside, each ordered with the activation but not with each other, are still inside A (S28) |

### New findings

| # | Sev | Where | Finding |
|---|---|---|---|
| S25 | B | soundness 6.4 | The table says that `frontend/ir` is built as trusted code, "a strong model and an adversarial review, as for PLAN's list". None of its code was built that way: every commit is the builder's, and no review judged it. The governance change covers later changes only |
| S26 | B | assumptions 3, condition 1 | "The classes the code names" and "The classes that linking loads" speak of classes that resolve or load. A class that is missing does neither, so nothing in the words applies to it. That contradicts the bullet's own example |
| S27 | B | licenses 2 (from M7) | "And no others": the rule ignores a license file inside a jar's class directories. Classes shaded in under another license are then taken under the jar's license |
| S28 | C | assumptions 1 ("A write from outside", "Entry"); `unshared` point 3; `extracted_constants` part 3 | Two writes from outside, each before the entry, can race with each other. The memory model then lets two reads see them in either order. Separately, point 3 does not say when "reachable from p" is evaluated |
| S29 | C | same-behavior 1; soundness 3.1 | Two summaries leave out a case of what they summarize: the activation's own thread initializing the class, and "on the activation's thread" |

None of the five needs a PLAN edit. The smallest changes:
- S25: either an adversarial review of `frontend/ir` as it stands, before M3-S3, or two sentences in 6.4;
- S26 and S28: a phrase each in `assumptions.md`;
- S27: one sentence in `licenses.md`;
- S29: a phrase in each of two files.

## Round-2 findings, one by one

For each: what the text now says, and the round-2 scenario run against it.

1. **S2 (A), closed.**
   - Standing condition 2, "Resolution", covers each reference of a lifted method to a field or a method of a class that Achates did not read. The reference must resolve to the member that it resolves to in the pinned versions.
   - *P2b.* With a stub `Intrinsics` that lacks `checkNotNullParameter`, the call throws `NoSuchMethodError`. The reference does not resolve to the pinned standard library's method, so the execution is outside A. The text uses this very case as its example.
   - *Not taken: my wording for condition 1.* The reason given is right, and it is the one I gave under S21. That wording would put a wrong L19 link outside A.
   - The bullet quantifies over references, so a reference that fails to resolve breaks it. Condition 1's "The classes the code names" quantifies over classes, and a missing class gives it nothing to apply to (S26).
2. **S20 (A), closed.**
   - `clinit_ok` now speaks of each time the activation needs a class initialized. One of three must hold:
     - the class is initialized;
     - the activation's own thread is initializing it;
     - its initialization, which the activation starts or waits for, completes normally.
   - *P6.* After `Boom.twice(1)` threw, `Boom` is erroneous. `U.m(3)` needs `Boom`, and none of the three holds, so the execution is outside A. The `Cfg` example in the text is this case.
   - *P6b (M4).* "Entry" now allows an instance method to be entered whatever the state of its class. `f`'s call of `C.g` needs `C`, which is erroneous, so the execution is outside A.
   - *Not taken: the entry part I proposed.* The reason holds. Which classes an execution needs depends on its path, so an entry condition would exclude runs that the model gets right. My proposal named "the classes that the activation needs", which has the same problem.
   - Two summaries of the new `clinit_ok` leave out its second case (S29).
3. **S21 (A), closed in intent; S26 for the words.**
   - Condition 1 has a new bullet, "The classes that linking loads". Each class that the JVM loads to link an analysed class is the JDK's, or has the same bytes as the class file of that name on the class path given to Achates.
   - *P7 with a `Derived` that no longer extends `Base`.* The verifier loads this `Derived`, and its bytes differ from the class path's. The execution is outside A by the words.
   - *P7 without `Derived.class`.* The JVM tries to load `Derived`, and fails. No class is loaded, so the rule has no class to apply to, and it holds. The bullet's example says that this run is outside A, and the rule's words do not (S26).
   - *Not taken: widening "analysed classes".* I agree. `closed_world` is defined over the analysed classes, so a class that class-hierarchy analysis never read would then count as inside.
   - A `VerifyError` with the same classes as L12's stays inside A, as I advised.
4. **S22 (B), closed.**
   - *`commons-codec-1.16.1.jar`, `commons-compress-1.26.1.jar`, `commons-lang-2.6.jar`.* `META-INF/LICENSE.txt` covers every class file. Rule 3 now also reads `META-INF/NOTICE.txt`, `META-INF/MANIFEST.MF` and the `pom.xml` files under `META-INF/maven/`.
   - *`junit-platform-commons-1.8.2.jar`.* By its name, `LICENSE-notice.md` is a license file. Its text matches no entry, so the jar is skipped. The text now says so.
   - S27 is new, and comes from "and no others".
5. **S23 (C), closed.**
   - Section 1 now speaks of the document as `achates extract` wrote it.
   - A document edited afterwards is not about the analysed classes, and section 4 lists it.
   - The package records no Achates revision, and section 1 says that keeping the revision is the user's part.
   - The `iadd`-to-`isub` edit of round 2 is outside the claim.
6. **S24 (C), closed for its scenario; S28 for a case next to it.**
   - Point 3 of `unshared(p)` and part 3 of `extracted_constants` require each write from outside to happen-before the entry, or to come after the activation.
   - *The round-2 scenario.* T2 writes `a[0] = 5` with no synchronization, and later T1 calls `d`. The write is not ordered with the activation, so point 3 fails and the execution is outside A. The text has the example.
   - S28: two writes, each ordered with the activation, but not with each other.

## New findings

### S25. `soundness.md` 6.4 says that `frontend/ir` is built as trusted code; none of its code was (B)

**Where.**
- `soundness.md` 6.4, the table's first row, "How it is built": "**as trusted code**: a strong model and an adversarial review, as for PLAN's list (decision "M3-T9d")".
- The paragraph under the table: "Being trusted code, `frontend/ir` gets the review that PLAN's list gets."
- `docs/notes/promise-v1-summary.md`, for the person: "Your governance change that makes it so ... should be in before you approve, so that the text is true when it binds."

**Problem.** "How it is built" is a statement about the code in `frontend/ir`. At M3-S3 that code is:
- six commits from M0 to M2 (`c1e3657`, `38026a2`, `f0da0f2`, `043c3b9`, `ab482ee`, `5be51dc`), each with `Role: builder`;
- M3-T1b's commits. `plan/M3-tasks.md` keeps M3-T1b "an untrusted task on branch `M3-T1a`", which merges before the governance change.

No review has judged this code as trusted code:
- `docs/reviews/M2-T1a.md` says of M2-T1b's `frontend/ir`: "It is untrusted code, but it is the first implementation of the spec's rule table and layout, so its tests and the 68 M1 goldens are evidence for the spec, not part of what is judged here."
- The governance change covers changes made after it. `plan/M3-tasks.md` says: "From the change, a task that changes `frontend/ir` is `[trusted]`". The change does not review the code that is already there.

So when the lock binds, the row says something about the IR's reader, writer and validator that is true only of changes made after the lock. The difference matters most for the validator. By 6.4's "A user's method", it is the one check that a user's method gets.

**Scenario.**
- The person makes the governance change and approves at M3-S3, as `docs/notes/promise-v1-summary.md` asks.
- A user's method then goes through `achates extract`. The only check of its IR is the validator.
- 6.4 tells the user that the validator was built as trusted code and reviewed adversarially. In fact the builder wrote its rules at M1 (`38026a2`, "validator (27 rules)") and extended them at M1-T1c and M2-T1b, and no reviewer has tried to break them.

**A smaller point in the same place.** Section 6 and the 6.4 row both say "a strong model".
- PLAN §11.2 lists the trusted builder as "Mid (`sonnet`, xhigh effort; decision M0-decide)", and the tiers in `agents/models.toml` call `sonnet` "mid".
- Decision "M0-decide" item 1 says that the person rates Sonnet 5.5 at the strong tier.

Citing that decision beside "a strong model" would keep the sentence true whichever source a reader checks. This part is clarity only.

**What would close it.** Either of these:
- **A review of `frontend/ir` as it stands**, after the governance change and before M3-S3. It would run the reviewer prompt over the whole module, and file fixtures for what it finds, as for a trusted branch. The row is then true when it binds.
- **Or two sentences in 6.4:** "From the governance change of decision "M3-T9d", a change to `frontend/ir` is built and reviewed as trusted code. Its code up to that change (M0 to M3-T1b) was built as untrusted code, and no review has judged it." The person then approves knowing this. P1 (the revised §13 list, revision note 4.4) would need the same qualification.

### S26. Two bullets of standing condition 1 say nothing about a missing class (B)

**Where.** `assumptions.md` 3, condition 1:
- "The classes the code names": "Each class that a symbolic reference of a lifted method resolves to (JVMS §5.4.3: ...) resolves."
- "The classes that linking loads": "Each class that the JVM loads to link an analysed class that the activation uses, before the activation or during it, is a class of the JDK, or has the same bytes as the class file of that name on the class path given to Achates".
- `plan/M7.md`, "Carried from M3-T9d", repeats the second.

**Problem.** Both bullets quantify over classes that exist on the JVM's side: a class that a reference resolves to, or a class that the JVM loads. A class that is missing at run time is neither. The JVM tries to load it, the loader finds nothing, and resolution fails with `NoClassDefFoundError` (JVMS §5.3, §5.4.3.1). No class was loaded and none was resolved to, so neither bullet has anything to apply to, and both hold.
- *The second bullet.* Its own example says the opposite of its words: "Run without `Derived.class` ... Such an execution is outside A."
- *The first bullet.* Read literally, it is a tautology: a class that a reference resolves to has resolved. In round 2 I read it as "each class that a reference names resolves", and I closed the first half of S2 on that reading.
  - Since this revision, "Resolution" (condition 2) catches a missing class when the lifted method names one of its members, because the reference to the member then fails to resolve.
  - What is left is a class reference with no member: from M4, a `checkcast`, an `instanceof` or a catch type that names a class that Achates did not read.

**Scenario** (P7 of round 2, without `Derived.class`).
- `B`'s verifier tries to load `Derived`, and fails. `A.m(3)` throws `NoClassDefFoundError: Derived`.
- The JVM loaded no class named `Derived`, so "the classes that linking loads" holds.
- `A` and `B` are the bytes that Achates read, and every class that lifted code names resolves.
- By the words, every condition of A holds, and the model's `ok 8` is a counterexample. By the example, the run is outside A.

**What would close it.**
- Second bullet: "Each class that the JVM loads, or tries to load, to link an analysed class that the activation uses ... is found, and is a class of the JDK or has the same bytes as ...".
- First bullet: "Each class that a symbolic reference of a lifted method names (...) resolves, to an analysed class, a class of the JDK, or a class of the Kotlin standard library."
- The same change to the line in `plan/M7.md`.

### S27. `licenses.md`: "and no others" ignores license files inside a jar's class directories (B, from M7)

**Where.**
- `licenses.md` 2, "A class file in a jar": "So the license files that cover a class file in a jar are those at the jar's root and in its `META-INF/` directory, and no others."
- `plan/M7.md`, "Carried from M3-T9d", repeats it.

**Problem.** A jar that bundles another project's classes (a shaded or relocated dependency) can keep that project's license file beside those classes, in the class directory. The general rule ("those in the file's own directory, else the nearest ancestor directory that has one") would find that file. The jar rule's "and no others" ignores it:
- If the jar's root or `META-INF/` has a license file, that file covers the bundled classes too, and their own license is never read.
- Rule 3 does not catch it either. It reads README, `COPYRIGHT` and `NOTICE` files, the manifest and the `pom.xml` files, and never a license file.

So bundled code under a license that is not on the list is taken under the jar's license. This happens unless the shading kept the bundled project's `pom.xml`, or a `NOTICE` names its license. Taking such code is the outcome that `licenses.md` exists to prevent.

**Scenario.**
- *A real layout* (probe P8). `kotlin-compiler-embeddable-1.9.24.jar`, in this machine's Gradle cache, keeps `org/jetbrains/kotlin/com/intellij/util/lang/fastutil/LICENSE.txt` beside five class files of the relocated fastutil. The file holds the Apache-2.0 notice, "Copyright (C) 2002-2020 Sebastiano Vigna". The jar has no license file at its root or in `META-INF/`. Under the text, the fastutil file covers nothing, and the whole jar is skipped. Here the outcome is safe.
- *The same layout under a root license.* Take a `lib.jar` with:
  - `META-INF/LICENSE` holding the MIT text;
  - `com/x/shaded/y/LICENSE` holding the GPL-3.0 text, beside the shaded classes;
  - no `pom.xml` for the shaded library.

  Rules 1 to 3 hold with MIT for every class file, the shaded ones included, so the text takes GPL-3.0 code as MIT. With the general rule added, the shaded classes are `MIT AND GPL-3.0` (rule 4), and the jar is skipped.

**What would close it.** "The license files that cover a class file in a jar are those at the jar's root and in its `META-INF/`, together with those that the general rule finds inside the jar: in the class file's own directory, or in the nearest ancestor directory in the jar that has one." Make the same change to the line in `plan/M7.md`.

### S28. Two writes from outside that race with each other before the entry (C)

**Where.**
- `assumptions.md` 1, "A write from outside" (what *ordered with the activation* means).
- `assumptions.md` 1, "Entry", "More than one thread": "So each value that the activation reads is fixed."
- `unshared(p)` point 3, and part 3 of `extracted_constants`.

**Problem.**
- *Ordered with the activation* asks that each write from outside be ordered with the activation by happens-before. It asks nothing about two writes from outside to the same element.
- Suppose two such writes are not ordered with each other. JLS §17.4.5 lets a read r observe a write w when r does not happen-before w and no write w′ to the same variable comes between them (w happens-before w′, and w′ happens-before r).
  - Both writes happen-before r, and neither happens-before the other, so neither comes between the other and r.
  - So two reads of one element, on one thread, may see the two writes in either order. The memory model does not make plain accesses coherent.
- Point 3 holds, and "each value that the activation reads is fixed" is false.

**Scenario.**
- T2 runs `a[0] = 5` and T3 runs `a[0] = 7`. Each then calls `latch.countDown()`.
- T1 runs `latch.await()`, then `d(a)`, where `static int d(int[] a) { return a[0] - a[0]; }`.
- `CountDownLatch` gives both writes a happens-before edge to the entry. So each write is ordered with the activation, and point 3 holds.
- The memory model allows the two reads to see 5 and then 7, so `d` can return −2. The model gives 0.
- As with S24, HotSpot would not show this, but the memory model allows it.

**A second point in the same place.** Point 3 speaks of "an object reachable from p", and does not say when. `fp(p)` is taken "at entry", but "Path, reachable" names no moment.
- Read "at entry", the point does not cover an array that the activation allocates and stores into `p[0]`. Another thread could read `p[0]` racily and write into that array, and point 3 would still hold.
- Read "when written", it covers that array. The "More than one thread" sentence needs this second reading.

**What would close it.**
- In "A write from outside": "It is *ordered with the activation* when it happens-before the activation's first action, or the activation's last action happens-before it, and it is ordered by happens-before with every other write from outside to the same variable." The writes to each such variable then form one chain, and each read sees the last write before it in that chain (JLS §17.4.5).
- In point 3, and in "A write from outside": "reachable from p at entry or when it is written".

### S29. Two summaries leave out a case of what they summarize (C)

**Where.**
- `same-behavior.md` 1: "or a class that the activation needs initialized does not become so (its initializer fails, or the class was erroneous already; `clinit_ok`), the execution does not satisfy A".
- `soundness.md` 3.1, the bullet on `clinit_ok`: "So each class that the activation needs initialized must be initialized already, or become so without error".
- `same-behavior.md` 1: "it *diverges*: it never returns or throws, and takes infinitely many steps."

**Problem.**
- *The second case of `clinit_ok`.* Its second case is "the activation's own thread is initializing it (JVMS §5.5, step 3)". In that case the class is not yet initialized, and it does not become initialized when it is needed: the JVM goes on with it uninitialized. Both summaries leave this case out, so they say "not in A" where `clinit_ok` says "in A". `assumptions.md` governs "satisfies A", so a careful reader resolves it, but the package gives two answers.
- *Diverges.* `assumptions.md` 1 and `soundness.md` 3.3 define divergence as "infinitely many steps on the activation's thread". `same-behavior.md` 1 says only "infinitely many steps". A run whose thread waits forever while other threads keep running also takes infinitely many steps. The next sentence points to "Execution", which settles it.

**Scenario.** This needs only static calls on `int` (M3):
```java
class K { static int X = f(1); static int f(int x) { return g(x) + 1; } static int g(int x) { return 2 * x; } }
```
- `K`'s initializer calls `f`. Take `m` to be `f`.
- `f` calls `K.g`, which needs `K` initialized. `f`'s own thread is initializing `K`, so the JVM goes on (step 3).
- `clinit_ok` holds by its second case, so the execution is in A. `f(1)` is 3 on both sides.
- By `same-behavior.md` 1 and `soundness.md` 3.1, `K` does not become initialized, so the execution is not in A.
- Nothing is false here, since both sides give 3. But the package gives two answers to whether the execution satisfies A.

**What would close it.**
- `same-behavior.md` 1: "or `clinit_ok` fails (an initializer fails, or the class was erroneous already)".
- `soundness.md` 3.1: "must be initialized already, be in initialization by the activation's own thread, or become so without error".
- `same-behavior.md` 1: "and takes infinitely many steps on the activation's thread".

## Where this meets the reviewer's round 3

I saw only the start of `STATUS.md`'s line for the reviewer's round 3: N1 to N6 closed, and N7, that 6.4 does not list `jackson-core`.
- **N7** is about which parts 6.4 lists. S25 is about how the part that 6.4 lists first was built. They are separate points on the same table, and neither covers the other. I did not reach `jackson-core` on my own reading, and I do not count it.
- I have not seen the reviewer's other round-3 findings, if there are any.

## The PLAN edits

I read P1 (revised) and P6 in section 4.4 of the revision note. Neither conflicts with what I found, and none of S25 to S29 needs a PLAN edit.
- If S25 is closed by text rather than by a review, P1's "Trusted" list should carry the same qualification for `frontend/ir`.
- A note for M3-T1a, outside the promise: its task text has A7 say that "`clinit_ok` is about the initializers that the activation starts or waits for". That is the M3-T9c wording. The word now speaks of each class the activation needs initialized, an erroneous one included.

## Probes

- **P2b, P6, P6b, P7** (round 2): not rerun. They test the pinned JVM, which has not changed. This round runs their outcomes against the revised text (above). `docs/reviews/promise-v1-second-r2.md` describes them.
- **P8** (S27): `unzip -Z1` over the 52 jars in `/cache/gradle/caches/modules-2`, source jars left out. It lists the license, `COPYING`, `NOTICE` and `COPYRIGHT` files that are neither at a jar's root nor directly in its `META-INF/`. There is one hit: `kotlin-compiler-embeddable-1.9.24.jar`, `org/jetbrains/kotlin/com/intellij/util/lang/fastutil/LICENSE.txt` (Apache-2.0 notice, five class files beside it). That jar's root and `META-INF/` hold no license file; `META-INF/MANIFEST.MF` is its only metadata there.
- **History** (S25): `git log -- frontend/ir` shows six commits, each with `Role: builder`. The quotation is from `docs/reviews/M2-T1a.md`, line 8.
- **S28**: no probe. The behaviour comes from the memory model, and HotSpot on this machine would not show it, as for S24.

## Tried, and it held

- **Each round-2 scenario** against the revised text (above).
- **Mixed Achates revisions.** Take `achates extract` at one revision and `achates check` or `achates lean` at another. `docs/ir-spec.md` 0 says that a change in what a valid document means changes the schema version. A construct added later is reserved for an earlier validator (section 8). So a mixed run either means the same thing or is refused. Section 1's "the same revision" for `AchatesExec` covers the rest.
- **A class that another thread initializes during the activation**, which the activation neither starts nor waits for. When the activation needs the class, it is initialized, so `clinit_ok` holds.
  - A static field of it then has no anchor, and part 3 of `extracted_constants` fails on that initializer's writes. So the execution is outside A (M5).
  - The model would be right on such an execution, so this narrows the claim without hiding a counterexample.
- **A wait that never ends for another thread's initializer.** The run is not an execution, and `clinit_ok` fails too. The two texts agree.
- **An initializer that the activation starts, and that loops forever.** The activation's thread takes infinitely many steps, but the initialization never completes, so `clinit_ok` fails. Outside A, as it should be: the model returns.
- **A constructor entered through `super(...)` from a subclass's constructor** (M4). JVMS §5.5 step 7 initializes the superclass first, so "Entry" holds.
- **"Resolution" on a later JVM.** A JDK method that resolves to another member on a later JDK puts the execution outside A. This narrows the claim and opens no gap.
- **Static fields that only an external's own code reads** (the `Integer` cache, say). Part 3 of `extracted_constants` does not cover them, but standing condition 2 fixes the external's outcome.
- **`clinit_ok`'s second sentence** for an initializer on another thread that the activation waits for, and that wrote an argument before the entry. The execution is outside A. That is narrower than needed, and opens no gap.
- **The per-execution reading and "diverges"** across `soundness.md` 2, 3.1, 3.3, 3.4 and 4, `assumptions.md` 1 and 3, and `same-behavior.md` 1 and 5. They are consistent, apart from S29.
- **`closed_world`'s "directly or not"**, against the M6 example `C extends A`: `C` is outside, as the text says.
- **The jar license rule** against `commons-codec`, `commons-compress`, `commons-lang` and `junit-platform-commons`, as listed under S22.

## Fixtures

None filed, as in rounds 1 and 2. The findings are about the promise's text. The probes test the JVM and a jar's layout, not Achates. No gate was run: this step changes only `docs/reviews/` and `STATUS.md` (decision "M3-T9d", item 10). The hook runs `make t0`.
