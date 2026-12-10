status: approved
diff range: main...M5-T1d-d3
implements: plan/M5-tasks.md, M5-T1d-d3 step 1; docs/fixture-format.md sections 3, 6.1, 6.2 and 12.1; PLAN §10.3 (existing witness memos unchanged)

# Review of M5-T1d-d3: the evidence of a read of a mutable static (`static-read`)

## Reviewer step (step 2, reviewer, 2026-10-10): approved

**What was read.**
- The diff `main...M5-T1d-d3` at `2e0321c9`: `StaticReadEvidence`, `EvidenceJudge`, `EvidenceCommand`, `HeaderParser`,
  `ReasonCodes`, their tests, `docs/fixture-format.md` 3, 6.1, 6.2, 8 and 12.1, and `docs/notes/evidence.md`.
- Again: plan "M5-T1d-d3" (the kind, SR1, SR2, the steps), decision "M5-T1d-d3", `docs/ir-spec.md` 2.6 (CF1 to CF4, the
  analysed classes) and L38.1 to L38.5.
- `review/M3-T6`, `review/M4-T3b` and `review/M4-T6`, where they name the kinds.

**The property.** `static-read` passes for a judged method exactly when SR1 and SR2 hold on the class files of the fixture's build
output under the compiler under test. Its detail names the read SR1 took (the first in code order; for one read, (a) before
(b)) by byte offset and triple, or what failed. A header with `MUTABLE_STATIC` declares one of the two derived sets, with the
witnesses its kinds need. Step 0 showed that this form passes no writer, and every method that L38 refuses with `MUTABLE_STATIC`
from a read alone.

**The set.** `tests/fixtures/review/M5-T1d-d3/` (README; `run.sh [--deep]`; `reads` declared, and `--prove-reads M5-T1d-d3`
passes with only what it declares). Commit `0c947091`.
- The probes are fixtures of a scratch root whose `STATUS.md` holds them on M5-T1d (fixture-format 3.1), so they are built and
  judged only with `--with-waiting`, and read on the `static-read` line alone. They are not fixtures of the tree: on `main` the
  lifter refuses every read with `UNSUPPORTED_INSN:getstatic`, and several probes are meant to fail.
- Check 0: 33 headers read from the text (the choice rule and the witness rules), each with its lint outcome. 10 are valid, 23
  are refused with the named code.
- Check 1: 92 probe methods. They are step 0's 70, plus `Offsets.asm`, `Offsets49.asm`, `Writers.asm` and a `goto_w` method
  written by `run.sh`. Each `static-read` line that `achates evidence --verbose` prints equals the form's, by status, clause,
  byte offset and triple. Each is read beside L38 (the pinned Statics5) and the JVM: 11 GAP, as step 0 found (N1), and no
  FINDING. The pin is `expected/probes.txt`.
- Check 2: the sweep. 15,343 methods of every fixture build go to the product's class directly, beside the form and the text:
  no difference, and the 20 readers on record pass.
- `--deep`: eight plants of `StaticReadEvidence.java`, each reported on 1 to 28 probe methods: SR2 dropped, (b) dropped,
  `<clinit>` as a writer, (b) through D's name only, a match by name alone, the last read, the instruction index as offset, a
  supertype search.

**Set changes elsewhere.**
- `review/M3-T6/tools/results.py`: the part's kinds must be one of the sets that 6.1 derives (`MUTABLE_STATIC`: `static-write`
  or `static-read`). Five more literal derivations check this (14 in all). A passing `static-read` check must name the read SR1
  took, and a ninth reading plant (that detail taken away) is reported.
- `review/M4-T3b` reads the kinds from `docs/ownership.md` and the headers, not from a copy of 6.1, so it needs no change.
  `review/M4-T6` greps only its own probes' kinds, and needs none either.
- All four sets pass alone on the branch: M5-T1d-d3 (with `--deep`), M3-T6, M4-T3b and M4-T6.

### Findings

None. Every probe and every method of the sweep gets the form's verdict and detail from the product, and every header case gets
the outcome the text gives it.

### What did not break it

- **Offsets** (N7): a `tableswitch` and a `lookupswitch` with each of the four paddings, `wide` `istore`/`iinc`/`iload`,
  `jsr` with a `wide` `astore`/`ret` at version 49, and a read after `goto_w` at offset 33,493 (javac) and 33,488 (ECJ).
  ASM's offset callback agrees with a walk of the raw code bytes on all of them.
