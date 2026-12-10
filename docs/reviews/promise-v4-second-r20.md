status: findings for the person (promise v4, round 20, second opinion; no approval or rejection)

# M6-P1 — promise v4, second opinion, round 20

2026-10-14. Reviewed round 20 at `10ec2089`, limited to `git diff 70dea42d HEAD -- docs/promise/`, summary section 26 and its appendix, the round-20 marks in 12.8, 13.6, 20.5, 24.9 and 25.2–25.5, decision **M6-P1, round 20**, and the round-8 runner plan's marked **The pin**. Read my round-19 review, v2's standing conditions on `main`, the governing assumptions §§1/3/5, same-behavior §§2–3, soundness §§1–3/5–7, ownership §1 and PLAN §9. Read the runner at **`b41dd0fd`** in my own archive; `git diff --name-only b41dd0fd dfcb3b6d` confirms that the later head changes only records. This is a promise review, not that runner's implementation acceptance.

**Independence.** STATUS reading was restricted to the authorized architect/second-opinion grep and Needs-a-human entries; history printed hashes and dates only. Summary 26 supplied the other reviewer's **round-19** F1/F2/O1/O2: Windows stack-size truncation, the identity diagnostic, the omitted byte-array/settings qualification and the platform qualification of the heap reservation. Its appendix also reports that reviewer's P6(c) result and AIX observation. The authorized architect entry and decision repeat those topics. I opened none of that reviewer's package reviews, read no round-20 review result, and read no `build/p1-r*-review/` source. Runner code and its specifically requested census were read in my own archive, not another worktree.

**Property.** Every execution in A must agree with its model under the complete outcome relation. Round 20 must identify one pinned build consistently, preserve both ways' conditions and the resource arguments, and describe the runner and the person's approval without strengthening what either establishes.

**Result.** N42's original error is answered: an identity diagnostic can enter the key; it need not be rejected. I found no unintended change of A in the governing promise text and no new model disagreement inside A. Two explanatory findings remain: **N43**, the claim that the resulting identity key cannot recur and necessarily misses; **N44**, B13's unqualified “other bytes” loses the hash's archive exception. The full promise already has that exception. Neither finding asks M6-P1-f1 to build or test anything different. The person decides; this review neither approves nor rejects.

## 1. The one-build definition and A's boundary

The installed `release` names Temurin `21.0.12.1+1`, Linux, `x86_64`, `gnu`. The archived runner has one `[java].image` value, `f1926dd87b4beb18eb3c966d6055d1f720842679ea335348f3f606884902c90e`. Its `JdkImage.pin` reads one value; its hash excludes `*.jsa`. A fresh call of the archived hash on the installed image reproduced that pin in **0.239 s**. No installed file was changed.

The promise's *The JVM* explicitly says “whose bytes, so hashed, differ,” defines the hash's archive exception, and leaves archive classes to *The platform classes*. This gives the following cases without a third, unclassified JVM:

| Scenario | Governing text's result |
|---|---|
| This Linux x64 build, unchanged hashed content | Pinned JVM; its standing conditions apply directly. |
| The release's Windows, Alpine, other Linux architecture or other platform build | Another JVM; its own conditions and one complete way must hold. Sharing the release string is insufficient. |
| This build with a changed hashed file, even an otherwise irrelevant configuration or release-file change | Another image/JVM. The changed file is not itself evidence of a model disagreement; both ways still decide membership. Extraction there has no claim. |
| Different path, ownership or mount arrangement with identical hashed content | Content identity and the operational permission/mount checks are separate. A content match does not establish that the runner will launch it. C3–C5 keep that qualification. |
| Only a class-data-sharing archive changes | Not another JVM merely by that byte change. The archive's classes are judged separately; N44 below concerns the summary, not this definition. |
| The same image on another Linux host, with a different locale, resource limit or C library | No image change is established by those facts alone. The existing platform/defaults, native-effect and system obligations still apply. The new definition does not hash the host or certify those conditions. |

