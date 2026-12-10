status: findings for the person (promise v4, round 13, second opinion; no approval or rejection)

# M6-P1 — promise v4, second opinion, round 13

2026-10-14. Reviewed `d2f9103f`, limited to `git diff 9ced5384 HEAD -- docs/promise/`, summary section 19, decision **M6-P1, round 13**, and the round-13 amendments to M6-P1-f1, including part 6. Read runner code from **M6-P1-f1 at `dfba59a6`**, without changing that branch. Measurements use my own `git archive` copies of **main at `6fa9d270`** and **`4356d2b8`**, not another session's probes.

**Independence.** I read my round-12 second opinion, the permitted architect/second-opinion STATUS lines and Needs-a-human entries, hash/date history without subjects, the relevant M6 plan/task text, PLAN §9/§13, the ownership contract and the promise's claim, standing conditions, outcomes and evidence clauses. Summary 19 supplied the other review's round-12 F1 (judged paths versus visible paths), O1 (idmapped views), O2 (overstrong check/test descriptions), O3 (worker input and machine resources) and O4 (the counter flag), with its measurements and earlier topics carried there. The permitted architect STATUS and decision repeat these topics/outcomes. **I opened no other review file, no `build/p1-r*-review/` probe source, and no subject-bearing history; I read no round-13 result of the other reviewer.** Archiving the requested revisions did not entail opening their review files. The probes below are my own.

**Property.** Every execution covered by A must agree with its accepted method's model under the complete outcome relation. Round 13 must preserve that boundary, accurately distinguish checked properties from residual obligations, and reuse an image check only under its stated metadata and store conditions, with the rule preceding the record in every process.

**Result.** **N22 is answered.** I found no new execution inside A with a wrong model result, no new unclassified image-write mechanism, and no wording-only addition to what the runner must build or test. The cost diagnosis is independently reproduced. **N23** qualifies “cannot change an accepted method's evidence result”; **N24** asks that approval explicitly cover the residual obligation over the lifetime of a reused record, including between processes. The mapped-write primitive in N24 is already named by part 6; this is an obligation/short-form observation, not a newly discovered primitive or an end-to-end bypass of the installed image. The person decides.

## 1. The wording and N22

“Judges” correctly limits the construction claim to the home, its ancestors, link resolutions and the specified mount-table predicates. Visibility alone establishes nothing about the unjudged C library, backing file or off-path mount. I checked the changed promise short forms, the summary's amended 18.3/18.5/18.6 forms and section 19, and the plan's part-3 qualification, part-4 check, kind table and residual-route statement. Earlier “cannot change” headings have an explicit qualified meaning. I found no additional current claim that visibility is sufficient protection.

The kind sentence now excludes idmapped mounts from its assertion about the store's owners. That does not claim to inspect another namespace, revoke retained authority or certify overlay backing layers. The root-only ownership and write-bit reasoning remains conditional on the residual routes. “Pass the check” and “that the check closes” accurately avoid claiming that every accepted root is immutable against its backing-store writers.

**N22:** route 3 says “among them,” and the kernel/resource inputs have an explicit home in standing condition 2's existing environment/platform defaults. There is no new requirement that procfs, cgroups or CPU statistics remain immutable. A changed affinity alone does not move an otherwise admissible `inc(5)` execution across A. My independent driver, under the six worker flags and fixed `LANG=C.UTF-8`, `TZ=UTC`, returned 6 with either two allowed processors or one; `availableProcessors()` changed from 2 to 1, while `maxMemory()` stayed 518,979,584. No cgroup or host setting was changed. The census search found none of the listed resource-reading calls in the four harness modules' main sources or the models.

## 2. Worker input and N23: values versus evidence status

I reproduced the named pipe route with the actual `WorkerMain` from the `4356d2b8` scratch build, the six new worker flags, and an empty class-layout protocol message. The target is `Probe#inc(I)I`, whose body is `return x + 1`; an independent extraction/check on main records it as accepted.