- **The read the detail names:** three reads that SR1 skips before the one it takes (a platform field, a final field written only
  in `<clinit>`, a field the named class does not declare); a (b) read before an (a) read, and the reverse; overloads, one of which
  also writes; a static method of an interface.
- **Whose methods (b) scans:** a final field that only another class's method writes (SR1 fails, as L38.2), one that an instance
  method of D writes (passes), and a writer that is dead code after a `return` (passes: every instruction counts).
- **Members that are not unique** (two fields, or two methods, with one name and descriptor). The product's maps keep the last
  and the form keeps the first. CF2 stops the lifter's whole run on such a class, so no manifest exists and no part can enter.
- **Nested build directories** (a fixture `N` and a fixture `N/M` that both define one class). `achates evidence` stops before
  any judgment (`ir-extract-failed`), as it did before this change. No fixture on record nests (1,209 stems).
- **Class files that ASM cannot read:** 2.6 makes them a stop of the lifter's run (CF3), so extraction fails first.
- **Headers:** `static-read=` as a witness kind is `bad-witness` (the plan's case). I had first guessed `witness-forbidden`
  alone; `bad-witness` is the parser's and the plan's code. Both kinds without `STATIC_ARRAY_WRITE`, `static-read` on every
  other row, and `static-read` beside `none` are each refused.

### Notes (not findings)

- **N9. The sweep's manifest check waits for M5-T1d.** On `main`, no manifest gives a read `MUTABLE_STATIC`, so check 2's
  comparison of the product with the manifests sees only writers (all of which fail). Once M5-T1d merges, the same check reads
  its manifests: a `MUTABLE_STATIC` at `getstatic` offsets alone must pass. The 20 readers of `tools/readers.txt` come from
  M5-T1d's manifests at step 0, and are checked now.
- **N10. For M5-T1d's dry run (step 4).**
  - `review/M4-T6 --deep` (check 4) counts at least 48 passing `static-write` and `shared-vs-copied` checks among the
    ownership fixtures. A header that moves to `static-read` lowers that count.
  - `review/M4-T3b` check 8 has a detail rule for every witness kind and none for `static-read`. M3-T6 now has one for
    every committed result.

### The gate

One foreground `make gate` on `0c947091` (the set committed), **exit 2 at the wall-clock limit**:

```text
total FAILED, wall-clock limit wall=1805.1 limit=1800 C=unavailable f=unavailable Q=unavailable S=unavailable tier=gate
```

The shared 4-core host was busy: the 1-minute load was 19.7 at the start, 25.4 and 33.1 at the first waits, 37.7 at the end
and 19.3 a few minutes later. A deep run had priority on the host. The interruption trap failed again (`trap: line 563:
unexpected EOF while looking for matching ')'`, M5-cpubudget-f1), so there is no final table and no whole-tier C, f, Q or S.

**What ran.** The serial log shows these passed:
- the install;
- `fixtures lint`, `build` and `list`;
- the forbidden-keyword check;
- the mutation runner's self-test;
- `check-promise`;
- the Lean build (66 jobs).

The rows below are recovered from the pool's `.start`, `.done`, `.cpu` and `.cap` records (copied to
`build/review-logs/gate-d3-bg/`). "At" is seconds after the first background start (03:31:52 UTC). CPU is the raw
waited-for CPU of the row, with no load factor.

