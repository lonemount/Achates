status: findings for the person (promise v4, round 14, second opinion; no approval or rejection)

# M6-P1 — promise v4, second opinion, round 14

2026-10-14. Reviewed `0e1bd6c0`, limited to the changes since `0c985558`: the promise diff, summary section 20, decision **M6-P1, round 14**, and M6-P1-f1's round-14 amendments, particularly **A refused run's store**. Read runner source at **`dfba59a6`** through my own `git archive` copy under `build/p1-r14-second/runner`; that branch was not changed.

**Independence.** Read my round-13 second opinion and my own round-13 probe sources; the permitted architect/second-opinion STATUS entries and Needs-a-human section; hash/date history without subjects; the relevant M6 plan, PLAN §9/§13, ownership contract, and the promise's standing conditions, claim and test comparison. Summary 20 supplied the other review's round-13 F1–F3 and O1–O5: timestamp-preserving changes and their lifetime, overstated check guarantees, cost, Unix attributes, worker output/signals, affinity, store selection, and paths judged. The permitted architect status and decision repeat those topics. **I read no other review of this package, no round-14 result of the other reviewer, no `build/p1-r*-review/` source and no subject-bearing history.** Archiving a revision did not entail opening its review files or notes.

**Property.** Every execution in A must agree with its accepted method's model under the complete outcome relation. Round 14 must describe the check's residual obligations without changing that boundary, and distinguish the tool's successful image check from any result or image record attributable to a refused selection.

**Result.** N23 and N24 are answered. I found no new in-A model mismatch, no new image-write route, and no permanent extra entry that survives the specified exact store comparison. Three qualifications remain: **N25**, a short-form claim about what a pass establishes; **N26**, final store contents versus write history; and **N27**, the signal gloss's scope. These are wording/test-limit observations, not evidence of a new product soundness defect. The person decides.

## 1. N23, N24 and what a pass establishes

**N23:** 20.3 now distinguishes the compared values of a completed execution in A from whether evidence completes. The old summary 19.3 and decision item are marked. A resource limit can prevent startup or cause a timeout without producing a different admissible value. This adds no condition requiring immutable processor affinity or memory limits.

**N24:** 20.6 item 5 explicitly covers the whole interval from hashing to the last reuse, including days between processes, and requires excluding key-preserving writes or removing the record. The promise's route 1, the plan's four route statements and its part-6 lifetime qualification now cover between-run changes. This answers the approval ambiguity, without claiming that the check establishes the history.