The catch-all “any other” and the hashed-image test cover an unlisted platform or rebuilt distribution too. The old statements that every platform build is pinned are marked as superseded in 12.8/13.6/20.5 and 25; they do not remain competing current definitions. Soundness §1 identifies extraction's build and §7 identifies other builds as unexercised other JVMs. I found no current promise passage that still makes the pin the entire release.

**B13's two directions.** v2's *The JVM* admits SE 21 implementations, and its *Behaviour* refers to `[java]` by release. Under the reading expressly retained from rounds 6/7, a platform build's own JDK supplies that reference. B13 now supplies this one build's reference instead. An otherwise v2-admitted execution that depends on a different platform class/native effect, fails the content/effect route and has no agreeing pinned witness loses the claim. That narrowing is sound. It does not mean that every platform difference, or every different class in the image, takes every execution out: dependency, the whole end, and both ways still matter.

The widening is also real and sound. For a concrete reading case, extract `inc(int x) { return x + 1; }` on the pinned image; on another build run a version of its analysed class with an extra `nop`, on 5, with the entry/run conditions satisfied. v2's analysed-bytes condition excludes that execution. The first way can admit it through the pinned execution returning 6, with the same full outcome relation. This is a semantic scenario, not a measurement on an installed Windows JVM. By contrast, sharing arguments in a two-array method or running `inc` during a Flight Recorder recording remains outside: those are the execution's own conditions, not conditions transferred to the witness. B0/B5 preserve this distinction.

Thus **“Corrects v2, both ways” is warranted**. It is also a change against round 19's draft, where those platform builds were pinned. A document extracted on another build is separately excluded by B8; execution coverage through the first way cannot give such a document a claim. The change of pin described in C2 and the plan remains one replacement value; selecting another platform would also require changing the promise's Linux/x64 words.

## 2. What stays and what goes in the resource passage

The retained examples still distinguish two reasons for the absence of a pinned execution in A:

- `len(byte[])` on an array of length `Integer.MAX_VALUE - 1`: the pinned build cannot construct the argument. `allocate(int)` on that length: the scalar argument is constructible, but the pinned allocation fails `no_oom`. The pinned-build length-refusal measurements, with their `byte[]` qualification, remain; no inference depends on the removed successful `MAX-2` allocation.
- `grid(int n)`, `new long[n][n]`, on `n = 3 * 2^29 = 1,610,612,736`: exact integer arithmetic gives **20,752,587,082,923,245,568 = 9 * 2^61 bytes**, greater than **18,446,744,073,709,551,616 = 2^64** before headers or references. All rows remain reachable in the returned outer array. The fixed pinned build's ordinary `long` array layout cannot fit them in its process's address space. The prior four low-heap probes distinguish capacity failure from the individual-array length refusal; they do not claim to have allocated the grid or enumerated every setting.

