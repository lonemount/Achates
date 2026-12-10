status: findings for the person (promise v4, round 18, second opinion; no approval or rejection)

# M6-P1 — promise v4, second opinion, round 18

2026-10-14. Reviewed round 18 at `0fccceb5`, limited to `git diff d1a749d5 HEAD -- docs/promise/`, summary section 24 and its appendix, the specified round-18 marks in sections 22 and 23, decision **M6-P1, round 18**, and the amended part 7/7b and Commands in `plan/M6-tasks.md`. Read the governing definitions in assumptions §3, same-behavior, soundness §§1–2/6.3/7, ownership §1 and PLAN §9. Inspected the runner at **`e22e5c9b` and `a9f2c1d5`**. This is a promise review, not acceptance of the future part-7b implementation.

**Independence.** Read my round-17 review. STATUS reading was restricted to the authorized architect/second-opinion grep and Needs-a-human entries; history printed hashes and dates only. Summary 24 supplied the other reviewer's **round-17** F1, F2 and O1: the array limit versus capacity, the two incorrectly classified payloads and the old P6(c), and the heap-reservation measurement. The authorized architect entry and decision repeat those topics. I opened none of the other reviewer's package reviews, learned no round-18 result from them, and opened no `build/p1-r*-review/` source. The builder's key test and its stop record at `a9f2c1d5` were read as this brief requests.

**Property.** Every execution in A must agree with its model under the complete outcome relation. Round 18's explanations must preserve the existing meaning of “pinned JVM,” distinguish record completeness from writer identity, and give the person the same qualifications in the approval list as in the promise.

**Result.** N36–N39 and O17 have their requested substantive corrections, with a remaining precision issue about the absence of a stack bound (O19). Two new findings concern the platform scope of the resource example (N40), and the claim that R2 turns foreign whole-output records into errors (N41). The key correction is right; one explanation of the rejected alternative is not (O18). No new in-A model mismatch was found, and the definitions of the two ways were not changed. The person decides; this review neither approves nor rejects.

## 1. Round-17 follow-through

- **N36:** the false 16-byte minimum and the inferred `2^43`/`2^60` thresholds are removed. The two measurements are tied to compiler settings; no recursion is offered as a proved missing pinned execution. Answered in substance; O19 distinguishes an unestablished bound from a proved absence of any bound.
- **N37:** section 5, C12, C18 and the census now acknowledge another process of the user's writing the Lean pipe. The repair's scope excludes this deliberate system-level interference rather than claiming a sole writer. Answered. N41 tests the related, newly repeated claim about R2's whole outputs.
- **N38:** section 5 and 24.5 now distinguish framing/correlation and separation from stdout/stderr from authenticating a writer. They name deliberate writes inside the JVM, taking its place or relaying during bootstrap, tracing and root. The length-framed census rows retain the valid-foreign-frame exception. Answered for these channels.
- **N39:** B12 now retains the 48-bit qualification and names five-level paging separately. Answered for x86-64 Linux; N40 concerns the broader definition of the pinned JVM.
- **O17:** the old B comparison is explicitly corrected, and the alternative's implementation paragraph is marked inapplicable because the person chose A. Answered.

## 2. N40 — the installed x86-64 image is not the whole “pinned JVM” of section 3

The unchanged first bullet of assumptions §3 says:

> The pinned JDK is named by vendor and version, so its build for another platform is the pinned JDK too

Round 18's new resource passage instead reasons from “the pinned JDK is a build for x86-64 Linux,” and B12 repeats it. That is true of the installed evidence image, not of the term defined above. `versions.toml`'s `[java]` pins vendor and version; it does not make this definition x86-only. The evidence's stronger image restriction in section 5 cannot silently narrow the JVMs on which an accepted method's execution is covered.

**Concrete scenario.** Run the same accepted `grid(int n) { return new long[n][n]; }`, or simply read the promise before deploying it, on a non-x86 build of the pinned vendor/version. Section 3 calls that JVM pinned. B12 now offers the x86 Linux address-space ceiling as the reason there is no pinned execution in A for `n = 2^27`. That proof does not cover this platform. Alternatively, reading the new sentence as redefining “pinned” sends this execution through the “Another JVM” tests, contrary to the definition at the start of the same section.

