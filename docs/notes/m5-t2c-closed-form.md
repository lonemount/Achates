# M5-T2c: the closed form before round 4 — evidence

Architect, 2026-10-10, on branch `M5-T2c` at `69aa706b`. The evidence for decision "M5-T2c, the person's fourth round and the
closed form" (`docs/decisions.md`). Read, not run: the review rounds, the builder's notes, the lifter's code, the pinned ASM's bytecode.
No product run was made for this note: every number below is a round's or a builder's measurement, cited.

## 1. The chain, one repair at a time

| Round | Finding | What the branch did then | What the repair added |
|---|---|---|---|
| 1 | F2: in a caller that step 1 or 2 refuses, an `arraycopy` of two `int[]` does not link (E2 3 has no exception for a refused caller) | E2 3 read the frames of step 3, which exist only when steps 1 and 2 found nothing | `41b956fb`: the analysis runs in such a caller, lazily, at its first `arraycopy` |
| 2 | F4: in a class that HotSpot rejects, that analysis throws and the whole run stops | the analysis' failure was the tool's (L12's, extended without text) | `2875e31d`: `TypeAnalysis.analyzeRefused` takes any failure, `StackOverflowError` and `OutOfMemoryError` included, as "no type" |
| 3 | F5: "no type" from the tool JVM's own errors makes the document depend on `-Xss`, `-Xmx`, `-Xint` and the JIT (2 of 4 runs differ) | — | — |
| 3 | N10: the analysis meets `jsr`/`ret` for the first time; ASM's subroutine work is superlinear (8,000 sites: over 300 s) | — | — |
| 3 | N11: `main`'s step-3 analysis has F5's stack dependence on an unrefused method (tool failure in 1 of 3 runs at 3,000 levels) | — | — |

Every finding after F2 comes from one fact: F2's repair runs the analysis on methods that the lifter never analysed before. Those are
methods with an instruction or a table that step 1 refuses (`jsr`, `ret`, an exception table, a monitor), or in a class that need not
verify (L12 refuses them "whether or not its class verifies"). Each kind is a new input for ASM's `Analyzer`.

## 2. The pinned ASM (9.10.1), read with `javap -p -c`

Jars: `asm-analysis-9.10.1.jar` and `asm-9.10.1.jar` in the build's Gradle cache (`/cache/gradle/caches/modules-2/files-2.1/org.ow2.asm/`).

- `Analyzer.analyze` calls `findSubroutines(maxLocals)` for every method (offset 226), and that calls
  `findSubroutine(0, main, jsrInsns)` (offset 23). So the walk below runs in every analysis, step 3's included.
- `findSubroutine` walks with a work list, but recurses at the default of a `tableswitch` (offset 204, after `TableSwitchInsnNode.dflt`)
  and of a `lookupswitch` (offset 300, after `LookupSwitchInsnNode.dflt`). Its depth is at most one level per switch instruction. A
  `lookupswitch` takes at least 9 bytes (opcode, 0 to 3 bytes of padding, `default`, `npairs`), so 65,535 bytes of code hold fewer than
  7,282 of them. This is F5's `DeepDefaults` and N11.
- A `jsr` (opcode 168) is only collected (offset 134). The work for nested subroutines, and the subroutine state that `merge` carries,
  run only when that list is not empty (`findSubroutines`, offsets 35 to 145). This is N10's superlinear part. A method without `jsr`
  never enters it.
- Exception handlers: `analyze` builds, for every entry of the exception table, a list entry at every instruction in its range (offsets
  102 to 218), and the main loop merges a handler frame for every handler of every instruction it runs (offsets 1124 to 1259). The work
  and the memory are of the order of (entries × range). The exception table can hold 65,535 entries over 65,535 bytes of code. Step 1
  refuses every method with a non-empty table (`EXCEPTION_HANDLER`), so step 3 never meets one. F2's repair would have met them.
- `ClassReader.readElementValues` and `readElementValue` call each other (an annotation's nested values), whatever visitor is passed
  (also `null`). Only the attribute's `u4` length bounds the depth. This runs for every class file the reader parses, outside any analysis
  of a method: a member of the family that M5-T2-f1 closes (CF5 in its design), not of this task.

## 3. What the closed form costs, from the record

- **Lifted methods, verdicts, goldens, stored evidence:** none move. Before F2's repair (`7a076369`) the lifter read E2 3's types only
  from step 3's frames, which is the closed form. F2's repair (`41b956fb`) and F4's (`2875e31d`) changed no golden, no stored evidence
  result and no verdict header outside the reviewer's set (`docs/notes/m5-t2c-refused-callers.md`; `docs/notes/m5-t2c-f4-audit.md`: all 1690
  IR/manifest pairs and 8730 Lean files equal). B1's seven evidence entries are E2's scalar and `copyOf` rows, not refused callers'
  `arraycopy`.
- **Real code:** round 2 measured F2's repair on eight real jars of the install (`asm`, `asm-tree`, `-analysis`, `-commons`, `-util`,
  `picocli`, `jackson-core`, `jackson-databind`; 10,190 methods by `achates scan --all`): the `arraycopy` of 9 refused callers links,
  "one `UNKNOWN_EXTERNAL` fewer each, one near-miss more", and nothing else moved (`docs/reviews/M5-T2c.md`, round 2, F2). The closed
  form gives those 9 back their `UNKNOWN_EXTERNAL`, and each gets a template entry, as an `Object[]` copy does today.
