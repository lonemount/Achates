status: findings for the person (promise v4, round 12, second opinion; no approval or rejection)

# M6-P1 — promise v4, second opinion, round 12

2026-10-14. Reviewed `49e6ac71`, limited to `git diff 64ce3fa4 HEAD -- docs/promise/`, summary section 18, decision **M6-P1, round 12**, and the in-place round-12 amendments to M6-P1-f1's plan. This reviews the wording and its specified construction, not the runner implementation or its gate.

**Independence.** I read my round-11 second opinion, the permitted architect/second-opinion STATUS lines and Needs-a-human entries, hash/date history only, the relevant M6 plan/task text, PLAN §9/§11.7/§13, the ownership value/call contract, and the promise's claim, outcome relation, standing conditions and evidence clauses. Summary 18.1 supplied the other review's round-11 F1 (debugger scope), O1 (`nouid32`), O2 (another store holding the root's backing), and O3 (external libraries/data/shell and performance counters); section 18 also supplies its measurements and the observations carried from earlier rounds. The permitted decision and STATUS entries repeat those and earlier topics/outcomes. **I opened no other review file, no other reviewer's probe source, and no subject-bearing git history. I read no round-12 result of the other reviewer.** No `build/p1-r*-review/` directory was opened. The new probes are my own.

**Property.** Every execution covered by A must agree with its accepted method's model under the complete outcome relation. Round 12 must accurately separate what the image rule establishes from the machine obligations it leaves unchecked, preserve the stated other-JVM boundary and eight-item account, and leave M6-P1-f1's construction and tests unchanged.

**Result.** **S15 is answered by the conditional wording and explicit approval obligation.** I found no new in-A mismatch, no additional unnamed way to change an accepted image beyond the stated residual routes, and no round-12 change to the runner's required implementation or tests. **N22 below is a completeness observation:** the new outside-home list must be read as examples; the JVM also reads kernel and cgroup data. The performance-counter route and the measured distinction between its two flags are confirmed. The person decides; this report supplies neither approval nor rejection.

## 1. S15 and the store rule's boundary

Round 11's two concrete roots remain accepted: root `ext4` on the user's loop backing file, and root `overlay` over a user-served lower. Round 12 now says exactly that in section 5, summary 18.3/18.6 item 5, and the plan's *What the rule closes, and what it leaves*. It also says that a user allowed through these routes can change the image after the check, invalidating it. No new mount, capability or root action during the run is required by this explanation. That answers S15's distinction between who selected the installation and who can subsequently change its bytes.

I checked the promise's three changed short forms, the plan's part-3 note and part-4 statements, its class and root-choice arguments, and the summary's replacement/qualification of the earlier forms. Section 5 no longer asserts an unconditional immutable-image check; `soundness.md` sections 1 and 7 carry the same qualification, including the exception to “by construction.” The plan still uses “cannot change” in headings and old task descriptions, but now expressly scopes those forms to its single conditional statement. The historical round-11 decision is superseded on this point by round 12, rather than silently rewritten. I found no independent current stronger claim after applying these explicit qualifications.

The narrowed construction claim is the rejection of the runner's rights, nonidentity user mappings, another mount on a judged path, an unlisted root kind, and an idmapped view of the root store that the runner sees. It is not a proof about backing storage, hidden mount namespaces or administrator-granted authority. The earlier S15 scratch measurement is enough for the residual loop case; no mounted-root experiment was attempted again and no mounted filesystem was modified.

Additional scenarios considered: an idmapped view in another mount namespace, an administrator-provided write service, and a writable descriptor retained from before root protected a file. These illustrate authority beyond the inspected owners/modes/mounts, which route 1 leaves to the system; they do not warrant reading the check as revoking existing authority. An idmapped mount of another store holding an overlay layer is explicitly route 2 now. I found no new unclassified accepted installation within this scope. This is not a certification of arbitrary kernel configurations.

**Approval clarity:** 18.6 item 5 names both accepted roots on the user's bytes, the debugger and counter-file writes, and asks the person to accept these as machine obligations. The person is told what the construction does not establish. PLAN §9's tests cannot establish the host's hidden layer writers or future administrative actions; the text no longer offers those tests as doing so.

## 2. Kinds, `nouid32`, and the corrected 17.4 row

I independently read Linux 6.14's ext4 inode-load and permission paths. In `__ext4_iget`, `i_uid` starts with the low 16 bits and receives the high bits only without `NO_UID32`; that is the in-memory owner used by permission checking. The revised reason correctly concerns the owner shown and checked, not an assertion that mount options can never affect the reported owner. I found no mode-bypass mechanism in that change. This does not protect the underlying device or overlay layers. Sources: [ext4 inode loading](https://raw.githubusercontent.com/torvalds/linux/v6.14/fs/ext4/inode.c), [ext4 file inode operations](https://raw.githubusercontent.com/torvalds/linux/v6.14/fs/ext4/file.c), [VFS permission checks](https://raw.githubusercontent.com/torvalds/linux/v6.14/fs/namei.c).

The corrected row for an idmapped mount of another store remains an accepted S5 input: its device differs from the root's. If that other store holds the root's layers/backing, acceptance is not evidence that it changes nothing relevant. The route-2 qualification now says this. No row or plant needs to change to express it.

## 3. Debugger and performance-counter wording

The debugger sentence now says **of the pinned JVM**, then points elsewhere for another JVM. On the pinned JVM, a frame/heap write during the activation violates *Nothing outside the JVMS*. On another JVM, an otherwise admissible `inc(5)` execution returning 6 can meet the first way despite such an intervention: the pinned witness, not this execution, bears that standing condition. The explicit qualifier preserves 18.5 item 5(ii), rather than imposing a new condition on the other execution. Read-only access and a write completed before entry are not excluded by this sentence alone.

**Independent measurement of the counter route.** I started child JVMs with `LANG=C.UTF-8`, `TZ=UTC`, and the six worker flags from section 5. A small driver calls `inc(5)`, reports readiness and waits for the controller. The ordinary worker launch maps `/tmp/hsperfdata_agent/<pid>`; both proposed flags remove that mapping. For the internal-management probe only, two `--add-exports` arguments expose `sun.management` and its counter interfaces; this is an instrumented control, not an exact evidence command line.

In that control, the parent opened only its own child's performance file (uid 1000, mode `0600`) and wrote eight bytes at offset 136. The live JVM's next internal-management read reported:

```text
sun.rt._sync_Deflations: 0 -> 1234567
runtime counters: 33 -> 33
class-loading counters: 31 -> 31
done=6; exit=0
```

No ptrace or `/proc/<pid>/mem` access was used for this write. It is a real change visible inside the JVM, not merely a changed pathname or an unrelated replacement file. The trace probe described below is a separate process. The write occurred while the driver waited, not during the tiny `inc` activation: it demonstrates the primitive and does not purport to be an in-A counterexample.

The two controls reproduced section 18.4:

| Flag added | Shared counter mapping | Internal runtime/class-loading lists | Driver result |
|---|---|---|---|
| None | Present | 33 / 31 | 6 |
| `-XX:-UsePerfData` | Absent | 0 / 0 | 6 |
| `-XX:+PerfDisableSharedMem` | Absent | 33 / 31 | 6 |

The six processes each took 0.036–0.061 wall s. The [OpenJDK 21 shared-memory implementation](https://github.com/openjdk/jdk21u/blob/jdk-21%2B35/src/hotspot/os/posix/perfMemory_posix.cpp) creates a writable shared mapping and uses ordinary memory with `PerfDisableSharedMem`. Source inspection explains the mechanism; the installed pin's behavior is the measurement above.

The counter sentence explicitly restricts its A exclusion to the pinned JVM. An external modification during the activation falls under the existing state condition; v2 already had that condition. On another JVM the first-way qualification still applies. This adds no ninth meaning class. “Whatever the system lets” should be read in its immediate tracing context: file access does not require ptrace permission. It should not be used as a claim that Unix ownership overrides every possible mandatory-access policy or namespace isolation; those were not measured.

**18.4's recommendation:** the measured preference for retaining counters with `PerfDisableSharedMem` is supported. Retained lists and this unchanged computation do not establish observational equivalence for all JDK methods or external tools. The summary limits its claim to the measurement and postpones the flag: adopting it would change the exact command line, reference options and runner tests. I make no such change here.

## 4. N22 — route 3's enumeration is not a complete inventory of outside-home reads

**Where:** section 5's newly expanded third route, summary 18.2/18.3/18.4 and the plan's matching row.

**Concrete program and launch.** A driver containing `static int inc(int x) { return x + 1; }` calls it with 5 and prints the result. A read-only syscall observer followed `/bin/sh -c 'exec /opt/java/openjdk/bin/java … -cp <scratch> Probe'`, with the six worker flags and fixed environment above. The child finished with `inc=6`, `done=6`, exit 0, in 0.070 wall s. The observer records syscall entry/exit using `PTRACE_GET_SYSCALL_INFO`, including reads with a positive byte count, rather than treating every attempted open as a successful read.

Besides the named libraries, locale/character-set data, shell and counter file, it observed these successful reads:

| Outside-home input | Observed read |
|---|---|
| `/sys/fs/cgroup/cpu.max` | 14 bytes, twice |
| `/sys/fs/cgroup/memory.max` | 11 bytes |
| `/sys/devices/system/cpu/possible` | 5 bytes |
| `/proc/meminfo` | 1024 + 507 bytes |
| Other kernel inputs | process cgroup/mount/stat records, `/proc/stat`, CPU online/microcode and transparent-huge-page settings |

These are inputs requested by HotSpot's OS/container support, not simply locale data. [OpenJDK's cgroup-v2 implementation](https://github.com/openjdk/jdk21u/blob/jdk-21%2B35/src/hotspot/os/linux/cgroupV2Subsystem_linux.cpp) explicitly reads `cpu.max` and `memory.max`; [its Linux support](https://github.com/openjdk/jdk21u/blob/jdk-21%2B35/src/hotspot/os/linux/os_linux.cpp) reads further kernel information. The trace also reads account/name-service data and UTC zone data, and maps `/etc/ld.so.cache`; these fit the already named C-library/dynamic-linker categories. The driver's class file is the explicit class-path input, already described by section 5. No additional user-owned mapped file was observed beyond the performance file.

**Interpretation and disposition.** The broad category “what the JVM … run and read outside the home” can cover these kernel inputs. The colon followed by only the C library/data, linker and shell must therefore be read as examples, not an exhaustive inventory. If completeness is intended, the missing category is **operating-system and container configuration/runtime data**. An explicit “including” and that category would remove the ambiguity. This is a scoped wording observation, not an additional image-write exploit or a demonstrated soundness failure.

In particular, normal changes to kernel statistics are not external writes into the JVM's mapped counter region. Do not turn this observation into a new condition requiring every kernel input to be immutable, or silently move ordinary executions across A's boundary. Nothing here justifies changing S1–S5, adding a pin for procfs, or changing M6-P1-f1's acceptance. No kernel resource limit or configuration was changed by the probe.

## 5. The lists, runner scope, and completion

**18.5:** I compared its eight-item account with the prior account and the actual round-12 promise diff. The debugger repair restores the documented item-5 qualification; S15 describes evidence protection; the kind/backing reasons change no admissibility rule; the performance-file exclusion follows the existing pinned-JVM state condition. I found no ninth independent change or undisclosed widening/narrowing from this round. This conclusion is limited to round 12, not a fresh audit of all prior rounds.

**18.6:** the list includes the provisional operator answers, the eight changes with their qualification, the full draft for approval, runner-first merge/recomputation, conservative installation refusals, the residual machine obligations and debugger/counter routes, the earlier answers and deferred census. The counter flag is explicitly not taken. N22 qualifies an exhaustive reading of the outside-home examples; it does not revoke the stated general obligation.

**18.7:** the plan diff changes explanations and qualifications. S1–S5, the whitelist, stop codes, keys, plants, exact launch arguments and acceptance remain unchanged. The provision that the existing census rows remain measurements and need not be run again resolves the otherwise possible reading that the newly named counter file creates another required plant. I did not inspect or modify M6-P1-f1's checkout or implementation, and make no claim that its gate passed.

Scratch: `build/p1-r12-second/Probe.java`, `Counters.java`, `counters.py`, `counters-results.json`, the per-process maps, `trace.py`, `trace.json`, `trace.out`, and the source excerpts under `sources/`. An unused C tracer could not be compiled (no C compiler); the completed observer is Python calling the system's ptrace interface. API/spec observations are recorded in this review within the reviewer allowlist. No probe ran Achates, used its shared store, changed the installed JDK image, added a fixture/review set, or changed a budget, input population, CPU share or wall-clock limit.

`make check-promise` fails exactly the three unapproved drafts (`assumptions.md`, `same-behavior.md`, `soundness.md`), as expected before the person's approval. Foreground `make t0`, with the container’s own `ACHATES_CACHE` unchanged, passed: wall 4.3/180 s, judged CPU 4.7/120 s, f1.00, Q2/1; every step ok, Gradle memoized, no affected fixtures or differential results. `git diff --check` is checked before committing, and the ordinary commit hook runs T0 again. No gate or T1/T2 was run, as the specific brief requires.

The **round-12 second-opinion step is complete**, with S15 answered and N22 recorded for the person. Parent M6-P1 remains in progress for disposition, approval, the prerequisite runner merge and post-approval acceptance. No trusted implementation path changed, so no implementation review request is created. Nothing is pushed.