This is not merely a hypothetical distinction between 48-bit and 57-bit x86 addressing. Temurin's [platform list](https://adoptium.net/supported-platforms) includes non-x86 platforms, including Linux s390x. The Linux [s390 processor definitions at v6.12](https://raw.githubusercontent.com/torvalds/linux/v6.12/arch/s390/include/asm/processor.h) give `TASK_SIZE_MAX` as `-PAGE_SIZE`, rather than the x86 56-bit ceiling. The [x86 five-level documentation](https://docs.kernel.org/arch/x86/x86_64/5level-paging.html) is explicitly about x86. These are source checks, not measurements of another installed JVM or proof that a s390 JVM can complete the huge allocation.

**What this does and does not show.** On x86-64 Linux, the arithmetic is sound: `8 * (2^27)^2 = 2^57`, above both stated userspace ceilings; the 48-bit subexample is qualified correctly. I did not run either enormous grid, install another image, show a successful non-x86 grid, or show a model disagreement. The defect is the universal explanation and the conflicting use of a defined term, not evidence that the grid succeeds elsewhere.

**Required distinction.** Name the installed x86-64 Linux build as the scope of that numerical example, and distinguish an absence on that build from an absence across all builds admitted by “pinned JVM.” If the passage intends the latter, it needs an argument over those builds. Keep the two kinds of limit and the unchanged definition; narrowing the pin itself would be a meaning change, not this round's claimed wording-only repair. B12 must preserve the same distinction. Its “not a change of v2's meaning” label is defensible only with the existing definition retained.

## 3. N41 — R2 does not reject every foreign whole-output record

New section 24.9 says that another process of the same user can write the vectors' and Lean identity's outputs, “which R2 turns into a disagreement, an error.” The census still says that the vectors' count check makes **any** foreign or split line an error. N38's correction to the framed rows has not reached this whole-output claim.

R2 checks an ending, a closing record and the real child's exit status. A process that can open the pipe need not only append an extra line: it can read away a genuine record and write another valid record in its place. A clean producer's exit does not identify the writer of the bytes left in its pipe.

**Measured at `e22e5c9b`, with the real compiled Lean vectors producer.** Built `lean/Conformance/Main.lean` from my own archived branch. A Java driver starts it through a small Python wrapper that waits before `exec`; the PID and stdout pipe survive the exec. The Java consumer waits before draining, a deliberately controlled scheduling window. A separate same-user Python process opens `/proc/<child-pid>/fd/1` with `O_RDWR`, releases the producer, consumes its genuine summary, writes a replacement, closes its descriptor, and releases the consumer. It changes no vector, Lean source, executable, process status or store.

The consumer calls the branch's **unmodified `ChildOutput.read` with the real private `Harness.vectorsClosing` predicate**, accessed by reflection. Its subsequent checks are reported separately, applying the visible `Harness.runVectors` conditions to the accepted output.

| Run | Genuine producer output | What R2 accepts | Child status | Wall seconds |
|---|---|---|---:|---:|
| Control | `vectors: 185 read, 0 failed` | the same | 0 | 0.077 |
| Replacement | `vectors: 185 read, 0 failed` | `vectors: 999 read, 0 failed` | 0 | 0.084 |

Both records have their newline. The replacement has no earlier lines, zero declared and observed failures, and a positive count. It passes the remaining predicates at `Harness.runVectors` lines 455–475; that code has no comparison of the declared count with the input file's count. The source then stores the resulting `OpResult` when its key exists.

**Limits of the measurement.** This ran the actual producer and R2 reader/closing predicate, not the entire `Harness.runVectors` command, and did not measure a stored 999-row result. The driver supplies the scheduling window; an unattended race against the harness's concurrent drain was not measured. Nor did this turn a genuinely failing producer's exit 1 into exit 0. It is enough to refute “any foreign … line” and the new statement that R2 necessarily makes this route an error: a false complete count survived it.

