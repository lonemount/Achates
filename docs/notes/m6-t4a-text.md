# M6-T4a text step, lane S

Builder-trusted, 2026-10-13, branch M6-T4a, base `1ac0f4e6`. The worktree's CPU affinity is 12–15 (four CPUs). The approved input is the fourth redesign, decision `M6-T4a-r4` (`8dcd6a19`), on r1–r3, with step-0 round 5's verdict and wording notes. No main merge, product code, fixture, golden, promise or governance edit. This session follows the person's specific lane-S brief: no gate here, no Done line or text-review request before lane T. The earlier step-0 review remains intact.

## Text and concrete choices

- `docs/ir-spec.md` 2.6.1 writes the class-file form, the optional `sealed: true`/`permitted` record pair, rule 5's reach, and the validator's **one canonical table and rule**. Every other new section refers there. Section 10f holds V1–V6 word for word, once, and the executable patch per check drawn from r3's plants. Existing sections 10–10d and their examples remain byte-identical.
- 3.2.4 writes the pure int-valued `test` expression; 3.3 marks a proved copy with `narrow: true`. This keeps KS's one new expression and makes every projection visible to the validator. A normal unequal-class assignment can only inject upward, never silently project. The two new examples use the separate `example-m6: valid/…` marker, which the earlier readers do not collect.
- 4.1 gives the JVM meanings for these nodes, flags and rows; 6.1 writes L12/L30/L33–L36's additions, `Nest(C, D)`, D1–D12, the block must-analysis and the structured validator equation for every statement. It explicitly retains L36's existing target-access check for **all** non-null tree casts: a class fact is no access grant. 7.3 gives existing reason codes, stages and tool stops. The preexisting effect-order rules, limits, comparison and reason ordering are retained.
- `docs/ownership.md` 3.1 writes the first form of KS7, variants' existing final-class boundary rule, all-variants node types, injection/projection and the unchanged ownership restrictions. Its section 8 specifies the test/narrowing `closed_world` trigger in the existing position; the waits table names where v4's change lands. Sealed interfaces stay refused.
- `docs/naming.md`, “Closed class trees”, chooses one case per **final variant below each node**, ordered by depth-first traversal of the permitted lists, with the existing variant structures as payloads. Intermediate nodes get their own flattened inductive. Tests, injections and marked projections are total inline matches. A projection's non-matching fallback is none and is never used in A. The existing if chain and default throw remain; no additional statement kind or runtime/conformance operation is introduced.
- KS4's library-exception sentence models the five named classes. Its needed exception records and superclass chains are carried in the document so the validator/emitter never reread library bytes. These are platform exception records, not analysed object types; the emitter uses the existing `JExn.sub` API and exact binary names. Link already has the pinned library source.

The canonical validator text and V checks are not restated in this note or in ownership/naming. The plan and prior notes are retained as the approved design/historical evidence; only the new rule text governs the consumers once implemented.

## Round-5 wordings and API readings

- **N35 (original wording; extended to the root by text-round-1 N1):** the dropped class-file fact is (c)'s first bullet on a **listed object class**, not a claim about every record. Modeled exception records remain possible, as the two named goldens show. The sentence is the design's intent with the reviewer's explicit wording repair. The plan/decision entry is left to its architect; no promise choice or permission is needed to write this clause.
- **N36:** a node-typed field can point into this tree or another tree; both are open in the first form. Recursive trees are only one case. Other open variants are exactly the section-3 final-class rule's, with a “for instance” list.
- **N37:** the approved round-4 sweep has **31 plants**, not the old report's 36. No sweep was rerun or count enlarged.
- **N38:** World reads a library class when a rule asks, not while indexing analysed classes. Its bytes already come from the platform-marked class-path element, never the tool's application loader. The text adds no source.

