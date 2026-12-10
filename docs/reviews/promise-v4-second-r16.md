status: findings for the person (promise v4, round 16, second opinion; no approval or rejection)

# M6-P1 — promise v4, second opinion, round 16

2026-10-14. Reviewed `904133da`, limited to round 16: `git diff df1af390 HEAD -- docs/promise/`, summary section 22 and its appendix, the round-16 marks in 21.2/21.3/21.4/21.6/21.8, decision **M6-P1, round 16**, and the plan's part 7 and three command lines. Read the applicable PLAN §§9, 10.3 and the promise/ownership contracts. This is the promise-package second opinion, not the implementation review of part 7.

**Independence.** Read my round-15 review. Read only the permitted architect/second-opinion STATUS entries and Needs-a-human entries, and hash/date history without subjects. Summary 22 supplied the other review's **round-15** topics F1–F5 and O1–O3: the cut worker reply, short-form qualifications, old extractions, correction labels, omitted approval items, inherited resource limits, store selection and the runner revision. The permitted architect entry and decision repeat those topics. **I opened none of the other reviewer's package reviews, read no round-16 result of that reviewer, and opened no `build/p1-r*-review/` source.** The reference to its F1 below means the description authorized in section 22, not an independent reading of that review or its probe.

**Property.** Every execution in A must agree with its accepted method's model under the complete outcome relation. Round 16 must preserve that boundary, describe the runner's terminator checks and remaining obligations accurately, and give the person an approval list whose short forms retain the text's conditions.

**Result.** N28–N32 are answered; O15 is substantially answered, with one residual wording point below. I found no new in-A model mismatch, unnamed image-write route, or execution moved across A by the two changed promise passages. Findings **N33–N35** concern the account of batch results, the census's completeness/classification, and the approval list. R1/R2 address the measured four-reader defects; the census needs the distinctions below before it can substantiate its universal statements. The person decides; this review neither approves nor rejects.

## 1. Round-15 follow-through and the two promise passages

