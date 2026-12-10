status: findings for the person (promise v4, round 15, second opinion; no approval or rejection)

# M6-P1 — promise v4, second opinion, round 15

2026-10-14. Reviewed `fa50d446`, limited to round 15: `git diff 56245b50 HEAD -- docs/promise/`, summary section 21 and its marked antecedents, decision **M6-P1, round 15**, and the round-15 marks in the runner task's part 6. Read runner source at **`39788278`** in my own `git archive` copy under `build/p1-r15-second/runner`; that branch was not changed.

**Independence.** Read my round-14 second opinion, the permitted architect/second-opinion STATUS entries and Needs-a-human entries, and hash/date history without subjects. Summary 21 supplied the other review's **round-14** topics: the signal between calls, records in multiple stores, authentic versus foreign records and images made through route 2, `XFS_IOC_SWAPEXT`, module-test stores, and the runner branch's movement. The permitted architect entries and decision repeat those topics. **I read none of the other reviewer's package reviews, no round-15 result of that reviewer, and no `build/p1-r*-review/` source.** Archiving a revision did not entail opening its review files. The runner note read was its round-14 store-assertion census, needed to check 21.6.

**Property.** Every execution in A must agree with its accepted method's model under the complete outcome relation. Round 15's operational descriptions and approval list must preserve that boundary, state the remaining machine/store obligations accurately, and describe the existing runner without changing its mechanisms or tests.

**Result.** The targeted repairs for **N25, N26 and N27 are present**. I found no new in-A model mismatch or unnamed image-write route. There are wording findings **N28–N32**, principally in the new approval list, and a plain-words observation **O15**. These do not call for changing the runner's code, plants, caps or acceptance. The person decides.

## 1. The three changed passages and the previous notes

**N25:** section 5's changed-image example now carries both exceptions. Summary 20.3's F2 correction, 18.3's mark, 21.4 C5, and the plan's “by a record that the runner wrote” distinguish a stored pin from evidence that a runner actually hashed the bytes. Route 2 is no longer restricted to an installation by root. I checked the archived `JdkImage.checkWithRecord`: rule, key, pin-valued record lookup, otherwise hash and equality before write. A foreign pin record need have no successful-hash history. The new C2/D1 short forms still need the same qualification: N32 below.

**N26:** the plan now says “left”, explicitly limits the comparison to final contents, and keeps successful runs outside the refused-run class. C15 states the transient-write limitation. The archived two amended helpers compare the complete file-path/byte maps with a separately generated, one-pin-file tool-only reference; the census classifies successful-result tests separately. That matches the amended text. It does not prove absence of a transient publication or a concurrent read; the round-14 counterexample remains a limit expressly acknowledged here, not a reason to introduce a new test this round.

**N27:** C12 and the corrected signal gloss keep both **the pinned JVM** and a state change **outside the JVMS**. The previous other-JVM witness scenario is therefore no longer excluded by those short forms. Killing an idle worker ends no method execution; killing a call before it completes supplies no outcome. The new promise to restart has one missing limit, N28.

**What keeps the key.** The new class of changes includes root and rights already granted beyond owners and modes, with examples rather than an exhaustive list. I independently read Linux 6.14's [`xfs_ioc_swapext`](https://github.com/torvalds/linux/blob/v6.14/fs/xfs/xfs_ioctl.c) and [`xfs_swap_extents`](https://github.com/torvalds/linux/blob/v6.14/fs/xfs/xfs_bmap_util.c): the former checks read/write descriptors without a new capability check, and the latter checks the submitted times and swaps extents without assigning new modification/change times. There are ordinary operation preconditions too, including compatible files, the same mount and the full equal-sized range; I read “asks only” as the authority requirement, not as a claim that arbitrary descriptors suffice. A descriptor retained across an ownership/mode change is already route 1. This was source inspection, **not an XFS experiment**; no installed image was changed.

C6's “every record of that state, in every store” addresses the multiple-store lifetime issue. Deleting one store is not enough, and the text makes the machine obligation the practical alternative. No additional image-write route emerged from these changes.

## 2. N28 — the signal sentence promises restarts past the existing failure cap

Section 5 now says the runner “starts another JVM for the calls after it”. Conformance does that only while its failure allowance remains. At `39788278`, `BatchProcess.MAX_FAILURES` is 3; after the fourth crash/timeout, the remaining rows are **not run**, and `Harness` uses that cap. This is intentional existing behavior, not a defect to repair by removing the cap.

**Measured scenario.** An unmodified archived `BatchProcess.runJvm` ran a small protocol child on the checked pinned JDK, with image-record caching disabled. A separate parent thread sent `SIGKILL` after each child announced that it was handling a row and then spun without replying. The final row would reply normally:

| Input pattern | Recorded result | Whole probe wall time |
|---|---|---:|
| One killed row, then a normal row | One crash, then the normal reply; no unattempted row | 0.545 s |
| Four killed rows, then a normal row | Four crashes, then `not run`; `stoppedAfterFailures=4` | 0.573 s |

