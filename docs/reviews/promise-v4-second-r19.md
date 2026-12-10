status: findings for the person (promise v4, round 19, second opinion; no approval or rejection)

# M6-P1 — promise v4, second opinion, round 19

2026-10-14. Reviewed round 19 at `13c7899c`, limited to `git diff e62b8270 HEAD -- docs/promise/`, summary section 25 and its appendix, the round-19 marks in 24.2/24.6/24.9, decision **M6-P1, round 19** and its marks on round 18, and the amended part 7b of `plan/M6-tasks.md`. Read the governing definitions in assumptions §§1/3/5, same-behavior, soundness §§1–2/5–7, ownership §1 and PLAN §9. Read M6-P1-f1 at **`b41dd0fd`**, with `e22e5c9b` for the unchanged R2 implementation. This is a promise review, not the runner task's implementation acceptance.

**Independence.** Read my round-18 review. STATUS content was restricted to the authorized architect/second-opinion grep and Needs-a-human entries; history printed hashes and dates only. Summary 25 supplied the other reviewer's **round-18** F1 and O1–O3: the platform scope, the thread-stack commitment limit, the small recursion bound, and P6(c)'s order and accepted-method example. The authorized architect entry and decision repeat those topics. I read none of that reviewer's package reviews, no round-19 result, and no `build/p1-r*-review/` source. The runner's specifically requested census and test source were read in my own archive.

**Property.** Every execution in A must agree with its model under the complete outcome relation. Round 19's examples and approval list must preserve the existing JVM scope and distinguish what resource arguments and output checks establish from what they leave unestablished.

**Result.** N40, N41, O18 and O19 are answered. The new grid argument holds across the listed pinned builds, and I found no execution moved across A or new model disagreement inside A. One new explanatory finding, **N42**, concerns 25.4's claim that an extra line from a child's own writer is necessarily an error and never part of a key: that is false for the Lean identity reader. It requires no change to what M6-P1-f1 builds or tests. The person decides; this review neither approves nor rejects.

## 1. Round-18 follow-through

| Item | Round-19 disposition |
|---|---|
| N40 | Answered. The pin retains every platform's build; the replacement grid exceeds even a full 64-bit address space. B12 preserves that scope and the 48-bit qualification of the smaller example. |
| N41 | Answered. 25.4, C12, C17, the two census marks and the mark on 24.9 explicitly allow replacement of a whole output without authenticating its writer. The quoted measurement retains its controlled schedule and does not claim an unattended race or a stored 999-row result. N42 below is a separate overstatement about an added diagnostic, not a recurrence of the replacement claim. |
| O18 | Answered. The rejected alternative now distinguishes adding no dependency coverage from changing the key's value. It does not ask the runner to hash the conformance jar twice. |
| O19 | Answered. The recursion sentence states that no sufficiently large uniform lower bound has been established to name a depth within `long`; it no longer infers that no positive bound exists. |

The historical marks are explicit corrections, not unmarked competing instructions. The round-18 list is marked superseded by 25.5.

## 2. The resource examples