- **The test writer's files:** none. Round 1 judged F1b and F1c (57 files, 879 methods) against the branch before F2's repair: "every
  header of theirs agrees with the branch".
- **The reviewer's set** `review/M5-T2c`: section 8 (F2's `JdkRefusedCallers`, `JdkRefusedRaw`: the `arraycopy` gets its
  `UNKNOWN_EXTERNAL` back) and section 10 (F5: `MONITOR` and `UNKNOWN_EXTERNAL` under every option, byte for byte). Section 9 (F4) already
  expects `UNKNOWN_EXTERNAL` for its two refused copies and passes as it is. Round 1 offered this route for F2: "or the text says ... how
  E2 3 is decided for a caller that steps 1 to 3 refuse (then these headers change with it)".

## 4. The reviewer's planted copy and M5-T1-f1's G3, weighed

- **Round 3's planted `analyzeRefused`:** the lookup on a thread of 256 MiB, and a `VirtualMachineError` rethrown. Its outcome was
  byte-identical under the set's JVM, `-Xint`, `-Xss16m` and `-Xmx512m`, and "no document" under `-Xmx64m`. The stack part holds because
  ASM's one recursion there is bounded by the code's 65,535 bytes.
  - It keeps the lookup on inputs that `main` never analyses: `jsr` (N10's time), exception tables (section 2's work and memory), and
    classes that do not verify.
  - With its rule an `OutOfMemoryError` in an optional lookup stops a run that `main` completes.
  - Closing those one by one is a list of cases. `jsr`/`ret` would be the first, and exception tables the next.
  - What the lookup buys is 9 reason lists in 10,190 methods (section 3).