| Step | Result | At s | Wall s | Raw CPU s | Cap s |
|---|---|---:|---:|---:|---:|
| lake build AchatesExec AchatesProof conformance | ok | 0 | 0.9 | 0.1 | — |
| gradle build | ok | 9 | 39.4 | 1.0 | — |
| coverage rule (achates coverage) | ok | 43 | 25.6 | 1.8 | — |
| licenses of the public fixtures | ok | 44 | 50.1 | 4.4 | — |
| build of generated code | ok | 355 | 873.1 | 72.0 | — |
| determinism check (extract, lean twice, cmp) | ok | 355 | 825.4 | 38.2 | — |
| review fixtures: M4-T4b | ok | 355 | 341.0 | 39.7 | 60 |
| review fixtures: M4-T8e | ok | 356 | 323.2 | 29.6 | 60 |
| review fixtures: M2-T3b | ok | 680 | 431.1 | 43.3 | 60 |
| review fixtures: M3-T4a | ok | 697 | 677.6 | 49.7 | 60 |
| review fixtures: M3-T12 | ok | 1112 | 584.0 | 19.3 | 60 |
| review fixtures: M3-R2 | ok | 1182 | 369.7 | 48.5 | 60 |
| review fixtures: M2-T2b | ok | 1375 | 319.5 | 31.0 | 60 |
| diff --profile quick, fixtures + generated | ended at the limit | 1229 | about 560 | unavailable | — |
| review fixtures: M4-T4a | ended at the limit | 1553 | about 236 | unavailable | 60 |
| review fixtures: M3-D2spike | ended at the limit | 1696 | about 93 | unavailable | 60 |
| review fixtures: M3-T3b | ended at the limit | 1696 | about 93 | unavailable | 60 |

Every finished step is ok, and no finished set is over its 60 CPU-s cap.

**The four steps the limit ended:**
- M3-D2spike wrote its output 12 s before the end, and M3-T3b 21 s before.
- M4-T4a was in its Lean-package builds; it last wrote output 154 s before the end.
- The quick differential prints only at its end, so its progress cannot be read from its output. The memo store took 2,987
  writes between its start and the end, which the steps running beside it share. In the builder's gate it finished in
  431.8 s at a load of 32 to 63.

No step was seen to stall. The rest of the queue never started: evidence, conformance, the near-miss run, check-roles, the
JDK model closure, the goldens and the other review sets, among them M5-T1d-d3 and M3-T6. Those two, M4-T3b and M4-T6 passed
alone on this commit (above), and the builder's acceptance ran `evidence --all` on the same product code (10,927 pass, all
stored results equal). The gate is kept under the busy-host limit rule and not rerun. **It is not a green gate: the
operator's merge gate must be green.**

### Routing

Approved. Next: `ops/finish M5-T1d-d3` (the operator's merge gate must be green). M5-T1d then merges `main` (rule 5), and
its dry run writes the four readers' headers with `evidence: static-read` (D1's routing, rule 2).

## Builder step 1 (2026-10-10)

The header parser permits the two exact derived sets for `MUTABLE_STATIC`, preserving every other row and witness rule.
`StaticReadEvidence` reads SR1/SR2 with ASM alone, indexes the complete build output by class-file names, and reports the
first qualifying read in code order, with (a) before (b). ASM's instruction-offset callback supplies byte offsets even
after switch padding and `wide` instructions (N7). No extra memo is introduced for this recomputed byte-only judgment
(N8); the witness memos and result schema remain unchanged. Notes: `docs/notes/evidence.md`.

The scratch tests cover the step's required parser choices and pass/fail bytecode shapes, including a throwing initializer,
a writer naming another class, descriptor matching and offsets after a switch and wide locals. Results and gate table:
`docs/runs/M5.md`, "M5-T1d-d3 builder step 1". Step 2 remains the reviewer's: convert the step-0 probes to a set and update
the review tools that copy the kind table. No fixture, golden, trusted source, ownership spec or IR spec changes in step 1.

## Step 0, round 1 (reviewer, 2026-10-10): the form SR1, SR2 and the choice rule

**What was read.**
- `plan/M5-tasks.md`, "M5-T1d-d3" (the row, the kind, SR1, SR2, "Unchanged", the steps, the acceptance) and "The rules of
  M4-S3", rule 1; decision "M5-T1d-d3" (`docs/decisions.md`, items 1 to 7); `docs/notes/m5-t1d-d3.md`.
- `docs/ir-spec.md` 2.6 (analysed and platform classes, CF1 to CF4), L38.1 to L38.5, section 7 (the four steps, the table, the
  rows of a static read and of a `putstatic`), 7.1 (a caller of a refused callee); `docs/ownership.md`, "What the checker does
  not report" and the `statics` rule; `docs/fixture-format.md` 3, 3.2, 4, 6.1, 6.2, 7, 8 and 12.1; PLAN §9.4;
  `docs/promise/soundness.md` section 7.