A separate sibling Python process opened only `/proc/<worker pid>/fd/0` and inserted a call on 99. The controller then sent its intended call on 5. The worker returned, in order:

```text
{"v":"achates-value/0.1","ok":100,"post":[]}
{"v":"achates-value/0.1","ok":6,"post":[]}
```

Both are valid executions on their actual inputs. `Worker.request` takes the next queued reply, without a request identifier, so recording 100 for the controller's row on 5 follows from its code. The probe demonstrates the actual protocol, not a completed differential/evidence run or a persisted poisoned result. Initial exploratory messages omitted the shape or used the wrong wire spelling; the completed probe initializes the shape and uses the documented value version. The final log is `worker-probe.log`.

This supports the new text: an injected input can corrupt the association between a row and an outcome without falsifying the claim about either execution. The store's foreign-result route has the same evidence distinction. For an image-check record, the consequence is broader operationally: extraction itself can run on a nonpinned image; section 1 still excludes that document independently of what the check says.

**N23 — qualify the universal evidence-result sentence.** Summary 19.3 O3(ii) and decision item 5 say resource changes cannot change an accepted method's evidence result. The census supports the narrower assertion about the compared values of completed executions that satisfy A. It cannot establish invariance of evidence status. `same-behavior.md` §5 explicitly records timeouts and failures as nonpassing test outcomes; `Worker.request` kills a timed-out worker and reports a dead worker as an error.

Concrete scenario: run the same accepted `inc(5)` on a platform with enough memory, then under a limit too small to start its evidence JVM. The first can supply the result 6; the second cannot supply passing evidence. The summary itself acknowledges the analogous low-container-memory termination. Independently, lowering **only a child process's** address-space limit to 256 MiB made the same fixed-flags driver exit 1 before entry with “Could not reserve enough space for code cache”; the unrestricted control returned 6. This is a measurement of a process resource limit, **not a changed cgroup or a full evidence invocation**. It establishes the resource/startup distinction, while §5 supplies its consequence for evidence. CPU scarcity likewise can change whether a timed test finishes.

Suggested qualification: no resource-reading dependency changes the compared values of an execution satisfying A; resource exhaustion and scheduling can still change completion, timeout or failure of the evidence run. This neither adds a condition to A nor calls an aborted run an execution. N22's disposition stands.

## 3. Part 6: record ordering, keys and N24

I read `JdkImage`, `MemoCache`, `Main` and `ImageStoreOptions` on the runner branch. The store constructor only retains a path. `checkWithRecord` invokes the rule supplier before key construction or opening the image-record store, validates the record against the pin, and otherwise hashes before writing. Process rights are checked before the walk. The key includes the captured Unix attributes rather than rereading them after hashing; the only excluded attribute is `lastAccessTime`. Command selection makes `--no-cache` disable the record. This is scoped inspection, not the runner task's implementation review or acceptance.

My `RecordProbe` compiles that branch's unmodified `JdkImage` source against the archived runner jars and exercises its actual package functions. Results:

| Attempt | Observation |
|---|---|
| Ordinary file write | Actual Unix-attribute key changed |
| Restore the old modification time | Key still changed |
| Change permissions | Key changed |
| Change only the supplied last-access time | Key unchanged, as specified |
| Same view, record produced by the check | One hash across two checks |
| No store | Hash executed |
| Rule throws before record handling | No store directory created |
| Malformed record, nonpin hash | Rehashed and threw `JDK_IMAGE_MISMATCH` |
| Explicitly forged record containing the pin | Taken without hashing, as the stated store obligation allows |
| Real walk of writable scratch | Refused before record lookup, `JDK_IMAGE_WRITABLE`, S3 for this checkout's separate mount |
| Real walk of installed pin | Passed; 544 judged paths |