The [JVMS's allocation instructions](https://docs.oracle.com/javase/specs/jvms/se21/html/jvms-6.html#jvms-6.5.multianewarray) specify the arrays and element initialization, while [its heap rules](https://docs.oracle.com/javase/specs/jvms/se21/html/jvms-2.html#jvms-2.5.3) leave implementation layout and capacity open. The enormous bound here is a pinned-build argument, not a limit imposed on all JVMs. A different layout/larger-address-space JVM is conditional scope, not a measured existing implementation.

Removing the twelve-build census, s390x detail, smaller 48-bit example and its reservation measurement removes no condition from either way. The retained larger example already suffices on the one pinned build. Removing the thread-stack sentence removes no named place or premise needed by the recursion statement: the latter says that no sufficient uniform bound has been established to name such a depth, not that there is no bound. The removed `MAX-2` success is unnecessary to either length-refusal example. B12 says the measurements are on the pinned build and retains the difference between a conditional example and an executed test. Its “not a change of v2's meaning” applies to these scope explanations; B13 separately marks the newly changed pin.

## 3. N43 — an added identity line does not imply a unique key or a miss

**Where:** 26.1's F2/N42 account, 26.4's “What that changes,” decision round 20 item 5, and the round-20 corrections in 24.9/25.4. The new account correctly permits the diagnostic, but then says the key is one that no other run forms and a stored result is necessarily missed and computed again.

**Counterexample, measured through both real identity entry points.** In my archive, a scratch `lake` wrapper writes the same complete `identity diagnostic\n` to its own stderr and then `exec`s the installed real Lake. Fresh Java processes call the unchanged `Fingerprints.leanIdentity` and `Harness.leanIdentity`. Both identities repeat exactly on a second run. With the other key inputs fixed, the key repeats too. A third case prepends only a blank stderr line: each caller's `.strip()` removes it, yielding the original identity immediately.

The scratch demonstration uses the archived `CacheKey` and `MemoCache` with a `kind` explicitly named `r20-identity-demonstration`; it stores a marker, **not evidence**. It isolates the identity dependency rather than claiming an end-to-end differential result or a collision:

| Fresh process, same archived code | Identity key in demonstration | Existing marker read, both readers |
|---|---|---|
| Plain real Lake | `400ac3d4…` | no, initial control |
| Nonblank diagnostic, first time | `166fee6b…` | no |
| Same nonblank diagnostic again | `166fee6b…` | **yes** |
| Leading blank diagnostic | `400ac3d4…` | **yes**, original control's key |

The eight identity calls took **0.030–0.053 s each**, **0.322 s** total. No unrelated writer replaced or consumed the child's output. The wrapper is a deliberate plant; this does not assert that unwrapped Lake spontaneously emits these lines.

**Correct account:** a complete diagnostic can change the identity text/key; relative to a run without that diagnostic it can cause a miss. The same diagnostic can recur, and leading whitespace can be stripped, so neither uniqueness nor a miss is guaranteed. It enters an identity, not the child's model-outcome channel. This probe establishes no wrong cached value or false pass, and requires no stronger identity parser.

N42 itself is answered in the precise respect it asked for: the added complete line is accepted, not necessarily an error. The new mandatory-miss explanation is the remaining overstatement. The runner's actual FR4 identity cell is already weaker and adequate: “could change identity/key text, not a value.” There is no need to change that code, cell, plan or acceptance.

**The vectors half holds.** Read `Harness.runVectors` and `ChildOutput.read` at `b41dd0fd`: an added line before an unchanged closing count either triggers the duplicate-record error or disagrees with the failure count; an ordinary diagnostic after the closing count invalidates the final record. Cuts, missing LF and disallowed statuses fail. Neither reader authenticates a complete replacement output, as N41/C12/C17 already say. No vector probe or runner change is needed for N43.

## 4. N44 — B13's “other bytes” drops the archive qualification

**Where:** 26.5 B13, “and an image with other bytes, are other JVMs,” and the same unconditional shorthand in 26.3. The new promise is more precise: **bytes “so hashed”**, explicitly excepting class-data-sharing archives. C2 carries the exception, but B13's categorical sentence does not. A reader can therefore take B13 to move a JVM between the pinned and other-JVM rules merely because its archive was dumped again.

**Counterexample, measured with the branch's own hash.** Made a scratch view of the installed image with real directories and links to its files, then replaced only the scratch `lib/server/classes.jsa` link with different bytes. The unchanged `JdkImage.hash` returns the installed pin for both images (**0.239 s** installed; **0.158 s** scratch). Changing the scratch `release` file as a control changes the hash to `9012d8b8…` (**0.270 s**). These are content-hash calls only; the scratch view is not claimed to pass the immutability checks, and no JVM was launched from it. The intentionally invalid archive bytes test exclusion from the hash, not whether the JVM would load that archive. A valid re-dump has the same classification by the same code.

**Why it matters to the approval:** B11 excludes, on the pinned JVM, an execution depending on a generated class from a re-dumped default archive. If “other bytes” reclassified that image as another JVM, B0/B5's first way could instead admit an agreeing execution. The governing text does **not** make that move: it keeps the pinned-image classification and judges the archive classes separately. This is a short-form ambiguity, not a demonstrated defect of the full definition or a request to hash archives.

Carry the existing qualification into B13 and 26.3: “an image whose bytes, hashed as C2 says, differ from the pin”; plainly add that changing only an excluded archive does not make it another JVM and its classes remain B2/B11's. Keep the current definition, runner and tests. No additional v2-correction label is required for saying the existing exception accurately.

## 5. Section 26.5 and the runner's scope

Compared the lists mechanically by item: **B13 added; B5, B8, B9, B12, C2, D4 and D5 changed; none removed; all other items unchanged**. Read every changed item against the text:

| Item | Result |
|---|---|
| B5 | Other platform builds now enter the already stated two-way rule; the execution's own conditions, full witness relation, step-choice/field clauses and remaining second-way conditions remain. “Both ways” remains the right v2 label. |
| B8 | Extraction on another release build is explicitly outside the claim. This is narrower than v2's unspecified extraction JVM and consistent with §1, including the C5 qualification. |
| B9 | Adds B13 to the corrections that affect already accepted methods. It does not confine the changed reference to new Kotlin constructs. |
| B12 | Both remaining kinds hold on the fixed build; the removed measurements are unnecessary. No unsupported new practical claim or further v2 change found. |
| B13 | The two-direction correction is sound under the complete B0/B5 rules. N44 is the missing archive qualification in its image sentence. Its Windows illustration is read with those rules, including its own conditions; it is not a claim that all Windows executions qualify. |
| C2 | Explicitly excludes the archives, replaces rather than adds a pin, and keeps C5's limits on what a pass establishes. It promises no new runner capability. |
| D4 | Includes the person's 13:57 answer alongside the earlier answers and choices. I found no omitted selected option among the round-20 changes. |
| D5 | Names the round-20 diff and forty reviews after both steps, not forty approvals or tests. The person's disposition remains pending. |

The plan changes only **The pin**'s explanatory mark. The archived implementation already has one pin and rejects other hashed images; R2 already behaves as N42's repair says, subject to N43's corrected description. No output format, assumption word, comparison, cache dependency, plant, acceptance command or stop is added by this round. **Nothing that M6-P1-f1 builds or tests changes.** The approval remains after both opinions and the runner prerequisite; this opinion cannot complete the parent promise task or approve its lock.

## 6. Reproduction and validation

All scratch work is under **`build/p1-r20-second/`**, with source from my own `git archive b41dd0fd` in `runner/`. No other worktree, installed image, product source, fixture verdict or lock was changed.

- `build.log`: archived `./gradlew :frontend:verify:jar :frontend:conformance:jar :frontend:diff:jar`, successful, Gradle reports **6 s**.
- `list-comparison.txt`: item-by-item comparison of 25.5 and 26.5.
- `probes/IdentityRepeat.java`, `probes/lake`, `probes/identity-repeat.log`, `probes/classpath`: N43. Compile with the archived modules' `build/classes/java/main` directories on the classpath. Launch fresh Java processes with the scratch wrapper first on `PATH`, `PROBE_REAL_LAKE` the installed Lake's absolute path, and `PROBE_MODE` control, diagnostic, diagnostic, blank in that order. Supply the archive root and probes directory as the driver's arguments. Delete only the scratch demonstration stores before reproducing the first-miss table.
- `probes/HashProbe.java`, `probes/image-hash.log`, `image-view/`: N44, actual `JdkImage.hash`. The view now contains the changed `release` control as well as the changed archive; restore only its release link to reproduce the archive-only case. The installed image was read only.

No `achates` CLI process ran. Every probe Java process had `ACHATES_CACHE` set to **`build/p1-r20-second/probe-store`**; the demonstration explicitly used only its own scratch marker stores. No shared result-store record was read or written by a probe. API/spec observations and reproduction details are kept in this review, within the reviewer's allowlist. No fixture/review set of record, no gate and no T1/T2 run, as specifically instructed for this round.

`make check-promise` reports exactly the three existing draft mismatches: assumptions, same-behavior and soundness. The lock is unchanged. Foreground `make t0` passed with the container's own `ACHATES_CACHE`: **4.4 s wall, 4.8 judged CPU s / 120 s share, f=1.00, Q=2/1**, every step ok. `git diff --check` passed. The normal commit hook runs `t0` again. No gate, as specifically instructed. This second-opinion step is complete; parent M6-P1 still awaits the person's disposition, the runner prerequisite, approval and eventual acceptance. No implementation review request is required for this review/status-only commit. Nothing is pushed.