- **G3 (M5-T1-f1):** a fresh thread of 8 MiB per lifted class, for the JVM's own link path, which G2 keeps from nesting. It bounds the
  JVM's work, not the lifter's recursions on the bytes. Round 3 measured 5,400 chained defaults past the stack of the set's JVM, and
  through under `-Xint` or `-Xss16m`, so 8 MiB is not shown to cover `findSubroutine` at 7,281 levels in every compiler mode. The general
  rule (M5-T2-f1's J1 to J5) takes the planted copy's size, 256 MiB, for one analysis thread per lift call, measured with a margin of
  eight. It takes the thread from G3, and the `VirtualMachineError` rule from both.
- **The compiler need not make frames smaller:** round 3's `DeepDefaults` at 5,400 levels was `MONITOR` alone under `-Xint`, and
  `UNKNOWN_EXTERNAL` under the set's JVM with its compiler, at the same default stack. So a bound measured only under the interpreter
  would not hold. J3 measures three modes.

## 5. N12 and N13, after the reviewer's step before round 4

Architect, 2026-10-10, on branch `M5-T2c` at `18b6711d` (step 4a's code `41c5e239`, the reviewer's step `18b6711d`). Read, not run, but
for one count over the goldens (below). The notes are in `docs/reviews/M5-T2c.md`, "Reviewer step before round 4".

**Which analyses run on which methods, at round 4.** Read in `frontend/lift` at `18b6711d`:
- *L1's analysis* (`TypeAnalysis.analyze`, then `crossCheck`): in `Lifter.candidates` only when the reasons of steps 1 and 2 are empty
  (`if (reasons.isEmpty())`), and in `Lifter.liftMethod` (the M1 entry) only after `Refusal.reasons` found nothing. `TypeRows` and
  `Exceptions.rows` read its frames, so they run at step 3 alone. E2 3 reads `frames`, which is `null` unless that branch ran. Step 4a
  deleted the only other call (`analyzeRefused`).
- *L38's flow* (`Statics.writes`): ASM's `Analyzer` over the project's interpreter `Statics.Flow`, a size and a "derives" flag. It is
  called from `Refusal.reasons` (`staticArrayWrites`), which is step 1, for every method of the run in the subset `BLOCKS` with objects
  (from M4) that has a `getstatic` anywhere in its code, refused or not. It gives `STATIC_ARRAY_WRITE` and nothing else. No link of 7.1
  or 7.2 reads it. When the `Analyzer` throws (`AnalyzerException`, `RuntimeException`, `AssertionError`), it gives no write at all. A
  `StackOverflowError` in it reaches the `catch (RuntimeException | StackOverflowError e)` of `Lifter.candidates`, which stops the run
  with "internal error" (exit 2). `Statics.java` and `Refusal.java` are `main`'s: `git diff main...M5-T2c` does not touch them.
- *The rest of steps 1 and 2* are scans of the instruction list, `Flow.leaders` (one pass over the jumps) and `Flow.reachable` (a depth-first
  search with a work list, no recursion, step 2 only). None of them is a fixpoint over values, and none recurses on the bytes.

So "nothing else in the lifter analyses a method" (the paragraph of step 4a) and "no analysis meets `jsr`, `ret` or an exception table"
(the decision's heading and item 7) are true of L1's analysis, and false of L38's flow. The reviewer's probes (`Resources2c --l38`)
measure what that flow does on refused methods: 2.9 CPU s at 1,000 `jsr` sites and 18.4 at 2,000; a `StackOverflowError` with no JVM
option at 5,400 chained switch defaults (2 runs of 2); and `StaticBad#bad`, a class that HotSpot rejects, whose record loses the
`STATIC_ARRAY_WRITE` that `StaticBad#good` has.

**Why the closed form need not cover it at round 4.**
- The branch does not change the flow, and nothing the branch adds reads it: E2 3 reads step 3's frames alone. Every one of N12's
  three effects is the same on `main` (the reviewer: "the branch changes none of this").
- The record that round 4 judges, a refused caller's `arraycopy`, does not depend on it: the flow adds `STATIC_ARRAY_WRITE` at a store,
  never a link or `UNKNOWN_EXTERNAL`.
- Covering it now would move records. Today 24 refused methods in 19 IR goldens list `STATIC_ARRAY_WRITE`, every one beside
  `UNSUPPORTED_INSN:getstatic` (a count over `tests/fixtures/expected/ir/**`). The test writer's headers list it beside another reason in 8
  files (`OwnStaticArrayWrite`, `-Local`, `-Nested`, Java and Kotlin; `ExSymExeArraysTrue`, `-False`), and in `review/M4-T1c`'s
  `Statics.java`. The headers' `evidence: static-write` is derived from that reason (`docs/fixture-format.md`, section 6). The last round
  is no place for that.
- Its stack is N11's family: `findSubroutine` is the same recursion, with the same bound, whichever interpreter the `Analyzer` is given.

**Where it goes: M5-T2-f1, as J6.** The same form as the closed form, for the one other flow: L38's flow is asked at step 3, after the
analysis and its check, beside the type rows, for a method that steps 1 and 2 let through. Then nothing runs ASM's `Analyzer` on a method
that steps 1 and 2 refuse.
- It ends N12's cost on `jsr`, `ret` and exception tables by the step that already refuses them, as item 7 of the decision ended N10.
- It ends the question of what the flow gives on code that does not verify: at step 3 a failure of it is the tool's, as the analysis's
  is (L12). L1's analysis runs first and is stricter than a size interpreter, so on a class it completes on, the flow should complete
  too. M5-T2-f1's audit checks that.
- It is the precedent of L37's `IDENTITY`, a row of step 3: "a method that has a reason of step 1 or 2 shows that reason and not
  `IDENTITY`".
- *Cost:* a method that a reason of step 1 or 2 refuses no longer lists `STATIC_ARRAY_WRITE`. No verdict moves, since each such method
  is refused by that other reason. M5-T1d's activation makes a constant's `getstatic` no reason, so the cost is measured again after it.
  Of today's count, the `getstatic` of a `static final` table that D2 to D5 extract stops being a reason, and its `STATIC_ARRAY_WRITE` stays.
- *Rejected alternatives:*
  - The flow kept at step 1, with a bound for each costly input. That is a list of cases, `jsr` and exception tables, as item 5 of the
    decision said of the lookup.
  - The flow kept at step 1, with a bound on ASM's subroutine work computed from the bytes. That is a formula of ASM's internals, and it
    still leaves the meaning of a failure on code that does not verify to be written.

**N13.** In `docs/ir-spec.md`, L12, "That includes the type rows of section 7 (step 3) ..." referred to the sentence before step 4a's
paragraph: "A method that this section refuses is refused, with its reasons, whether or not its class verifies". After the insertion it
follows "So no failure of an analysis ... reaches that record", which it seems to extend to the type rows. Two sentences later it says
the opposite for them ("If the analysis throws on such a class, ... that is the failure of the tool"). The paragraph stays where the plan
put it. "That" becomes the rule it names. The paragraph cannot move to after "That includes ...", because that paragraph points to "the
next paragraph" ("After the verifier, ...").