The operating-system mechanism is the same allowed same-user pipe access already named in C12; [proc_pid_fd(5)](https://man7.org/linux/man-pages/man5/proc_pid_fd.5.html) distinguishes permission to dereference a descriptor from permission to open its underlying pipe. Here both allowed the operation, measured. The Lean identity's whole-output check likewise authenticates no writer; its exact substitution was not measured in this round.

**Consequence.** Qualify the census and 24.9 by producer integrity, as the framed rows now are. Name consuming/replacing a whole output among C12's system obligations, not just adding a line that shifts later rows. This need not expand part 7b, change A, or require a new confinement boundary: the same actor can write the store already. It does require the person not to be told that R2 detects every use of this route. No additional v2 meaning correction is established by this finding.

## 4. The corrected key, its sweep, and O18

**The main correction is right. My round-17 section 7 repeated the old misreading and is withdrawn on this point.** `Diff` names `Verdict`; `Hashes.code` hashes that class's complete code source. `Verdict` and `BatchProcess` are in the conformance jar. At `05a21fca`, the M1 initializer already names `Verdict`. At `e22e5c9b`, the live `toolHash` equals the hash reconstructed from the six listed classes.

Read `a9f2c1d5`'s `ConformanceKeyTest` and stop record. Independently made two same-basename copies of the archived conformance jar differing only in a one-byte `key-plant` entry, keeping every other jar fixed, and instantiated the real `Diff` in a fresh JVM for each:

| Variant | Actual `Diff.toolHash` | Wall seconds |
|---|---|---:|
| 0 | `4edf416bcd8770727b4a9c38d631a9108c8a3f60c7b1a9edf75be45abca6f967` | 0.163 |
| 1 | `2a659d5187ef95885462a3541b78690b4d1e5d9fd1ec9c1c06e93875959a65a7` | 0.104 |

Thus retaining the regression test with no required red is correct, and the person's “yes” needs no production key change.

The source sweep agrees with 24.3: differential — diff, conformance, value, jvmrun, verify; worker — jvmrun, value, verify; harness — conformance, value, ASM, verify. One implementation detail: the worker's separate `HeapMonitor.computeCodeHash` includes the `.class` entries of those sources, whereas `Hashes.code` includes all entries. All changed runner classes are covered; this distinction defeats none of the stated merge invalidations. No extra recomputation or C1 rerun is called for.

**O18 — “hashes the same jar a second time and moves nothing” is false literally.** This is in decision round 18's rejected alternatives. `Hashes.code` does not deduplicate code sources. Appending `BatchProcess.class` to the six classes, with all bytes fixed, changed the hash from `0d2a0aeb…e78ac` to `b09acfb7…f3d4b` (0.880 s for the probe including both computations). It adds no dependency coverage, but does move the key. Say the former. This does not challenge the decision to leave the initializer alone or the statement that the person's actual answer changed nothing to build.

## 5. The amended plant, census and socket facts

**P6(c) is red exactly as specified.** Independently compiled `p.L extends p.Gone`, changed the superclass UTF-8 constant from `p/Gone` to `p/G\nne`, removed `Gone.class`, and ran the archived `JvmRunner` on a new scratch store. No `achates` CLI or shared store was used.

| Calls on one runner | Result |
|---|---|
| `L.f(1)` | `NoClassDefFoundError` text cut after `p/G` |
| `id(10)` | error `ne` |
| `id(11)` | error: `ok` is not an outcome |
| `id(12), id(13)` | 11, 12, stored |
| `id(15), id(16)` | 13, 15, stored |
| Same two batches on a later runner | same false values, cached, **0 workers started** |

Total wall time **0.874 s**. This is a runner plant, not an assertion that extraction accepts a class path missing its superclass. It demonstrates the amended payload mechanism. `MethodId.parse` rejects the old newline method name before a worker; `HeapMonitor.after` cleans the findings; the other canonical payload writers do not supply this newline. No other amended plant was found unable to expose its stated baseline defect. P9/P10 and the retained key regression correctly require no baseline red.

**Socket facts held in a fresh construction.** A pinned-JDK child connected to a server in a fresh `0700` directory. The accepted socket returned `UnixDomainPrincipal[user=agent, group=agent]`; reflection reports only `user` and `group` components. After removing the socket path and directory, opening the child's socket descriptors through `/proc/<pid>/fd` failed with errno 6, `ENXIO`. **0.293 s** total. This tests the mechanics, not an unbuilt FR2 implementation. The JDK's [SO_PEERCRED API](https://docs.oracle.com/en/java/javase/21/docs/api/jdk.net/jdk/net/ExtendedSocketOptions.html#SO_PEERCRED) and [UnixDomainPrincipal](https://docs.oracle.com/en/java/javase/21/docs/api/jdk.net/jdk/net/UnixDomainPrincipal.html) agree: no PID is exposed by this option. These facts support the stated exclusions, read with the explicitly retained same-process, bootstrap, tracing and privileged routes; they do not authenticate the protocol code.

Read the named readers at `C1-codecache-f1` `20eb0c66`, `M5-T7d` `0cd942df`, `M4-T10` `d12a7873`, and `M5-mutdeep-f2` (the cited `80360f6e` and current `9bd16e6f`). Framed replies, whole-output/status judgments, and drains remain different categories. The amended framed rows correctly stop claiming detection of a valid foreign frame. Nothing on those branches was changed or run in their worktrees.

## 6. Approval list and O19

Compared 24.6 with the governing text and its superseded list, concentrating on B12, C12/C13/C16–C18 and D4/D5. The person's A is now in section 5 and in C18/D4, and C18 no longer says pending. The directory, framing, diagnostic channels and retained writer routes survive that short form. C16 names both optional extensions without claiming they were selected; C17 retains incomplete-record failure; D4 plainly corrects the key history. The fourth-failure cap and the image/store obligations remain qualified. I found no other new omitted approval choice or incorrect v2-correction label, subject to N40 and N41.

**O19 — no bound established is not no bound.** Assumptions §3 says stack per level “is not bounded below under every setting”; B12 says it “has no lower bound over” the compiler settings. The measurements disprove 16 bytes, not every positive bound. A configuration with 3.2 bytes per level is consistent with, for example, an undiscovered smaller uniform lower bound. No huge recursion is run here, and no such uniform bound is asserted by this review. Say **no sufficient positive lower bound has been established across the compiler settings**, hence no universal depth is established by these measurements. The decision to remove the recursive example remains sound.

For the array part, a 1.050 s low-heap probe separately requested lengths `MAX-2`, `MAX-1`, `MAX` for `byte[]`, `long[]` and `Object[]`: the first reached heap exhaustion, the latter two the VM-size refusal for each type. This corroborates the distinction on this build without attempting another multi-gigabyte allocation. OpenJDK's [array length calculation](https://raw.githubusercontent.com/openjdk/jdk21u/master/src/hotspot/share/oops/arrayOop.hpp) also separates the size limit from available heap. Neither that probe nor the x86 source establishes a grid result on another platform.

## 7. Reproduction and validation

Scratch files are under **`build/p1-r18-second/`**. `a9/` is a fresh `git archive a9f2c1d5`; executable runner code and the Lean producer came from **my previous session's own `git archive e22e5c9b` at `build/p1-r17-second/f1/`**, with its diff jar and conformance executable built there this round. No other worktree or installed image was changed.

- `Plant.java`, `src/p/`, `plant.log`: P6(c), exact calls and cache replay above.
- `KeyProbe.java`, `keys.log`, `changed-jar.log`, `key0/`, `key1/`: real differential hashes, changed conformance content, and the duplicate-code-source check.
- `R2Probe.java`, `producer.py`, `r2.py`, `r2.log`: N41's compiled Lean producer, controlled schedule, separate same-user pipe reader/writer, unchanged R2 reader and closing predicate. The initial orchestration attempt hit an empty PID-file publication race; the scratch driver was fixed to wait for nonempty contents before the two reported runs.
- `SocketFacts.java`, `socket-facts.log`: JDK peer credentials, removed path, `/proc` refusal.
- `ArrayLimits.java`, `arrays.log`: small-heap distinction among length refusal and heap exhaustion.
- `classpath` records the archived module jars; `read/` holds only the named branch source excerpts, no review source.

No `achates` CLI process ran. Every probe that used runner classes set `ACHATES_CACHE` to its own directory under `build/p1-r18-second/stores/`; the plant's result cache is there too. API/spec facts and reproduction evidence are recorded in this review, within the reviewer's allowlist. These are scratch probes, **no fixture/review set of record and no gate**, as this brief directs.

`make check-promise` reports exactly the three existing draft mismatches: assumptions, same-behavior and soundness. No lock was changed. Foreground `make t0` passed with this container's own `ACHATES_CACHE`: **4.2 s wall, 4.6 judged CPU s / 120 s share, f=1.00, Q=2/1**, every step ok. The normal commit hook runs it again. No gate or T1/T2 run, as instructed.

The round-18 second-opinion step is complete; parent M6-P1 still awaits the person's disposition, the runner prerequisite, approval and eventual acceptance. No implementation review request is required for this review/status-only commit. Nothing is pushed.