- On `main` at `3f825762`: `ReasonCodes`, `HeaderParser` (the derivation and `witnessRules`), `EvidenceJudge.judge`,
  `Compilers.classPath` (a fixture's class path is its build output, and for kotlinc the pinned stdlib).
- Branch `M5-T1d` at `7232dcb3`: `review/M1-S1/tools/Statics5.java` (this reviewer's second reading of L38, written and
  checked against the lifter at M5-T1d's reviewer step) and the manifests of `tests/fixtures/expected/manifest`.

**The property.** `static-read` lets a part into the suite only when its judged method is a reader: it holds no `putstatic`,
and a read of it is one that L38 refuses with `MUTABLE_STATIC` (L38.1 links it, and L38.2 finds the field not static or not
final, or written by a method of its class other than `<clinit>`). Every method that L38 refuses so, and that holds no
`putstatic`, passes. Which code a read carries is the reason comparison's (12.1 item 1), as the decision's item 5 says.

**How it was attacked.** `tests/fixtures/review/M5-T1d-d3/` (README has the table; `probes.sh`, no `run.sh`). The probes are
`probes/` (javac and ECJ for `Readers.java`, kotlinc for `KReaders.kt`, the test assembler for ten listings, ASM for two
classes the assembler cannot write). Each judged method is read three ways by `tools/ReadForm.java`:
- the **form**: SR1 and SR2 in the plan's words, with ASM's `ClassReader` and nothing else;
- the **text**: section 7's `putstatic` row, and Statics5's L38 for each `getstatic`;
- the **JVM**: the method's own run, and every writer of the field SR1 took, run with the field read before and after.

`probes.sh sweep` reads every method with code of every fixture build (`fixtures build --with-waiting`, 1,859 builds) the same
way, beside the kind branch `M5-T1d`'s manifests give it. The records are `expected/step0.txt` (70 method and compiler pairs)
and `expected/sweep.txt`.

### Why the form holds (not a list of cases)

- **No writer passes.** Section 7 gives every `putstatic` in a method not named `<clinit>` the code `MUTABLE_STATIC`,
  whatever it names, reachable or not, and `<clinit>` is never judged (fixture-format 4). SR2 refuses every method that holds
  one. So a method that passes has no `MUTABLE_STATIC` of its own write. Sweep: all 80 writers on M5-T1d's manifests fail.
- **Every reader passes.** With no `putstatic`, a method's `MUTABLE_STATIC` can come only from a `getstatic` that L38 refuses
  so. No other source exists: the checker adds no code to a method the lifter refused, and a caller of a refused callee gets
  `UNKNOWN_EXTERNAL` (7.1). Such a read is linked by L38.1, so its class is analysed and declares the field by name and
  descriptor. A fixture's class path is its build output (plus the stdlib, a platform class), so the class is one of the build
  output, as SR1 asks. L38.2 then refuses it at its first clause (not static or not final), which is SR1 (a), or at its writer
  scan, which SR1 (b) copies word for word. So SR1 takes every read that L38 refuses with `MUTABLE_STATIC`. Sweep: all 20
  readers on M5-T1d's manifests pass, 16 of them judged.
- **What else passes cannot enter.** SR1 takes more than that: reads that L38.1 does not link, and reads that L38.2 refuses
  before its writer scan (N1). For such a method to enter with `static-read`, its header must say `MUTABLE_STATIC`, and the
  reason comparison then needs the manifest to say it too. By the first point, a method that passes has no `MUTABLE_STATIC`
  of its own write. A right manifest gives it one only from a read that L38 refuses so, and SR1 takes that read. So the extra
  reads matter only when the lifter and the header are wrong together, which the `none` rows do not guard either.

### Findings

None. No probe and no method of the sweep is a reader that the form refuses, or a writer that it takes.

### What did not break it

- **The plan's list** (`expected/step0.txt`):
  - a writer that also reads (`Readers#inc`): SR2;
  - a final table written only in `<clinit>` (`Readers#viaFinal`, `KReadersKt#readTable`, `Desc2#fi`, generated `CV#fy`):
    SR1 fails, as L38 extracts or refuses with `CLINIT_SIDE_EFFECT`;
  - a static final field written outside `<clinit>` at version 52, directly and through a subclass's name (the JVM writes it),
    through another class's name (the JVM writes that class's field), and at 65 (the writer throws `IllegalAccessError`):
    SR1 (b) and L38.2's writer scan agree on every one (`Final52#f`, `#g`, `#h`; `Final65#f`);
  - a field of a superclass, of an interface, and of an interface through an implementing class (`Supers#sub`, `#iface`,
    `#viaImpl`): neither SR1 nor L38.1 searches supertypes;
  - a `ConstantValue` on a non-final static (generated `CV#fx`, which returns 5 and which nothing writes): SR1 (a), as L38.2;
  - a `getstatic` of an instance field, plain and final (`Instance#f`, `#g`; the JVM throws `IncompatibleClassChangeError`):
    SR1 (a), as L38.2;
  - Kotlin: a facade `var` (its getter, a reader, `@Volatile`), a companion `var` (the class reads the field directly; the
    companion's methods call `getCv`, so `Comp$Companion#stat` has no read), `@JvmField` (read directly from the companion),
    an `object` `var`, `lateinit` (the reader calls the getter): all agree;
  - a read only in a callee (`Readers#readCallee`): no `getstatic`, so no `MUTABLE_STATIC` and no pass (the caller's code is
    `UNKNOWN_EXTERNAL`);
  - a dead `putstatic` (`Dead#deadPut`, version 49 so that the dead code stays): SR2, so neither kind passes (N3), as the
    decision's item 5 says; and a dead read (`Dead#deadGet`): section 7's scan and SR1 both read it.
- **Further probes:** a constructor and an instance method that read; an enum's non-final static (L38.2's first clause comes
  before the class clauses, so `MUTABLE_STATIC`, and SR1 (a)); `$assertionsDisabled`, javac's `$SwitchMap` and ECJ's
  `$SWITCH_TABLE` call (no pass, no `MUTABLE_STATIC`); one name with two descriptors (`Desc2`: SR1 and the scan match both
  parts); an interface field that is not final (generated `CV#fz`: L38.2 says `MUTABLE_STATIC` before it reads the class, and
  the JVM cannot load the interface).
- **The sweep** (`expected/sweep.txt`): 15,343 methods with code. Statics5 gives 20 of them `static-read` and 84
  `static-write`; the four writers beyond M5-T1d's 80 are witness drivers outside the run. The form passes exactly the 20 and
  no other method. Statics5 agrees with M5-T1d's manifests on every method's kind. The four judged readers that the decision
  names (`review/M4-T1c` `Statics#notDerived`, `FieldRules#viaStatic`; public `ExSymExeTestClassFields{False,True}#test`) pass
  under javac and ECJ by SR1 (a). So do the eight readers beside `STATIC_ARRAY_WRITE`, which can then declare
  `static-read, static-write`.

### Notes (not findings)

- **N1. What SR1 takes beyond L38's reads** (the decision's item 5, measured). 11 probe methods pass with no
  `MUTABLE_STATIC` in the text:
  - reads that L38.1 does not link, for:
    - access: a private field of another class or a package-private field across packages, where the JVM throws
      `IllegalAccessError` (`Access#priv`, `#pkgOther`); a protected static field of a superclass in another package, which
      the JVM reads (`AccessSub#prot`);
    - a private nestmate field, which javac and ECJ both write as a direct `getstatic` at release 21 (`Readers$In#peek`);
    - a `java/lang` class in a review listing's build output, a platform class by 2.6 (`Platform#f`);
  - reads of a static final field with a writer outside `<clinit>`, where L38.2 refuses first by its descriptor (`FLOAT:F`,
    `UNSUPPORTED_TYPE:Ljava/lang/String;`) or its class clauses (`CLINIT_SIDE_EFFECT`: a superinterface, another superclass,
    an interface) (`Order#floaty`, `#stringy`, `#marked`, `#extended`; `Supers#ifaceWritten`).

  The fixtures on record hold none of these. By "Why the form holds", none of them can enter while the lifter is right. If the
  architect wants the kind itself to pass exactly what L38 refuses with `MUTABLE_STATIC`, three more facts would do it, all
  read from the bytes of the reader and of D: L19's (b) and (c), 2.6's `java.*` rule, and L38.2's descriptor and class clauses
  before (b). The decision chose not to.