Independently fetched the [release's asset list](https://api.adoptium.net/v3/assets/release_name/eclipse/jdk-21.0.12.1%2B1?image_type=jdk). It lists twelve HotSpot JDK builds: Linux x64/aarch64/ppc64le/s390x/riscv64; Alpine Linux x64/aarch64; macOS and Windows x64/aarch64; AIX ppc64. All are 64-bit architectures. The web reader could not open the API response; `curl` fetched the JSON, kept at `build/p1-r19-second/adoptium-release.json`.

For `n = 3 * 2^29 = 1,610,612,736`, `8*n*n = 20,752,587,082,923,245,568 = 9*2^61`, **9/8 of `2^64`**, before row headers, alignment and the outer array. The positive length fits an `int`. Each returned row remains reachable from the outer array, so collecting completed rows cannot evade this bound. Compressed references reduce reference storage, not the `long` elements. The [JVMS's `multianewarray`](https://docs.oracle.com/javase/specs/jvms/se21/html/jvms-6.html#jvms-6.5.multianewarray) and the pinned HotSpot layout support this argument; it does not assume the x86 Linux ceiling. A different implementation's more compact layout is explicitly allowed by the passage, not attributed to HotSpot.

Low-heap probes on this installed pinned JDK reproduced the length/capacity distinction:

| `long[]` request, `-Xmx64m -XX:+UseSerialGC` | Default | Uncompressed class pointers | Alignment 256 | Both |
|---|---|---|---|---|
| `3 * 2^29` | heap exhausted | heap exhausted | heap exhausted | heap exhausted |
| `Integer.MAX_VALUE - 2` | heap exhausted | VM length refusal | VM length refusal | VM length refusal |
| `Integer.MAX_VALUE - 1` | VM length refusal | VM length refusal | VM length refusal | VM length refusal |

The four JVMs took **0.027, 0.040, 0.053 and 0.045 s**. No large array was allocated. OpenJDK's [shared array-length calculation](https://raw.githubusercontent.com/openjdk/jdk21u/master/src/hotspot/share/oops/arrayOop.hpp) separately limits length by header/alignment and representable object size; this supports the distinction, rather than extrapolating a successful allocation from a low-heap failure. I did not run another platform, allocate the enormous grid, or claim these four measurements enumerate every VM setting.

The smaller `n = 2^23` grid requires `2^49` element bytes, above a 48-bit address space. That qualification survives in B12. The first kind's `MAX-1` examples remain different from the second kind: an impossible argument for `len`, or a buildable scalar argument for `allocate` whose allocation cannot meet `no_oom` on the pinned JVM. No third route into A is introduced by the examples; either of the unchanged two ways must still hold.

A fresh thread with requested stack `2^36` started and joined; one with `2^37` failed with `pthread_create EAGAIN` / `unable to create native thread`. **0.035 s** total, `-Xmx256m`, one active processor. `/proc` reported 65,520,488 kB memory, 2,097,148 kB swap and `vm.overcommit_memory=0`. This corroborates the newly named system commitment constraint on this host. It is not a measurement of usable recursion depth or a guarantee for every stack request on every platform. No recursion bound is inferred from it. The revised passage and B12 no longer turn the earlier inlining measurements into a proof that a lower bound does not exist.

## 3. N42 — an added identity diagnostic is accepted, not necessarily an error

25.4's first paragraph groups the vectors and `lake --version`, then says that a line added by a child's own writer, including merged stderr, is an error and never part of a key. Decision round 19 item 4 and the new mark in 24.9 repeat the error claim. The identity census row already makes a different, correct distinction: a foreign line can change the identity's text.

At `b41dd0fd`, both `Harness.capture` and `Fingerprints.capture` pass this closing predicate to `ChildOutput.read`:

```java
(status, last) -> status == 0 && !last.isBlank()
```

`ChildOutput.read` requires a final LF, applies that predicate to the final line, and returns **all** the output. It neither rejects preceding complete lines nor checks that the final line is a Lake version. `leanIdentity` includes the returned text in the identity used by the key. The source is unchanged from `e22e5c9b`.

**Measured with the unmodified branch readers.** Compiled the archived verify/conformance/diff modules. A Java driver invokes each real private `capture` method by reflection. Its child wrapper runs the installed `lake --version` and adds `identity diagnostic\n` to stderr, either before `exec` of Lake (the same PID and output descriptors) or after the Lake subprocess returns. Thus the added line comes from the child launch itself, not a separate same-user process replacing or reading away its output.

| Child output/status | Both readers |
|---|---|
| Actual Lake version, LF, status 0 | accept |
| Diagnostic LF, actual Lake version LF, status 0 | accept both lines |
| Actual Lake version LF, diagnostic LF, status 0 | accept both lines |
| Actual Lake version LF, diagnostic with no final LF, status 0 | error |
| Actual Lake version LF, status 1 | error |

The accepted control identifies Lake `5.0.0-src+5045d00`, Lean `4.34.1`. Each invocation took **0.036–0.045 s**, all ten **0.419 s**. The diagnostic is deliberately planted; I did not observe the fixed, unwrapped Lake command spontaneously emit it. No result-store collision or false conformance pass is claimed. This directly tests what the check establishes when a child-side diagnostic is present: it accepts the text, which the identity caller then uses, rather than rejecting it.

**Correction needed.** Separate the identity from the vectors. For the identity, a complete added diagnostic can become identity/key text; that alone establishes no false value or collision. For the vectors, the count and failure checks reject an extra diagnostic in a successful record. Both readers reject an invalid closing record/status, and neither authenticates the writer of an otherwise valid whole output. This wording correction preserves R2, P4/P5, FR4's disposition and the runner's queued head; there is no reason here to expand the runner task or change A. C12 and C17's new replacement/wholeness qualifications remain correct.

## 4. Census, P6(c), approval list and runner scope

Read the FR4 scope paragraph and cells at `b41dd0fd`. They explicitly leave the separate same-user writer to C12/C7. Reading the vectors and identity cells under that scope does not require an authentication feature. N42 concerns the summary's stronger statement, not a need to rewrite the runner's note to pass this review. The promise's section 5 does not make the false R2 identity claim.

Read `MissingSuperclassPayloadTest`: it actually calls `id(10)`, `id(11)`, `id(12,13)`, `id(15,16)`, repeats the pairs, then replays them in a later runner. The order mark matches it. The class mark correctly distinguishes the missing-superclass runner plant `p.L` from an accepted method. C18 now attributes the accepted `p.C` initializer example to the other reviewer's round-18 measurement; I did not open that review/probe or reproduce its extraction in this round. My own round-18 probe already reproduced `p.L`'s baseline shift and cache replay. The new marks change no calls, assertions or acceptance command.

Compared the old and new approval lists mechanically by item: **only B12, C12, C17, C18 and D5 differ**, with no item added or removed. Read those against the promise and the new explanations:

- B12 carries every-build scope, the smaller example's 48-bit qualification, the difference between a demonstrated allocation and a low-heap length test, the unestablished recursion bound and the system commitment constraint. It makes no new v2 correction.
- C12 names whole-output substitution and keeps the measurement's limits and its distinction from changing an execution/model. C17 states completeness without authenticating a writer. Neither imports N42's blanket diagnostic-rejection claim.
- C18 distinguishes the accepted initializer example without changing the chosen channel or the excluded writer routes. Its practical example describes the repaired runner, not a newly covered execution.
- D5 still makes approval the person's act after both reviews. The thirty-eight-review count is the stated count after this second opinion, not evidence of approval.

The other items are unchanged. I found no newly dropped qualification, unsupported new “in practice,” missing selected option, or additional v2-correction label required by these five changes. The optional census-cell rewrite in 25.9 is offered, not silently made a runner deliverable. Round 19 changes only one paragraph of the promise, with no new manifest word, comparison, key or stop. **Nothing it asks M6-P1-f1 to build or test changes.**

## 5. Reproduction and validation

All new scratch work is under **`build/p1-r19-second/`**, rooted in my own `git archive b41dd0fd`. No other worktree or installed image was changed.

- `adoptium-release.json`: independently fetched release inventory; exact arithmetic was checked with Python integers.
- `probes/ResourceProbe.java`, `probes/resources.log`: low-heap length requests under the four settings and the two thread-stack requests; all JVMs use `-XX:ActiveProcessorCount=1`.
- `probes/IdentityProbe.java`, `probes/identity-child.py`, `probes/identity.log`, `probes/classpath`: N42, actual `Harness.capture`/`Fingerprints.capture` from the archived build. Compile the two probe classes with `javac -d probes probes/ResourceProbe.java probes/IdentityProbe.java`; from the archive run `java -XX:ActiveProcessorCount=1 -cp "$(cat probes/classpath)" IdentityProbe "$PWD"` with `ACHATES_CACHE` set to a scratch directory there.
- `r19-build.log`: `./gradlew :frontend:verify:jar :frontend:conformance:jar :frontend:diff:jar`, successful in 7 s. The first probe launch omitted dependency classes from its class path and failed before any child; the reported run uses the archive's module class directories.

No `achates` CLI process ran, and no probe read or wrote the shared result store. The Java runner-reader probe had `ACHATES_CACHE` set to `build/p1-r19-second/probe-store`. API/spec observations and reproduction details are kept in this review, within the reviewer's allowlist. These are scratch probes, **no fixture/review set of record and no gate**, as instructed.

`make check-promise` reports exactly the three existing draft mismatches: assumptions, same-behavior and soundness. No lock was changed. Foreground `make t0` passed with this container's own `ACHATES_CACHE`: **4.4 s wall, 4.8 judged CPU s / 120 s share, f=1.00, Q=2/1**, every step ok. The normal commit hook runs it again. No gate or T1/T2 run, as instructed. The second-opinion step is complete; parent M6-P1 still awaits the person's disposition, the runner prerequisite, approval and eventual acceptance. No implementation review request is required for this review/status-only commit. Nothing is pushed.