The last refusal is specifically S3, not an independently isolated ownership test. Function-level record tests use supplied views of scratch entries and do not claim that those user-owned entries pass the full image rule. No installed file, mount, clock, capability, owner or JDK byte was changed. The observations do not certify all S1–S5 plants or every field test required of the builder.

**N24 — state the record's temporal obligation explicitly in 19.6 item 5.** A retained writable mapping is not detected by a complete metadata key merely because it changes bytes through a file mapping. This exception is already named in section 5, 19.4 and the plan. I measured it, including reuse of a record genuinely written by the check:

1. The parent maps a scratch file, dirties its page with the original bytes, and holds the mapping.
2. Child 1 captures the real Unix view and runs the actual `checkWithRecord`; the hash of the file equals the expected digest, and the check writes the record. Child 1 exits.
3. The parent changes a byte through the retained mapping. No child/check process is running. Nobody changes the record.
4. Child 2 captures the same metadata key. The check returns the recorded digest without hashing, although an independent read now has a different digest.

```text
child 1: key 7f6327dc…; returned 63c1dd95…; hashes=1; actual bytes 63c1dd95…
child 2: key 7f6327dc…; returned 63c1dd95…; hashes=0; actual bytes f0bf4c47…
```

`MappedRecord.java` and `mapped-processes.log` reproduce this in about half a second. The digest comparison and record operations are real; the supplied view bypasses the root-only rule **only for this metadata/cache-function experiment**. It is not a demonstration of a user modifying the installed root-owned JDK. The corresponding permitted-root scenario is an administrator retaining the mapping and making the same write between tool runs.