- **N2. The kind reads the text's facts, not a state the JVM can change** (the decision's item 1). These methods agree with
  L38.2 and pass, yet nothing changes at the JVM:
  - `Final52#h`: the writer names another class, so `Final52.Z` stays 1;
  - `Final65#f`: the writer throws `IllegalAccessError`;
  - `CV#fx`: `ConstantValue` on a field that nothing writes;
  - `Instance#f` and `#g`: `IncompatibleClassChangeError`;
  - `CV#fz`: the interface cannot be loaded;
  - `Dead#deadGet`: the read never runs.

  PLAN §9.4's "proves the hidden state is real" is not what this kind shows. The decision says so, and `STATUS.md` asks the
  person under "Needs a human".
- **N3. Writers that no run can show.** Item 5 names a reader whose only `putstatic` is unreachable (`Dead#deadPut`). Two more
  shapes get neither kind, for the same reason:
  - a write of the value just read (`Readers#same`, `counter = counter`: javac and ECJ both write the `putstatic`);
  - a `putstatic` that always throws (`Final65#readThenWrite`, a final field at version 65).

  Both were dropped under M4 too: SR2 changes nothing for them. No such writer is on record.
- **N4. Beside `STATIC_ARRAY_WRITE`, `static-write` alone stays allowed for a method that only reads** (the decision's item 3,
  so that `Statics#writes` keeps its header). Its `static-write` passes on the array store, and its `MUTABLE_STATIC` then has
  no evidence of its own. That is the case before this task, too. `static-read, static-write` checks both. The record holds 8
  such methods: `Statics#writes` and `#viaCast`, and `ExSymExeArrays{False,True}#test`, each under javac and ECJ. The dry run
  (M5-T1d step 4) can choose either.
