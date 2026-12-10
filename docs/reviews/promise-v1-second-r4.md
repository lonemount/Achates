status: findings for the person (neither approved nor rejected; PLAN §11.7)

# Promise package v1: second opinion, round 4, quick check (M3-T9e)

**Role:** promise-second-opinion, with the reviewer prompt (`agents/models.toml`). 2026-10-03, branch `M3-T9e` at `0eb2cac`. Round 3 is `docs/reviews/promise-v1-second-r3.md` (S25 to S29). This quick check asks one thing, as `plan/M3-tasks.md` (M3-T9e) says: is each of S25 to S29 closed by the text? It looks for no new findings, files no fixture, and runs no gate.

**Read:**
- `git diff M3-T9d...M3-T9e -- docs/promise/`, and the drafts where the diff touches them: `assumptions.md` 1, 2 and 3; `licenses.md` 2 in full; `same-behavior.md` 1; `soundness.md` 3.1, 6, 6.1 and 6.4;
- my round-3 file;
- `docs/notes/promise-v1-revision.md`: the lead of section 5, and sections 5.2 to 5.4. Not 5.1, and none of the earlier sections;
- the M3-T9e amendment and the M3-T9e, M3-R2 and M3-S4 sections of `plan/M3-tasks.md`; the lines of `plan/M5.md` and `plan/M7.md` that 5.2 says follow the text;
- for S25: decision "M0-decide" item 1, PLAN §11.2's table, `agents/models.toml`, `git log` of `frontend/ir` on `main` and on `M3-T1a`, and the lines of `docs/notes/promise-v1-summary.md` that speak of 6.4 (a grep).

**Not read:** `docs/reviews/promise-v1.md`, `promise-v1-r2.md`, `promise-v1-r3.md` and `promise-v1-r4.md`, and section 5.1 of the revision note.

**What this check saw of the first review:**
- A grep of `STATUS.md` for the task id showed the first 600 or so characters of the line for the reviewer's quick check. It says that N7 and N8 are closed by the text, and names the changes, a phrase each. I read no further.
- The diff holds the changes for N7 and N8 (the `jackson-core` row and the `kotlin-metadata-jvm` cell in `soundness.md` 6.1 and 6.4, and the dotted suffix of a license file's name). I did not judge them. I read the `jackson-core` row only where it meets S25: it changes the table's count from four to five.

## Summary

All five are closed by the text.

| # | Sev | Round-3 finding | Round 4 |
|---|---|---|---|
| S25 | B | `soundness.md` 6.4 says that `frontend/ir` is built as trusted code; none of its code was | **Closed**, both ways that round 3 offered. 6.4 now gives the module's history, and M3-R2, a planned task, reviews all of it before M3 closes. The smaller point (the trusted builder's model) is closed too |
| S26 | B | Two bullets of standing condition 1 say nothing about a missing class | **Closed.** Both bullets now quantify over attempts, and a class that is not found breaks each. P7 without `Derived.class` is outside A by the words |
| S27 | B | `licenses.md`: "and no others" ignores license files inside a jar's class directories | **Closed.** Round 3's `lib.jar` is skipped, and the text gives it as its example |
| S28 | C | Two writes from outside that race with each other before the entry; when "reachable from p" is evaluated | **Closed**, a little wider than proposed, and rightly so |
| S29 | C | Two summaries leave out a case of what they summarize | **Closed** |

## One by one

For each: what the text now says, and round 3's scenario run against it.