Linux's [multigrain timestamp documentation](https://docs.kernel.org/filesystems/multigrain-ts.html) describes observable timestamp changes when a queried inode is next stamped. That does not make every subsequent store through an already writable page stamp the inode. Linux 6.14's [file mapping implementation](https://raw.githubusercontent.com/torvalds/linux/v6.14/mm/filemap.c) performs the time update in `filemap_page_mkwrite`. The measured result is consistent with that distinction. The plan also acknowledges older-kernel timestamp resolution, clocks and backing-store writes; none is a universal immutable-image guarantee.

Consequently, “any change between runs gives another key,” and “on any other image it stops unless the record was not written by Achates,” need the residual-route qualification too. A foreign record is **not the only** way to accept changed bytes: an authentic old record can survive a listed key-invisible write. The full part-6 paragraph already recognizes the primitive. However, the old route-1 wording emphasizes administrator action **during a run**, whereas reuse also relies on the intervening history between runs. Item 5's broad “what root does” can cover that history, but the person should not have to infer the longer interval from the mechanism.

Suggested explicit obligation: while an image-check record can be reused, the machine must exclude the listed key-invisible writes **since the full byte check, including between tool processes**, or ensure the old record is invalidated and the bytes rechecked. Item 5 should name that interval alongside the integrity of the store. This identifies a short-form/approval ambiguity, not an additional unlisted route, a new A restriction, or evidence that the scheme fails when its residual obligations hold.

## 4. Independent cost measurements

Scratch archives were built with `:frontend:cli:installDist`. Every tool process used a scratch `ACHATES_CACHE`; cache-taking commands received scratch `--cache` selections, and the set's temporary stores were under a scratch `TMPDIR`. A wrapper logged every tool command and its child CPU. The existing M5-T2c script and its assertions were not changed, and no review set was created as a record.

This container has quota 2 CPUs and cpuset `8,10`, unlike the architect's four-core measurement. These are **raw child CPU seconds**, not load-adjusted gate rows; startup samples are single observations, not medians.

| Measurement | main `6fa9d270` | `4356d2b8` |
|---|---:|---:|
| `--version`, set's Tier-1 options | 0.145 | 1.604 |
| `--version`, default options | 0.214 | 0.529 |
| `--version`, `-Xint` | 0.209 | 59.905 |
| Whole M5-T2c probe, cold scratch store | 18.346 | 125.656 |
| CPU in its logged tool processes | 13.469 | 120.803 |
| Logged tool processes | 42 | 42 |
| Checks | 272 passed | 272 passed |

The whole-set wall times were 13.319 and 119.270 seconds. The command logs show the same mix: 20 extracts, eight checks, seven Lean commands, four fixture commands, two evidence commands and one version query. The evidence commands handle refused fixtures; the script/code audit supports the stated absence of evidence workers, though I did not trace every descendant as an independent process census.

For the projection, I compiled a scratch copy of **`4356d2b8`'s** `JdkImage` with only `actual = hash(home, true)` replaced by `walkImage(...); actual = expected`. Its CLI classpath selects that probe class; the complete rule still runs. The unchanged set passed all 272 checks in **20.484 CPU / 14.647 wall seconds**, about 11.6% above this main baseline. This deliberately bypasses hashing for the cost experiment; it is not a production repair or a sound check, and it omits part 6's key/record overhead. It supports the diagnosis, not certification of the required 48-judged-CPU-second lane-T row.

The fixed-flags driver startup cost 0.027 CPU seconds with sharing automatic and 0.044 with sharing off. The effect is small beside the tool's interpreted hash, and is not the explanation for this set's rise. I did not rerun a gate, change the set/caps/budgets/shares/limits, or treat these raw measurements as its acceptance. The builder's next gate and total accounting remain required.

## 5. Meaning, approval, runner scope and completion

**19.5:** I found no ninth meaning class or alteration of the eight-item account in this round. The pinned-JVM/other-JVM qualification still matters: the new platform examples do not demand immutability of kernel inputs, and the protocol/store effects do not redefine an execution. An image check passing does not bring a document extracted on a nonpinned JVM into the claim. Same-behavior is unchanged by this round. N23 concerns test outcomes; N24 concerns evidence/tool-machine obligations.

**19.6:** item 5 clearly tells the person that the new user-writable hash record can be forged and can affect the tool's own image check, with documents produced on another JVM excluded from the claim. It also retains the backing-store, debugger/counter and worker-input obligations. N24 asks it to make the authentic-record lifetime explicit as well. Conservative installation refusals, the eight changes and their qualification, runner-first merge/recomputation, deferred census and options not taken remain visible. No permission to broaden A, add a flag or change the store rule follows from this review.

**19.7:** the wording amendments add no new census run, plant, command-line option or mechanism beyond part 6. The existing census rows explicitly stand. Part 6 adds the record/key/order and its tests; it changes code hashes on the branch, while the planned merge already recomputes the affected results. The 48-second row is an additional acceptance constraint, not a raised cap. Nothing in this review establishes that it has passed.

Scratch record: `build/p1-r13-second/`, particularly `measure.py`, `measure.jsonl`, `setprobe.py`, `*-commands.jsonl`, `*-set.log`, `set-results.jsonl`, `projectprobe.py`, `projection-results.jsonl`, `probe/achates/verify/{RecordProbe,MappedRecord}.java`, their logs, `Probe.java`, `workerprobe.py`, `worker-probe.log`, `inc.ir.json`, `inc.manifest.json`, and `starts.jsonl`. API/spec observations are recorded here within the reviewer allowlist. No probe used the container's shared Achates store; no installed image or other worktree changed. The tiers retain this container's own `ACHATES_CACHE`.

`make check-promise` fails exactly the three unapproved drafts, as expected. Foreground **`make t0` passed**: wall **4.3/180 s**, judged CPU **4.8/120 s**, **f1.00**, **Q2/1**, every step ok. The normal commit hook runs T0 again. No gate or T1/T2 was run under the specific brief; the set runs above are scratch measurements, not gate/review-set records. No trusted implementation path changed, so no implementation review request is created.

The **round-13 second-opinion step is complete**, with N22 answered and N23/N24 for the person. Parent M6-P1 still needs disposition, any revision, approval, the prerequisite runner merge and post-approval acceptance. Nothing is pushed.