The batch portions took 122 and 197 ms respectively. These are protocol probes, not accepted-method differential runs or a full conformance suite. The archived source also shows that a crash prevents an operation from passing. The no-outcome/no-pass part survives; the unconditional continuation does not.

**Wording remedy:** say that subsequent calls use a new JVM **if the runner continues**, subject to its existing failure cap. Keep the distinction between a call and the whole run. This changes no test or implementation requirement.

## 3. N29 — B3 loses the “other bytes” qualification

B3 says that a JDK/library class that is patched or supplied from a boot/system class-path entry puts the execution outside A. The governing *Platform classes* text instead permits the pinned class-file bytes **wherever they were read** and says that the condition is how the class was made, not the mechanism or place. Its exclusion examples are of a class that is not that version's own. The mechanism alone is insufficient. B1's short form should likewise retain the qualification for redefinition/retransformation with other bytes.

**Concrete program:** `static void fill(int[] a) { java.util.Arrays.fill(a, 7); }`, on `[0, 1]`. I copied `java/util/Arrays.class` from the installed pinned JDK's `java.base.jmod` into scratch, verified byte equality, and ran with `-Xshare:off --patch-module java.base=<scratch patch>`. Both plain and patched runs produced `[7, 7]`; the patched run reported the scratch file as the class resource. The runs took **0.035 and 0.051 s**. The ordinary checker accepts this method.

There is no changed class content here, no recording, and no relevant changed external behavior. Other standing conditions can hold. B3's literal reading excludes it, while the promise permits it. This is an overstatement of a **v2 correction**, not a newly discovered unsound execution: retain B3's “corrects v2, narrower” label for the genuinely changed-content cases and qualify the short form accordingly.

## 4. N30 — B8 excludes old builds even when they extracted on the pinned JDK

B8's practical sentence says that a document extracted “by an Achates from before that check” has no claim. `soundness.md` section 1 excludes a document written **on another JVM**, with a pre-check build as an example of how that could happen. It does not exclude every document of a pre-check build. The condition is the extraction JVM, not the mere presence of the enforcement code.

**Concrete scenario:** run an older Achates on `/opt/java/openjdk/bin/java`, extract `static int inc(int x) { return x + 1; }`, check that same document, and generate/build its package against the same Achates revision. Its extraction JVM is the pinned one. B8's extra disjunct would nevertheless discard its claim.

For a small realization, the checkout's installed CLI lacks `JdkImage` in its verify jar. Launched explicitly by the pinned `java`, it extracted and accepted `inc`, the `fill` above and `allocate` below: **three methods, three accepted**. Extraction and checking took **0.276 and 0.242 s**. The generated-package step is part of the scenario, not something this probe built. The commands have no cache option in this older CLI; each had a scratch `ACHATES_CACHE`. Initial attempts with `--no-cache` were refused as unknown options and did no extraction.

**Wording remedy:** keep “a document extracted on another JDK, including one made there by an older build”. Making the older-build exclusion categorical would be an additional narrowing not present in the promise or 20.5 item 8.

## 5. N31 — B12 turns one known example into the whole extra scope

B12 says that the second way admits an execution that the first does not **only on arguments the pinned JVM cannot build**. *Another JVM*, “What they rest on, and what they cover”, gives the broader condition: the pinned JVM has **no execution in A** on the same abstracted arguments. Unbuildable arguments are one sufficient reason, not the definition of that condition.

**Concrete program:** `static byte[] allocate(int n) { return new byte[n]; }`, with `n = 2147483646` (`Integer.MAX_VALUE - 1`). The input is a readily buildable `int`. The ordinary checker accepts the method. On the pinned JVM this allocation throws `OutOfMemoryError: Requested array size exceeds VM limit` (measured under `-Xmx64m`, in both boundary probes above); returning the array prevents an implementation from simply eliding the allocation as an unused result.