API/spec notes are [permitted-subclasses.md](permitted-subclasses.md), [nestmates.md](nestmates.md) and [typeswitch.md](typeswitch.md), with primary links and the committed loading/compiler evidence each reads. For the Lean form I read the [inductive-type reference](https://lean-lang.org/doc/reference/latest/The-Type-System/Inductive-Types/) and [pattern-matching reference](https://lean-lang.org/doc/reference/latest/Terms/Pattern-Matching/): constructor names live under the type's namespace; distinct constructors preserve the tag even with equal/empty payloads; exhaustive matches can give total representation conversions. The installed pinned Lean, rather than a remembered syntax, checks the displayed snippets below. No declaration or compiler option was added to the product.

I also inspected [JVMS §6.5 instanceof](https://docs.oracle.com/javase/specs/jvms/se21/html/jvms-6.html#jvms-6.5.instanceof) and [checkcast](https://docs.oracle.com/javase/specs/jvms/se21/html/jvms-6.html#jvms-6.5.checkcast): null bypasses target resolution in both; a non-null test resolves its target then returns int 0/1; a successful cast leaves the same reference on the stack and a failed one throws ClassCastException. This is why the test's accessibility rests on the lifter, and why the downward representation conversion requires a proof rather than inventing a throwing model.

## Original text-step written-fixture inventory

This paragraph records the original suffix-filtered scan; text-round-1 N8 supersedes it with the unfiltered scan in [m6-t4a-text-round2.md](m6-t4a-text-round2.md). The current output remains [m6-t4a-fixtures.md](m6-t4a-fixtures.md). The original was rule 3 (c)'s complete **conservative path/header search output** for the population it states. The independent scans inspect 1,692 tracked Java/Kotlin/assembler sources and 1,884 IR goldens on this branch, then include the full approved review-set inputs. They yield 830 paths and 3,097 explicit method-selector occurrences, with no unmatched expected-form source stem. This is not a compiled-method/part census, and no implicit entry is counted as a single method. Every selected file retains all adjacent header selectors for its owner to rederive; broad hits remain visible rather than being pruned from memory. Newly written files on other branches are their owners' inventory at activation.

The generator reads fixtures/goldens only, and reproduces every listed path, selector and line number. No input count of any test or tier was raised. Both Java and Kotlin ownership dispatch files, UnsupInstanceof/Checkcast, LeafOpenShapes, KRSeal's file, the entire approved reviewer set and the two N35 exception-record regressions are present by the searches.

## Acceptance and handoff

From the repository root, foreground:

```sh
python3 docs/notes/m6-t4a-text-check.py
python3 docs/notes/m6-t4a-inventory.py > build/m6-t4a-text/fixtures.md
cmp docs/notes/m6-t4a-fixtures.md build/m6-t4a-text/fixtures.md
make t0
```

The first prints **PASS 65 text checks; 17 executable M6 patches; 7 Lean equalities**, exit 0. It checks canonical-table right-column fidelity, exact V and D sentences, unchanged earlier executable tables/examples, JSON/patch syntax and seven Lean properties. The Lean probe is compiled from the four displayed naming snippets with `lake env lean`; it proves the Option projection/injection round trip, the null/A/B test results, the B-to-A fallback, distinct empty variant tags and the exact library exception name. It is no product validator or substitute for the approved step-0 review. The standalone compile took W0.287 s, U0.203/S0.102 s; no diagnostic, warning or option increase. Inventory regeneration and `cmp` exit 0. `git diff --check` passes.

The foreground T0 results are recorded below. The normal commit hook must independently pass T0 before this work can be committed. The operator continues this branch on lane T for its one gate, timing record, Done line and text-review request. No affected deep is required for these text-only changes. No push or merge occurs in this session.

## Foreground T0 results

Initial run: every step ok, but CPU-budget-only failure, make exit 2. No step over a cap, cancellation or wall-limit end. The unchanged tier was retried immediately as the person instructed: no load wait, budget/share/limit change or bypass. The retry exits 0. Test XML: IR 164/164, ownership 419/419, emitter 121/121, zero failures/errors. Fixture lint 1,227/1,227, no waiting/deferred part under this branch's current M5 token; this text does not activate M6.

### Initial, budget-only

```text
tier t0: step                                result          seconds    limit      cpu   factor   judged     throttled
content hash of the checkout                 ok                  1.2        -        -
gradle test (excluding deep, gate)           ok                 86.9    176.0      0.9
install the achates command                  ok                  0.1     88.4      0.2
achates fixtures lint                        ok                  0.4     88.2      0.6
achates fixtures build (--affected)          ok                  0.5     87.8      0.8
achates fixtures list                        ok                  0.5     87.2      0.7
golden IR and Lean of the fixtures (--affected) ok                  0.5     86.7      0.8
lake build AchatesExec                       ok                  0.1    177.4      0.0
achates diff --affected --profile smoke      ok                  0.3     86.1      0.5
gradle daemons                               accounting            -        -    238.0
the gate's own shell                         accounting            -        -      6.9
Q sources: cpuset=/sys/fs/cgroup/cpuset.cpus.effective (fallback /sys/devices/system/cpu/online); /sys/fs/cgroup/cpu.max=400000 100000
probe readings (quiet CPU 1.9): at s, took s, CPU s, factor
  at      0.0  took   0.9  cpu   1.4  factor 1.00
  at     94.8  took   0.9  cpu   1.4  factor 1.00
total FAILED, over budget wall=94.8 budget=60 limit=180.0 C=249.6 f=1.00 judged=249.6 Q=4/1 S=240.0 (wall over the budget)
make: *** [Makefile:20: t0] Error 1
```

### Immediate retry, PASS

```text
tier t0: step                                result          seconds    limit      cpu   factor   judged     throttled
content hash of the checkout                 ok                  1.3        -        -
gradle test (excluding deep, gate)           ok                  9.3    176.1      0.7
install the achates command                  ok                  0.1    166.2      0.2
achates fixtures lint                        ok                  0.4    166.0      0.6
achates fixtures build (--affected)          ok                  0.5    165.6      0.8
achates fixtures list                        ok                  0.5    165.0      0.7
golden IR and Lean of the fixtures (--affected) ok                  0.5    164.5      0.8
lake build AchatesExec                       ok                  0.1    177.6      0.0
achates diff --affected --profile smoke      ok                  0.3    163.9      0.5
gradle daemons                               accounting            -        -     11.3
the gate's own shell                         accounting            -        -      5.7
Q sources: cpuset=/sys/fs/cgroup/cpuset.cpus.effective (fallback /sys/devices/system/cpu/online); /sys/fs/cgroup/cpu.max=400000 100000
probe readings (quiet CPU 1.9): at s, took s, CPU s, factor
  at      0.0  took   1.0  cpu   1.5  factor 1.00
total ok wall=17.0 budget=60 limit=180.0 C=21.6 f=1.00 judged=21.6 Q=4/1 S=240.0
```

## Text commit and its normal hook

Text committed at `13e5cef3`, with `Role: builder-trusted`. The ordinary pre-commit hook ran T0 on the final staged text (including L36's explicit retention of target accessibility) and passed, exit 0: W72.4/180 s, raw/judged CPU212.9/240 s, Q4/1, f1.00. Wall time exceeded the 60-second budget, but CPU stayed below its share; this is a passing T0 under the specified rule, not a budget-only failure. Every step ok; no limit end or bypass. The following record-only handoff commit runs the normal hook again.

```text
tier t0: step                                result          seconds    limit      cpu   factor   judged     throttled
content hash of the checkout                 ok                  1.2        -        -
gradle test (excluding deep, gate)           ok                 64.8    176.3      0.8
install the achates command                  ok                  0.1    110.7      0.2
achates fixtures lint                        ok                  0.4    110.5      0.6
achates fixtures build (--affected)          ok                  0.5    110.1      0.7
achates fixtures list                        ok                  0.5    109.6      0.7
golden IR and Lean of the fixtures (--affected) ok                  0.5    109.1      0.7
lake build AchatesExec                       ok                  0.1    177.7      0.0
achates diff --affected --profile smoke      ok                  0.3    108.5      0.5
gradle daemons                               accounting            -        -    202.2
the gate's own shell                         accounting            -        -      6.1
Q sources: cpuset=/sys/fs/cgroup/cpuset.cpus.effective (fallback /sys/devices/system/cpu/online); /sys/fs/cgroup/cpu.max=400000 100000
probe readings (quiet CPU 1.9): at s, took s, CPU s, factor
  at      0.0  took   0.9  cpu   1.4  factor 1.00
total ok wall=72.4 budget=60 limit=180.0 C=212.9 f=1.00 judged=212.9 Q=4/1 S=240.0 (wall over the budget)
```