- **N28:** the signal sentence now limits subsequent calls to those actually made and states the fourth-failure cap and unattempted suffix. That matches `5595469b`'s `BatchProcess` loop. It no longer promises a fifth attempt, and does not require changing the cap.
- **N29:** B1 and B3 retain “with other bytes”; B3 expressly permits the pinned bytes wherever read. The exact-byte `--patch-module` example from my previous review no longer changes sides merely because of its loading mechanism.
- **N30:** B8 limits the exclusion to extraction on another JDK, including an older build's extraction there; an older build on the pinned JDK keeps the claim. No categorical exclusion of old builds remains.
- **N31:** B12 now uses the general predicate, no pinned execution in A on the same abstracted arguments. The promise distinguishes an unbuildable argument from a buildable `int` argument that asks for an unbuildable array during the activation. My fresh `allocate(Integer.MAX_VALUE - 1)` probes returned `OutOfMemoryError: Requested array size exceeds VM limit` under both `-Xmx64m` and `-Xmx3g`, in **0.020 and 0.032 s**. No multi-gigabyte array was allocated. I checked [JVMS §6.3](https://docs.oracle.com/javase/specs/jvms/se21/html/jvms-6.html#jvms-6.3) and [newarray](https://docs.oracle.com/javase/specs/jvms/se21/html/jvms-6.html#jvms-6.5.newarray): resource failure is distinct from the instruction's ordinary allocation semantics. This supports 22.7's stated reading of the choice clause. Another implementation satisfying the second way remains a semantic scenario, not a JVM installed or measured here. The definition of that way is unchanged.
- **N32:** C2 and D1 now point to C5. C5 names foreign records and subsequent image changes, including changes during a checked process's lifetime. The previously planted-pin-record scenario is expressly a limit of the guarantee. No new image-write route was needed.
- **O15:** C16 spells out the three alternatives and gives individual reasons instead of attributing one benefit to every option. Its remaining description of cost projection is O16 below.

The signal passage describes the **future fixed runner**, as the task and approval order expressly say. The archived branch has not implemented that property yet; its current failures are expected reds, not evidence that the promise has silently moved an execution into or out of A. The distinction between a killed activation, a killed reply writer and an idle worker remains essential: losing the reply cannot manufacture evidence of an outcome, while a kill between calls ends no activation. The pinned-JVM/state-outside-the-JVMS qualification remains in C12.

## 2. N33 — a cut batch reply can pass, not only become a stored failure

Summary 22.3's `BatchProcess` row says a cut line is not in the value format, so it never passes. The plan's **“main has the same defect”** bullet repeats that conclusion. It is false when only the newline is missing, a cut that P3 itself explicitly includes.

**Measured program/input.** A protocol child reads one row, prints exactly

```text
{"v":"achates-value/0.1","ok":7,"post":[]}
```

without its newline, then executes `kill -9 $$`. The unmodified archived `BatchProcess` returns that text as the row, with **crashes=0**. The unmodified archived `Verdict.of`, comparing it with the same complete outcome, gives **EQUAL**. The corresponding control with a newline is EQUAL too; a cut before the closing `}` is UNREADABLE. The three batch portions took **27, 2 and 2 ms**. These used `5595469b`; the output-reading and batch-accounting code in question is also `main`'s (`311e68ef`).

Thus the existing conformance and differential storage predicates have no crash/timeout flag to prevent storing the equal result. That last statement is **source inspection** of `Harness` and `Diff`, not a claim that this small probe ran a complete differential or conformance operation. The probe measured the actual batch and actual comparison, not a simulated parser.

**Consequence/remedy.** Describe a cut batch row as potentially **a pass or a failure**, depending on the cut and opposite outcome. Stored passes are not limited to the worker/monitor example. R1 already closes this case; keep P3's missing-newline case and assert the crash/no-store result. This finding requires no additional mechanism or input-count increase. The no-newline result alone is not a model mismatch: the returned value in this example is correct, but the protocol record is incomplete.

## 3. N34 — “every reader” and “holds” overstate what the census establishes

There are two distinct issues, neither a measured SIGKILL bypass of R1/R2.

**A. Some listed output is parsed for a judgment, and some “holds” readers accept EOF as a line end.** On `main`, `RunCatalog.suiteOutcome` splits the captured text with `split("\\R")`, searches for one summary, and compares its counts and status. It does not require the final newline, nor require that summary to be the last line. `LeanBuild.failureKind`/`lakeRefused`, and the mutation harness's copy, also parse build output to distinguish a code refusal from a harness failure. The table's description of `lake build` output as only a message, decided by exit status, misses that use.

I compiled **main's unmodified `mutation/RunCatalog.java`** and used its real `run` and classifiers on tiny child processes. The probe took **0.058 s**:

| Child output and exit | Actual classification |
|---|---|
| `1 operation(s) run, 0 failed\n`, exit 0 | PASS |
| The same summary with its final newline omitted, exit 0 | PASS |
| Whole summary, then `truncated-tail` without a newline, exit 0 | PASS |
| `✖ [1/1] Building X\nerror: X.lean:1:1: bad` without a final newline, exit 1 | `lakeRefused=true`; proofs suite FAIL |

These are deliberately incomplete **clean-exit** outputs, not genuine Lake refusals or signals disguised as exit 0/1. They establish the reader's behavior. A direct killed child's abnormal status is still rejected; I found no contrary example. On `M5-mutdeep-f2`, `closing` improves the count/status and last-record checks, but still uses `stdout().lines()` and accepts the closing record without its newline. Length-framing elsewhere does not fix this text reader.

The round's stated class includes a record read without its terminator, and P2 explicitly tests ordinary exits as well as kills. Under that class these readers cannot simply be called terminator-safe. If they are intentionally exempt because their **particular producer plus exit contract** establishes completion, say so and distinguish that claim from an actual terminator check. In particular, describe the L1/L2 parser as a judgment reader, not a message-only drain. Mutation remains C1's frozen scope: route its classification/terminator question as a note, as already done for `TraceRecord`; this is no instruction to change frozen code here or to rerun C1.

**B. M5-T7d's outer framing is not its entire reader census.** At `0cd942df`, `scripts/lean-runner/LeanRun.java` has production readers not listed in 22.3:

- `capture` reads the inner `lake --version` and `lean --version` outputs for the identity. It checks exit 0, but takes EOF without requiring a newline.
- `execute` waits for a tool and reads its redirected `privateLog`; this output is then transported in the framed reply.
- `probe` reads the CPU or hash record from a child's output file and packages it with the child's status. The CPU form accepts digit strings after `strip`, with no terminator check; consumers must retain the status test.

`LeanRunClient`'s structured reply framing is good: it checks status agreement, length, exact body length and trailing bytes. That proves the outer response complete, not that every inner child-output record was complete. Its `--program` response is also a separate NUL-terminated command-array protocol, rather than the structured length-framed response; its reader checks the terminal empty field and status.

The recursive `scripts/lean-runner/` sources are missed by a literal `scripts/*.java` search. **Extend the census's search or explicitly name this directory and classify these readers.** For the inner identity, a killed child is already rejected by its nonzero status; I did not find a killed-version-to-key case on this branch. For the log and probe paths, this review establishes the missing sites, not a changed judgment. Their omission nevertheless prevents the stated “every place”/“no other reader” claim from following from the listed sites. Preserve this distinction when routing the merge alongside part 7.

## 4. N35 — C16's “any setting” permits tracing where Linux forbids it

C16 says that refusing a host whose `ptrace_scope` is 0 would not exclude an ancestor, **“which any setting lets trace it.”** The governing promise says **where the system lets it**, and gives the descendant-only policy as an example. The list drops that qualification and is wrong for Yama modes 2 and 3.

**Concrete scenario.** An ordinary user, without `CAP_SYS_PTRACE`, starts the runner on a host with `kernel.yama.ptrace_scope=2`, then tries to attach from the ancestor process. Yama permits only a process with that capability, including for a child's `PTRACE_TRACEME`. Mode 3 disallows those tracing routes altogether. This follows directly from the [Linux kernel's Yama documentation](https://docs.kernel.org/admin-guide/LSM/Yama.html). The current container reports mode **1**; I did not change the sysctl or claim to have run on a mode-2/3 host.

**Remedy.** Say that merely refusing mode 0 still permits mode 1, in which an otherwise authorized ancestor can trace the worker. That is enough to support deferring that particular check. It does not require taking a new security option, changing the fixed command line, or adding an assumption. C11 and the promise's system-qualified debugger statement can stay as they are.

## 5. The approval list, remaining observations and what held

I traced A1–A6, B0–B12, C1–C17 and D1–D5 against their referenced text and the round's changes. Beyond N35 and the following observation, I found no new missing approval category or incorrect v2-correction label. In particular: A3 and B11 now carry their narrowing labels; B0 reaches A3 and retains the first-way qualification; A4–A6 explicitly cover the newly listed lifter trust, classpath reading and module access; B5 retains the second-way choice and A3; C1/C14 distinguish environment variables from inherited affinity/limits; C6 includes `ACHATES_CACHE` stores; C13 retains the deferred fixture census; C15 limits its plants to final contents of a fresh store; C17/D1 disclose the runner prerequisite and planned key movement.

**O16 — O15's cost-projection phrase is still slightly overstated.** C16 now spells out the alternatives, but still calls all three “ways to cut part 6's cost”, including “project the cost with part 6's own key and stores”. Projection measures cost; by itself it changes no run and cuts none. “Three cost-related alternatives” or a separate measurement clause would finish O15's wording repair. This requests no optimization or further gate.

**R1/R2 and plants.** I found no additional cut accepted by the stated R1 rule in its two named line readers: requiring the actual `\n` handles the monitor tab, partial findings, partial JSON, missing-newline and clean-exit cases. R2 rejects the measured identity and vector cases below. The natural interpretation of “each plant red” must remain the one already explained within P1/P2: a plant exposes at least one old failure, while its controls and cuts already rejected by the old parser stay green. P1 explicitly includes such a control; malformed partial worker replies can already fail before the terminator fix. I found no plant group that cannot expose the old reader as specified. No part-7 implementation was available at the pinned review revision to test green.

**Other branches/readers.** Read `C1-codecache-f1` at `20eb0c66`: the compiler reply checks magic, code, length and exact body length; a partial field/body fails. Read `M5-mutdeep-f2` at `ba68962f`: `TraceRecord.read` has the documented end-row/newline limitation, and readiness readers use `readLine`; the routing note is appropriate. Read `M5-T7d` at `0cd942df`: its abnormal-exit accounting complements R1 but does not replace it. Read `M4-T10` at `d12a7873`: its old batch reader has the same EOF behavior. `Git.cat-file` explicitly requires header/body terminators. Build/registry readers with status checks do reject direct abnormal exits; N34 distinguishes that fact from universal terminator validation.

**Stored results and route.** The corrupt-line results can predate the fix and carry no provenance bit that distinguishes the cut. The relevant worker, differential, conformance, vector and evidence keys include code changed by the runner branch; part 7's shared reader in `frontend/verify` is included too. Thus, for the updated runner, the planned merge invalidation addresses these old result keys without a second standalone recomputation. The omitted conformance jar in the differential key is the already disclosed latent gap, not newly fixed here. The C1 freeze and first-window ordering support using part 7; this review makes no claim that old C1 results have been independently revalidated and asks for no C1 rerun. N34's additional census sites should be stated and routed, not silently folded into a claim that this merge repairs them all.

## 6. Probe record and validation

All execution used my own `git archive` copies under **`build/p1-r16-second/`**. No branch or other worktree changed. The 50 unmodified Java sources of `verify`, `value`, `conformance`, `jvmrun`, plus `Fingerprints`, compiled against the checkout's installed dependency jars in **1.437 s**; the archived pin resource was included. The unmodified main mutation harness compiled with its small driver in **1.006 s**. These are targeted source/library probes, not a full build or suite of either branch.

`ProtocolProbe.java` and `run-protocol.py` reproduce the batch, identity and vectors probes. The whole Java probe took **0.485 s**:

| Archived reader / supplied output | Old result |
|---|---|
| Both identity captures: print `Lake version 5`, then SIGKILL | Both return the cut text |
| Vectors: whole success count, exit 0 | PASS, one stored result |
| Vectors: success count missing only newline, exit 0 | PASS, one stored result |
| Vectors: kill inside count line | FAIL, one stored result |
| Vectors: kill before count line | FAIL, one stored result |
| Vectors: zero-failure count but exit 1 | FAIL, one stored result |
| Vectors: one diagnostic, whole failure count, exit 1 | FAIL, one stored result (the control to preserve) |

Each vector case used its own fresh scratch store and an explicit stand-in runner; no real Lean build was run. The identity probe directly invoked each archived capture method; it did not assert that a complete command had stored a result under that identity. `MutationClosingProbe.java`, `AllocationProbe.java`, `protocol-results.json`, `mutation-results.json`, `extra-results.json` and `compile.json` retain sources, output and timings. The report above supplies the small child outputs so the findings are reviewable without another reviewer's probe.

No Achates CLI process ran. Every Java/library probe had `ACHATES_CACHE` under this scratch directory; the image checker additionally used `JdkImage.recordStore(null)`. No shared result store, installed-image file, sysctl, product source, fixture, golden or promise file was changed. API/spec observations are recorded here within the reviewer allowlist. No review set was filed or run.

`make check-promise` fails exactly the three unapproved v4 drafts, as expected. Foreground **`make t0` passed** with the container's own `ACHATES_CACHE`: **4.1 s tier wall**, **4.5 judged CPU s / 120 s share**, **f1.00**, **Q2/1**, every step ok (4.727 s command wall; `build/p1-r16-second/t0.log`). The normal commit hook runs it again. **No gate or T1/T2 run**, as this round's specific brief requires. No implementation review request is needed for these review/status-only changes.

The **round-16 second-opinion step is complete**. Parent M6-P1 remains in progress for the person's disposition, the runner prerequisite, approval and post-approval acceptance. Nothing is pushed.