Consider another JVM that meets the second way, can allocate that length, and has enough memory for this run. It can return the fresh zeroed array with all word conditions, including `no_oom`, satisfied. The [JVMS `newarray` instruction](https://docs.oracle.com/javase/specs/jvms/se21/html/jvms-6.html#jvms-6.5.newarray) permits this positive length. Its model outcome and shape are the ordinary fresh array. On the pinned implementation the requested array exceeds its stated VM limit, so there is no pinned execution in A of this method on those arguments; the first way supplies no witness. The second can apply even though the **input** is buildable.

The other JVM is a semantic scenario, not an installed implementation I measured, and I did not allocate a multi-gigabyte array or execute the Lean model. The observation is about the summary's stronger “only”, not a change to the existing general second-way definition. Use that definition in B12; distinguish its unbuildable-input example from an exhaustive claim. Its “not a change of v2's meaning” label need not change merely to correct this summary.

## 6. N32 — C2 and D1 repeat unconditional image guarantees

C5 correctly gives the foreign-record and key-preserving-change exceptions. B8 expressly points to C5. But C2 still says “only the pinned JDK runs, another image runs only after a person adds its hash”, and D1 says that from the merge `achates` refuses any other image. Neither sentence carries the exceptions or points to C5, despite being part of the new self-contained approval list.

**Concrete scenario:** an image with different bytes passes the ownership/mount rule; the user plants the pin under its metadata key before any successful hash. `checkWithRecord` accepts that record and the tool can launch/extract without anybody adding another hash. This is N25's already acknowledged residual case, explicitly allowed by C5/C7 and by both promise clauses. A key-preserving change after a genuine hash is the other case. No new plant or installed-image change is needed to show the contradiction between these short forms and the rule they summarize.

The list as a whole contains the necessary obligations; this is **not an omitted route**. But the practical guarantee in C2 and the final operational guarantee in D1 should say “subject to C5–C10” or otherwise retain those limits, as B8 does. They must not be read as further guarantees obtained by approving v4.

## 7. Coverage of the approval list and O15

I traced all of 21.4 against the text, 20.5 and 20.6:

- A1–A3 retain the node row, library models, and the person's package-origin condition with (C). B0/B5 retain the other-JVM witness qualification; it must also govern a short form of A3 on another JVM, since *Another JVM* explicitly places that condition on the pinned witness in its first way.
- B1–B8 correspond to 20.5's eight correction classes. Apart from the overstatements above, I found no mislabeled new correction. B9–B11 retain the all-method scope, “together”, and the re-dumped archive choice. B12 needs the broader predicate in N31.
- C1–C4 describe the launch/check/cache choices; C5–C14 retain authentic-record history, the whole record lifetime in every store, the three system routes, debugger/counter/pipe/signal/store interference, the deferred in-JVM-code census, and the completion/value distinction. The census qualification in C13 is present. Read C1's shell sentence as the stated environment isolation, not immunity to the interference C8–C12 expressly leave open. Likewise C6's practical “ordinary installs and writes” remains subject to its explicit old-kernel/same-tick exception.
- C15 carries the final-store comparison and its limit. D1–D5 retain the merge/recomputation order, waiting tasks, PLAN edits, coarse case 3, deferred census, earlier answers and the text for approval. No separate obligation category from 20.6 is absent, beyond the qualifications identified above.

**O15 — C16 is not wholly self-contained, and its common rationale is too broad.** It calls three alternatives “the reviewer's three ways” without saying what they were. 20.6/20.8 name them: read each judged path's attributes once; use one record store per run; project cost using part 6's actual key and stores. A person should not have to find another list to know what is being left out.

Also, “each would close a route … or cut a cost” is unsupported for at least the projection, which measures a cost, and the option to delay the tool's record until a selected home is judged. In the concrete refused-home case, the delayed record would still represent the same successful tool-image check; the plan says the alternative gains no guarantee and can force another full hash after a refusal/kill. It does not close a stated attack route or reduce that cost. Say that these were considered and deferred for their individual reasons, and spell out the three unnamed alternatives. This is a plain-words/decision-summary observation, not a request to take an option or rerun a gate.

## 8. Runner implications, probes and validation

Read the archived `BatchProcess`, `Harness`, `Worker`, `JvmRunner`, differential path, `EvidenceJvm`, `JdkImage`, store selection, the two amended refused-store helpers and their census. The round-15 plan marks do not change an algorithm, key, order, plant or acceptance. The full rule still precedes record lookup; only a matching pin record avoids hashing; the selected-home check follows the successful tool check. The census already distinguishes successful runs. N28 asks that prose acknowledge the existing cap, **not that the runner change it**. N29–N32 and O15 are changes to short forms. Thus 21.6's no-new-build/test-work conclusion holds; no runner revision or gate rerun is requested by this review.

Scratch: `build/p1-r15-second/` holds the archive, `probe/` sources, compiled classes, per-command JSON/timings, the exact-byte patch, IR/manifest, provenance record and independently retrieved Linux source. The archive's full offline CLI build could not resolve its uncached pinned Kotlin dependencies (about 6 s); instead, I compiled the **49 unmodified archived Java sources** of `verify`, `value`, `conformance` and `jvmrun` against the checkout's installed dependency jars in **1.508 s**, with the archived pin resource, and compiled the probe drivers in **0.584 s**. These are targeted source/protocol checks, not a successful full build of that branch. The acceptance check for the three example methods used the pre-check CLI deliberately for N30, not an asserted complete archived CLI build.

Every Achates probe process had a scratch `ACHATES_CACHE` under this directory. The batch library probe additionally selected `JdkImage.recordStore(null)`; the older extract/check commands accept neither `--cache` nor `--no-cache`. No probe used the shared result store. No installed-image file, other worktree, runner branch, product source, fixture, golden or promise file changed. API/spec observations are recorded in this review within the reviewer allowlist.

`make check-promise` fails exactly the three unapproved drafts, as expected. Foreground **`make t0` passed** with the container's own `ACHATES_CACHE`: **4.6 s wall**, **5.0 judged CPU s / 120 s share**, **f1.00**, **Q2/1**, all steps ok; the normal commit hook runs it again. No gate, T1/T2 or review set was run or filed, as this round's specific brief requires. No trusted implementation path changed, so no implementation review request is needed.

The **round-15 second-opinion step is complete**. Parent M6-P1 remains in progress for disposition, any revision, human approval, the runner prerequisite and post-approval acceptance. Nothing is pushed.