1. **S25 (B), closed.**
   - *The text.* The row in 6.4 reads: "**as trusted code**, from the person's governance change; its code from before the change was built as untrusted code, and M3-R2 reviews all of it (below)". The paragraph "How `frontend/ir` is built" says:
     - it becomes trusted code by the governance change, which the operator applies right after M3-T1a merges;
     - from the change, a change to it is built and reviewed as PLAN's list is;
     - its code from M0 to M3-T1b was all built as untrusted code, and no review judged it as trusted code;
     - M3-R2 reviews all of it, with fixtures, before M3 closes.

     The sentence that round 3 quoted ("Being trusted code, `frontend/ir` gets the review that PLAN's list gets") is gone.
   - *Against the history.* `git log main -- frontend/ir` shows six commits, and `git log main..M3-T1a -- frontend/ir` shows two more, M3-T1b's (`b0c4eea`, `131502a`). Each has `Role: builder`. So "all built as untrusted code" is true of the code as it stands.
   - *Against round 3's scenario.* A user who reads 6.4 at the approval learns that the validator was built as untrusted code, and that its review is still to come. The text claims nothing that has not happened.
   - *The review.* Round 3 asked for the review before M3-S3. The person chose "before M3 closes", and the text says that, so it is true when it binds. M3-R2 is a task in `plan/M3-tasks.md`, with its request, its targets (the reader with Jackson's parser under it, the writer, the validator, the records) and its acceptance. M3-T15a waits for it, and M3-S4 does not close M3 without it.
   - *For the person.* `docs/notes/promise-v1-summary.md` says the same, and says that M3-R2 need not be done by the approval.
   - *The smaller point.* Section 6 now says: "by the trusted builder, on a model that the person rates at the strong tier (decision "M0-decide", item 1; PLAN §11.2 calls it mid), and with an adversarial review by the reviewer, on a model that wrote none of it". This matches its three sources:
     - decision "M0-decide", item 1, "The person rates Sonnet 5.5 at the strong tier";
     - PLAN §11.2, "Mid (`sonnet`, xhigh effort; decision M0-decide)";
     - `agents/models.toml`, where the reviewer is on `fable` and `builder-trusted` on `sonnet`.

     6.4 points to section 6 and no longer repeats "a strong model".
   - *Around it.* With the `jackson-core` row, the count is five everywhere: in the lead of section 6, the lead of 6.4, the table, "the differential run tests all five" and "rests on these five".
   - *P1.* 5.4 gives P1 no qualification about the module's history: §13 says what is trusted, §11.2 says how, and 6.4 gives the history. My round-3 remark asked for the qualification only if S25 were closed by text alone. It is closed both ways, and `soundness.md` quotes §13 as written either way, so I agree.
2. **S26 (B), closed.**
   - *"The classes the code names."* "Each time the JVM resolves, for the activation, a symbolic reference of a lifted method to a class ..., the resolution succeeds: the JVM finds the class, and it is an analysed class, a class of the JDK, or a class of the Kotlin standard library. A class that the JVM does not find breaks this bullet". The bullet now quantifies over resolutions, not over classes, and a failed resolution breaks it.
     - The case that round 3 left over was a class reference with no member (from M4: `checkcast`, `instanceof`, a catch type) that names a class Achates did not read. If the class is missing, its resolution fails, and the run is outside A.
   - *The form.* "Each time ... for the activation" differs from my wording. The reason in 5.2 holds: a reference that the run never reaches is never resolved, and the bullet asks nothing of it. I checked a reference that was resolved before the activation, by an earlier call. JVMS §5.4.3 says that a later attempt succeeds trivially with the same entity, and that one that failed fails again with the same error. So the activation's use is still a resolution in the bullet's sense, and the earlier outcome is the one judged.
   - *"The classes that linking loads."* "Each class that the JVM loads, or tries to load, ... is found, and it is a class of the JDK or has the same bytes ...". The bullet adds: "A class that the JVM tries to load and does not find breaks this bullet". The `Derived` example now says that the verifier tries to load `Derived`, and that the JVM does not find it.
   - *Against P7.*
     - Without `Derived.class`, the run is outside A by the words, and the words agree with the example.
     - With a `Derived` that no longer extends `Base`, it is outside A as before.
     - With the same classes as L12's, a `VerifyError` stays inside A, unchanged.
   - `plan/M7.md`'s line follows: "loads, or tries to load ... is found ...; a class that is missing puts the run outside A".
3. **S27 (B), closed.**
   - *The text.* The files that cover a class file in a jar are those at its root, those anywhere below its `META-INF/`, and those that the general rule finds inside the jar: in the class file's own directory, or else in the nearest ancestor directory in the jar that has one. "No others". All of them apply together (rule 4).
   - *Round 3's `lib.jar`* (an MIT `META-INF/LICENSE`, a GPL-3.0 `LICENSE` beside the shaded classes, no `pom.xml`). The shaded classes are covered by both files, so `MIT AND GPL-3.0`. Rule 4 takes them only if both are listed, and GPL-3.0 is not, so the jar is skipped. The text gives this case as its example.
   - *P8* (`kotlin-compiler-embeddable-1.9.24.jar`). The fastutil `LICENSE.txt` covers the five class files in its directory. No file covers the jar's other class files: its root and `META-INF/` have none, and their own ancestors do not include that directory. So rule 1 skips the jar, as before.
   - *Wider than asked.* A license file anywhere below `META-INF/` covers every class file of the jar, the jar's own included. That can only add a license to an `AND`, so the jar is skipped more often and never taken more often. Rule 3's places widen the same way.
   - `plan/M7.md`'s line follows.
4. **S28 (C), closed, a little wider than proposed.**
   - *Ordering of writes.* "A write from outside" now has two cases:
     - *before it:* the write happens-before the entry, and it is ordered by happens-before with every other write to the same variable that happens-before the entry, "whoever made it";
     - *after it:* unchanged.
   - *Against round 3's scenario.* T2 writes `a[0] = 5` and T3 writes `a[0] = 7`, each then calls `latch.countDown()`, and T1 awaits and calls `d(a)`. Each write happens-before the entry, and neither happens-before the other. So neither is ordered with the activation, point 3 of `unshared(p)` fails, and the run is outside A. The text says that two such writes on two other threads race.
   - *Wider, and right.* My wording ordered a write from outside only with the other writes from outside. 5.2's case shows that this missed one: T1 runs `a[0] = 3; latch.await(); d(a);`, and T2 runs `a[0] = 5; latch.countDown();`. T1's own write is not a write from outside, so under my wording T2's write met the condition, and `d` could return −2 inside A. "Whoever made it" closes that, and the text has this example.
   - *"Entry".* It now says: "the writes to it before the entry form one chain, and a read sees the last of them, or a write that the activation itself made before the read". I checked this against JLS §17.4.5:
     - every write in the chain happens-before each read of the activation, through the first action and program order, so only the last one has no write between it and the read;
     - a write after the activation comes after the read in happens-before;
     - JLS §17.4.4 puts a default value's write first in every chain.
   - *When "reachable" is evaluated.* As proposed:
     - the `unshared(p)` row: "at entry or when written";
     - point 3: "at entry or when the write is made", with an array that the activation allocates and stores where p reaches it as the example;
     - part 3 of `extracted_constants`: "at its anchor or when the write is made".
   - *Around it.* `soundness.md` 3.1's `unshared` bullet still says only "must happen-before the entry or after the activation". It states what A asks, not all of it, and it does not say that this is enough. So it does not contradict section 1.
   - `plan/M5.md`'s line follows for the chain.
5. **S29 (C), closed.**
   - *The text.*
     - `same-behavior.md` 1: "or `clinit_ok` fails (an initializer fails, say, or a class was erroneous already)";
     - `same-behavior.md` 1: "and takes infinitely many steps on the activation's thread";
     - `soundness.md` 3.1: "must be initialized already, be in initialization by the activation's own thread, or become initialized without error".
   - *Against round 3's `K`.* `f` is entered from `K`'s initializer, and its call of `K.g` needs `K` while `f`'s own thread is initializing it.
     - `clinit_ok` holds by its second case.
     - `same-behavior.md` 1 now defers to `clinit_ok`, and `soundness.md` 3.1 names the second case.
     - The package gives one answer: in A.
   - *No other summary.* A search of `docs/promise/` for "infinitely many steps", "diverge", "needs initialized" and "become so" / "become initialized" finds no other place that leaves out a case. `assumptions.md` 1, `soundness.md` 3.3 and `same-behavior.md` 1 all say "on the activation's thread".

## Fixtures

None filed, as the task asks. No gate was run, as the task asks, and none runs on this branch (decision "M3-T9e", item 10): this step changes only `docs/reviews/` and `STATUS.md`. The hook runs `make t0`.