I reran my mapped-file experiment against the archived part-6 implementation. One child hashed `AAAA` and wrote a record; the parent changed its already writable mapping while no child ran; a second child used the identical Unix-attribute key, performed zero hashes and returned the old digest although the file's digest differed. This uses real attributes and record operations with a supplied view of a user-owned scratch file, **not** a file that passed the full root-only rule. It demonstrates the metadata mechanism, not an attack on the installed image. `mapped.log` records both children. The kernel's [multigrain timestamp documentation](https://docs.kernel.org/filesystems/multigrain-ts.html) addresses the next timestamp update after observation; it is not a guarantee that every subsequent store through an already writable page performs such an update.

**N25 — summary 20.3's F2 short form still establishes too much.** It says a pass establishes “a key equal to one under which a process of the runner once hashed the bytes equal to the pin.” A foreign record need have no such history. The following sentence qualifies current byte equality, but does not qualify this claim about an earlier successful hash.

Concrete scenario: root installs an image that passes the path rule but has different bytes; the user computes its metadata key and plants the pin under that key before any successful byte check. The process accepts the record. This is already an expressly permitted residual route, not a new attack. My function-level `ForgedRecord` starts with different scratch bytes and a foreign record, then reports `returned_pin=true rules=1 hashes=0 history=no successful hash`. Its supplied view does not assert that the scratch file passes the root-only rule.

The promise's amended alternatives and `soundness.md` section 1's two exceptions correctly cover this. Make the summary equally precise: a pass establishes the current rule and either a successful current hash or a matching stored pin; an authentic record supplies the historical hash claim. The changed image example immediately following the alternatives in section 5, and 20.5 item 8's “writes no such document,” must be read subject to those exceptions, rather than as unconditional stops. Item 5 tells the person both obligations; I found no additional obligation missing from it.

## 2. Worker output, signals and A

Using the archived, unmodified `WorkerMain`, the six worker flags and fixed `LANG`/`TZ`, a sibling process wrote a reply through `/proc/<pid>/fd/1`. For `Probe#inc(I)I` on 5, the output queue contained the injected `ok:999` followed by the real `ok:6`. The actual `Worker.request` reads the next line without identifying its request. This supports the new output sentence; it is a protocol measurement, not a completed differential run or a poisoned persisted result.

`SIGQUIT` then produced a **93-line** thread dump on that same output, with attach disabled. The JVM remained alive and a subsequent call returned 6. A final `SIGKILL` ended this child with exit -9. The probe took about **0.39 wall seconds**. The dump can disrupt evidence parsing; it is not itself a wrong method outcome. I did not send a signal during an accepted activation or infer A membership from this idle-worker measurement. There is no new requirement here to harden the protocol, suppress signals or run a signal-handler census.

**N27 — retain the full signal qualification in the summary.** Section 5 correctly says **the pinned JVM**, **during the activation**, and a state change **outside the JVMS**. Summary 20.6 item 5's parenthesis instead says “a signal that changes the JVM's state during an activation puts that execution outside A.” Section 20.3's O2 gloss similarly omits the pinned-JVM qualification.

Read as a statement about all JVMs, that is stronger than *Another JVM*. Concrete scenario: on another implementation, a signal handler changes only an unused performance counter while a finite arithmetic loop runs; the activation takes the same allowed instructions, returns the same integer as a pinned witness, satisfies its own word conditions and has no Flight Recorder recording. The first way can admit it even though that other JVM's standing *Nothing outside the JVMS* condition fails. This is a semantic scenario, not a measurement of another implementation. Item 5 is about the evidence/tool machines, which supplies a narrower contextual reading; adding the promise's explicit qualification removes the ambiguity. I found no corresponding change to A in the promise itself and no ninth intended meaning class in 20.5.

The “never a pass” statements describe an observed termination/timeout/failure, not authentication of arbitrary output or store contents. The adjacent foreign-output and foreign-result routes already prevent an unconditional guarantee about what hostile evidence records. N23's completion/value distinction remains sound under that reading.

## 3. The refused-run store plant

On the unmodified archived CLI, in separate fresh scratch stores, `--version` exited 0 and `conformance --jdk <scratch home> --cache <scratch store>` exited 2, with empty stdout and one `JDK_IMAGE_WRITABLE` line. The reference and refused stores were identical including directories, relative file paths and bytes, holding exactly one image record equal to the packaged pin. Each took about **0.44–0.48 wall seconds**. This container refused the scratch home at **S3**, the separate checkout mount; this is not an isolated ownership or byte-mismatch test.

I also implemented the stated comparison around a small library parent and an isolated overlay of `JdkImage`. Its reference calls only `checkedTool`; its refused path calls `EvidenceJvm.command` with the scratch home. The overlay changes only the failure path after the supplied rule throws. Both modes use the same launcher, classes and environment, apart from their fresh store selection. Each pair took about **0.7–0.8 seconds**.

| Failure-path plant | Exact final-store comparison |
|---|---|
| No extra write | Equal; refusal retained |
| Extra entry in the result namespace | Different; caught |
| Extra pin entry in the image-record namespace, with a separate key | Different; caught |
| Another extra image-record key | Different; caught |
| Extra entry written and then removed, including its new directories | Equal; survives |

These are independent probe implementations of the proposed assertion, **not** a run of the builder's amended tests, which are not present at `dfba59a6`. The persistent record plants are extra keys containing the pin; they do not demonstrate that a fully computed refused-home key could pass the rule. Equality would detect that extra path too. No reference was weakened to count only results, and no permanent extra file was ignored.

**N26 — a final snapshot does not establish “wrote no result entry.”** The plan infers that wording from equality after refusal. The transient plant writes an entry with `MemoCache.put`, removes it and its new directories, and keeps exit 2, empty stdout, the original one-line stop and exactly the reference tree. A trace outside the store records the write. Thus the assertion establishes that no extra entry **remains**, not that none was ever published. An eager result writer followed by cleanup is the concrete failure pattern; another process could read a suitably keyed valid entry before cleanup. The probe measures publication/removal of an extra entry, **not** successful replay of a valid method result by another process.

The original empty-store assertion also had this limit, so round 14 does not introduce it. Keep the stop's no-publication intent, but describe the plant as a final-state check. Proving the stronger history would require observing writes/read access, beyond a final snapshot. The specified persistent-write red is useful but does not establish that stronger property.

**Sweep and order.** I searched store counts, existence checks and file walks in tests of `cli`, `jvmrun`, `verify`, `conformance`, `diff` and `fixture`, then inspected the relevant assertions and callers. The two named helpers cover the affected fresh-store refusals. The tool-refusal cases stop before a successful tool check; `--no-cache` cases permit no record; evidence counts address their result subtree; `HarnessTest`'s store assertions address its configured conformance cache, while the image record uses the default store; `DiffTest`'s no-store case uses its fake runner; `ImageStoreProcessTest` and `ImageRecordTest` already assert image records. I found no additional omitted member of the refused-run class. The sweep's broad wording should still classify successful-result tests as outside that class, rather than replace their assertions with a one-record reference.

Source order is unchanged: process rights and the full image rule precede the key and record lookup; a miss hashes before writing; `EvidenceJvm.command` checks the tool before the selected home. The tool's valid record is about a successful check, not evidence from the refused selection. Allowing precisely that record preserves the stop's intent; N26 limits what its final snapshot proves. Nothing here requires alternative B or a change to part 6's order.

## 4. Scope, validation and hand-off

Sections 20.5 and 20.6 retain the eight intended meaning changes, their other-JVM qualification, deferred census, conservative installation refusals and options not taken. N27 concerns a short form, not an intended ninth change. Apart from the refused-store bullet, sweep and red, I found no round-14 wording that requires new runner code or tests beyond 20.7. The 48-judged-CPU-second acceptance remains the builder's next gate constraint; these probes do not establish it.

Scratch evidence: `build/p1-r14-second/` contains the archive/build log, `probe/`, `storeprobe.py`, `store-results.jsonl`, the per-run JSON and write traces, `cli-results.json`, `workerprobe.py`, `worker.log`, `sigquit-dump.txt`, `forged.log`, `mapped.log` and the store-assertion search. API/spec observations are recorded here within the reviewer allowlist. All Achates probes used explicit scratch `ACHATES_CACHE`; the cache-taking CLI command also selected that scratch store. Library probes used explicit scratch stores or uncached worker protocol calls. No installed image, other worktree or shared probe store changed.

`make check-promise` fails exactly the three unapproved drafts, as expected. Foreground **`make t0` passed**: wall **4.2/180 s**, judged CPU **4.6/120 s**, **f1.00**, **Q2/1**, all steps ok, using this container's own `ACHATES_CACHE`. The normal commit hook runs T0 again. No gate, T1/T2 or review set was run or filed under this round's specific brief. No trusted implementation path changed, so no implementation review request is needed.

The **round-14 second-opinion step is complete**. Parent M6-P1 remains in progress for disposition, any revision, human approval, the runner prerequisite and post-approval acceptance. Nothing is pushed.