- **N5. `static-write` can pass for a method that writes nothing itself.** 6.2 attributes a callee's write to the activation.
  `Readers#bumpThenRead` reads `counter` and calls `bump()`, which writes it: its codes are `MUTABLE_STATIC` and
  `UNKNOWN_EXTERNAL`, and both kinds pass. The decision's item 3 says "`static-write` fails a method that writes nothing". That
  holds for a method whose callees write nothing either. Here both choices show a true fact.
- **N6. `static-read, monitor` describes no manifest.** `MUTABLE_STATIC` is the lifter's code, and the checker adds no code to
  a method the lifter refused (`docs/ownership.md`, "What the checker does not report"), so no `ALIAS_*` comes beside it.
  6.2's example `OwnMutableStaticStore` (`static-write, monitor`) is older text of the same kind. The plan's `HeaderParserTest`
  case for `static-read, monitor` is a lint test only. The combination that can occur is `static-read, shared-vs-copied`:
  `IDENTITY` from the scan (step 1), beside a read.
- **N7. The detail** (for the builder).
  - ASM's tree has no offsets. javap's offset needs the code bytes: `ReadForm.offsets` walks them, keeping `tableswitch`
    padding and `wide` in step with ASM's instruction order.
  - With several reads, "the `getstatic` that SR1 took" should be fixed:
    - say the first in code order, (a) before (b);
    - or name each read SR1 takes, so that `--verbose` can be matched with the manifest's `at`.

    With N1's reads, the first can be a read the lifter refused with another code.
  - Look D up by each class file's own name (ASM's `getClassName`), as the index of analysed classes does. Every compiler
    writes the same name either way.
- **N8. A memo, if any** (for the builder). The check reads the judged class and D, and (b) reads every method of D, where D is
  any class of the build output. A memo key for it must hold every class file of the build, as 12.1's witness key holds "the
  classes". Since nothing is loaded or run, no memo is needed.

### Routing

- **Builder (step 1)** starts on this round, which found nothing. N7 and N8 are for its code. N4 is for the dry run's headers.
- **Architect:** N1 (an option, not a finding), N3 (item 5's family is wider than the unreachable `putstatic`), N5 (item 3's
  sentence) and N6 (a lint case with no manifest).
- **Reviewer step (step 2):** these probes become the set. Each `judge:` line becomes a part whose expected `static-read`
  result is the form's verdict above, read with `--with-waiting` on the check's line alone. The sweep stays as a check that
  the four judged readers and the eight readers beside `STATIC_ARRAY_WRITE` pass, and every writer fails. Statics5 is then
  read from `review/M1-S1` if M5-T1d is merged, or else a copy pinned to `7232dcb3`. `review/M3-T6/tools/results.py` gains
  the two kinds, and `review/M4-T3b` and `review/M4-T6` are checked where they name kinds.
- **No gate** in this step (the brief). `probes.sh all` took about 30 CPU s on a host at load 14 to 21.
