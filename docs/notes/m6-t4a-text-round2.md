# M6-T4a — text round 1 repair and round 2 request

Builder-trusted, 2026-10-14, branch `M6-T4a`, repair base `8789381b`; review range `main...M6-T4a`. This repairs the text, inventory script and notes only. No product code, fixture, golden, promise, governance, budget, cap, input count or branch ancestry changes.

## Findings and wording

- **F1:** ir-spec 7 and 7.3 keep an `instanceof` whose target is in no closed tree, or is inaccessible to the caller, at step 1. Only an accessible closed-tree target needs step 3's operand analysis. A method refused at step 1 or 2 gets no type-row reason. The four MyInteger goldens (ExDarkoFalse/True, javac/ECJ) and the KRPair/KAPt review/M4 pins are named explicitly and retain both reasons; no golden or pin moves.
- **F2:** ir-spec 7.3 distinguishes the lifter's ordinary 7.1 rules from `callee-models`. A node's `this` type alone does not refuse its method in the lifter. Where 7.1 lifts caller and callee with `--closure`, the checker rejects the callee and then the caller with `UNKNOWN_EXTERNAL` at the call's line, with no `at`. The member is `callInherited`, selecting `review.W#g()I`. A callee outside a run without closure follows ordinary 7.1.
- **F3:** naming's node test includes variants that are **P or below P**, and projection includes the destination's own case. The Lean snippets were already right and remain unchanged.
- **N1:** the drop list covers every class of a tree, the root by the candidate clause and the others by (c). Round 5's N35 supplied the narrower wording; this completes it in the text and permitted-subclasses note without claiming that every record is non-throwable.
- **N2:** restore `(L12)` in the left-column quote. Explain that KS1's (a)/(b) reasons were folded into the candidate/root wording. The table's right column and substitutions are unchanged.
- **N3:** link 4 covers an analysed class the activation uses, including every intermediate node in the variant's superclass chain.
- **N4:** remove the added `test.class` seed sentence and its 10e requirement. The existing operand seed reaches the whole tree through its supers and permitted lists; V-TEST-1 requires the target to be in that same tree. No second validator rule is introduced.
- **N6:** the exception sentence in 4.1 now names PLAN §4's decision D11, distinguishing it from the delegation table's D11.
- **N8:** the inventory searches every tracked repository file, without a filter on file type. See below.

**N5 and N7 stay for M6-T4b's reviewer step.** N5 asks for a reach-through-`permitted` case without `m6-tree`'s parameter `b`, so an implementation omitting that reach fails a test. N7 asks the reviewer to attack the ownership classification of mixed value/owned variants and write-back through a narrowing: a node local rooted at a variant parameter, an unreachable sibling narrowing and write, and two aliases of one node with a write through one and a read through the other. The first root has a variant structure, not an inductive case. This repair leaves those ownership sentences and examples unchanged and supplies no verdict fixture.

Held material is preserved: canonical table right column, the one validator-rule statement, V1–V6, D1–D12, all 17 patch payloads and both examples, the old validator sections/examples, the must-analysis, KS2.5, KS4 and KS6–KS8, the JVM meanings, N35–N38 and the Lean snippets. N4 removes only the redundant seed wording; N2 corrects only the left-column citation.

## Spec and API inspection

Re-read [JVMS 21 §6.5 instanceof](https://docs.oracle.com/javase/specs/jvms/se21/html/jvms-6.html#jvms-6.5.instanceof) and [checkcast](https://docs.oracle.com/javase/specs/jvms/se21/html/jvms-6.html#jvms-6.5.checkcast): a non-null object's class can equal the target class or extend it. Null bypasses target resolution; a successful cast preserves the reference. This supports F3's inclusive wording, with no new model operation. Stage/place claims come from local ir-spec 7/7.1/L12 and ownership sections 6–8, especially `callee-models`; they are pipeline rules, not JVM instruction stages.

The unfiltered search encountered ripgrep JSON's base64 `bytes` form for non-UTF-8 content and literal Unicode line separators inside JSON strings. The generator decodes that form for diagnostic `--hits`, and splits records only at LF, rather than Python's broader `splitlines()`. `rg --text --json` searches each explicit tracked path; batches bound argv length only. No file is hidden, moved or omitted based on its suffix or binary detection.

## Inventory

The regenerated [m6-t4a-fixtures.md](m6-t4a-fixtures.md) reads all tracked repository files, selects the fixture/conformance population by path, and lists every matching non-product-golden file, with no file-type filter. Product goldens are searched too and independently read as structured IR. The broader search adds **807 paths**, removes none, and yields **1,637 paths / 3,109 explicit selector occurrences**, with all emitted-form sources mapped. The added files include both review/M4 pins of F1. Other broad hits (Lean `sealed def`s, prose, controls, plants, build configuration and conformance input) remain in the conservative list for owners to classify. This is not a compiled-method census or a prediction that every listed verdict changes.

## Validation

Foreground acceptance **PASS**: `bash tests/fixtures/review/M6-T4a/run.sh .` exits 0: 473 checks; 417 JVM and 562 shape lines equal their pins; both tree sweeps and all their plants equal the pins; the existing cycle document remains valid; **28 text checks ok, zero failed**. W17.584 s, U23.438/S0.634 s (raw CPU24.072 s, untimed probe; no cap judgment). Complete stdout is copied below.

`python3 docs/notes/m6-t4a-text-check.py` exits 0: **65 text checks, 17 executable M6 patches, seven Lean equalities**. The protected-content comparison also passes: canonical right column, V1–V6 and D1–D12 byte-identical to `8789381b`; both examples, all patch payloads, ownership text and all Lean snippets unchanged; the repair diff is docs-only.

The final tracked population is **21,399 repository files / 18,705 fixture-conformance files**, with 1,884 IR goldens read independently. Inventory generation used W5.388 s, U4.298/S2.106 s; the final regeneration and `cmp` pass byte for byte. `git diff --check` passes.

Foreground `make t0` **PASS, exit 0**: W72.5/180 s, raw/judged CPU212.4/240 s, Q4/1, f1.00; every step ok. Wall exceeds the nominal 60-second budget, but CPU remains within the share, so this is a passing T0. No retry or limit end. The final normal commit hook independently runs T0 on the staged files. The previous single lane-T text gate, recorded in [m6-t4a-gate.md](m6-t4a-gate.md), remains PASS (W194.7 s, judged CPU686.4/2400 s, 110 rows / 87 sets ok). The continuation brief permits this docs-only repair without a new gate; `plan/M6-tasks.md`, “Every text task”, item 2 calls for **one** lane-T gate, already run, and does not require another for wording repairs. No new gate or affected deep runs on this slow lane.

The supplied container reports four CPUs, affinity/cpuset **16–19**, `cpu.max=400000 100000` (the brief named 12–15). The acceptance probes and hook are untimed lane-S work under the interim rule; no allocation or limit is changed. No host-load wait. The ordinary commit hook must pass T0; it is never bypassed.

## Whole reviewer-set stdout

```text
== compile tools/Seal4a.java
== run the probes (kotlinc, javac, ECJ, the JVM, ASM class files)
== compile and run tools/Trees4.java (round 4: the validator's rule on marked records, three readings against V1 to V6)
== compile and run tools/Trees5.java (round 5: the one statement of the rule, read as W, against V1 to V6 on forests of 8 and 12 names, mutated)
ok   417 JVM lines and 562 shape lines equal the pin
M6-T4a review probes: ok (checks 473)
ok   trees: 31 plants and 4 sweeps equal the pin (4 sweeps where the note's reading equals V)
ok   trees5: 8 plants and 4 sweeps equal the pin (4 sweeps where the one statement equals V)
== validate-ir on ir/cycle.json (round 3, F6: a super cycle of two records)
ok   ir/cycle.json is valid: the validator admits a super cycle of records today (KS1's shape bullets alone would pass a marking on it)
== tools/text4a.py (text round 1: 10e on its examples by the reviewer's reading; F1 to F3 on the text)
== A: docs/ir-spec.md 10e on its example-m6 documents (the reviewer's reading of the rules' words)
ok   m6-tree breaks no M6 rule
ok   m6-unmarked-cycle breaks no M6 rule
ok   V-SEAL-1: m6-tree: set /classes/3/kind is reported by V-SEAL-1 (all: V-NARROW-1, V-SEAL-1, V-TEST-1)
ok   V-SEAL-2: m6-tree: set /classes/3/permitted is reported by V-SEAL-2 (all: V-NARROW-1, V-SEAL-2, V-SEAL-5, V-TEST-1)
ok   V-SEAL-2: m6-tree: insert /classes/3/permitted/2 is reported by V-SEAL-2 (all: V-NARROW-1, V-SEAL-2, V-TEST-1)
ok   V-SEAL-2: m6-tree: set /classes/3/permitted/1 is reported by V-SEAL-2 (all: V-NARROW-1, V-SEAL-2, V-TEST-1)
ok   V-SEAL-3: m6-tree: insert /classes/3/permitted/2 is reported by V-SEAL-3 (all: V-NARROW-1, V-SEAL-3, V-TEST-1)
ok   V-SEAL-4: m6-tree: set /classes/1/kind is reported by V-SEAL-4 (all: V-NARROW-1, V-SEAL-4, V-TEST-1)
ok   V-SEAL-5: m6-tree: set /classes/2/super is reported by V-SEAL-5 (all: V-NARROW-1, V-SEAL-3, V-SEAL-5, V-SEAL-6, V-TEST-1)
ok   V-SEAL-6: m6-unmarked-cycle: set /classes/0 is reported by V-SEAL-6 (all: V-SEAL-6)
ok   V-SEAL-SYN-1: m6-tree: delete /classes/3/sealed is reported by V-SEAL-SYN-1 (all: V-NARROW-1, V-SEAL-5, V-SEAL-6, V-SEAL-SYN-1, V-TEST-1)
ok   V-SEAL-SYN-1: m6-tree: set /classes/3/sealed is reported by V-SEAL-SYN-1 (all: V-NARROW-1, V-SEAL-5, V-SEAL-6, V-SEAL-SYN-1, V-TEST-1)
ok   V-SEAL-SYN-1: m6-tree: set /classes/3/permitted is reported by V-SEAL-SYN-1 (all: V-NARROW-1, V-SEAL-5, V-SEAL-6, V-SEAL-SYN-1, V-TEST-1)
ok   V-CLS-2: m6-tree: delete /classes/1 is reported by V-CLS-2 (all: V-CLS-2, V-NARROW-1, V-SEAL-2, V-TEST-1)
ok   V-TEST-1: m6-tree: set /methods/0/body/1/cond/left/arg is reported by V-TEST-1 (all: V-NARROW-1, V-TEST-1)
ok   V-TEST-1: m6-tree: set /methods/0/body/1/cond/left/class is reported by V-TEST-1 (all: V-CLS-2, V-NARROW-1, V-TEST-1)
ok   V-NARROW-1: m6-tree: set /methods/0/body/1/cond/op is reported by V-NARROW-1 (all: V-NARROW-1)
ok   V-NARROW-1: m6-tree: set /methods/0/body/1/then/0/narrow is reported by V-NARROW-1 (all: V-NARROW-1)
ok   V-NARROW-1: m6-tree: set /methods/0/body/1/then/0/value is reported by V-NARROW-1 (all: V-NARROW-1)
== B (F1): the step that the text gives an instanceof outside every closed tree, against the pinned reasons
     step 1 <- section 7: Any other instruction that section 6's table does not translate (a `getstatic` that L38 do
     step 1 <- 7.3: `instanceof` whose class is in no closed tree
ok   jpf_regression.MyInteger#equals(Ljava/lang/Object;)Z in tests/fixtures/expected/ir/javac/public/jpf-regression/ExDarkoFalse/ExDarkoFalse.ir.json: an instanceof outside every tree is step 1 only, as the pin has it
ok   jpf_regression.MyInteger#equals(Ljava/lang/Object;)Z in tests/fixtures/expected/ir/ecj/public/jpf-regression/ExDarkoFalse/ExDarkoFalse.ir.json: an instanceof outside every tree is step 1 only, as the pin has it
ok   jpf_regression.MyInteger#equals(Ljava/lang/Object;)Z in tests/fixtures/expected/ir/javac/public/jpf-regression/ExDarkoTrue/ExDarkoTrue.ir.json: an instanceof outside every tree is step 1 only, as the pin has it
ok   jpf_regression.MyInteger#equals(Ljava/lang/Object;)Z in tests/fixtures/expected/ir/ecj/public/jpf-regression/ExDarkoTrue/ExDarkoTrue.ir.json: an instanceof outside every tree is step 1 only, as the pin has it
ok   review.KRPair#equals(Ljava/lang/Object;)Z in tests/fixtures/review/M4/expected/KRejects.kotlinc.txt: an instanceof outside every tree is step 1 only, as the pin has it
ok   review.KAPt#equals(Ljava/lang/Object;)Z in tests/fixtures/review/M4/expected/KAccepts.kotlinc.txt: an instanceof outside every tree is step 1 only, as the pin has it
== C (F2): the stage of the refusal of a call that selects a method declared on a node (callInherited)
     7.3: When 7.1 lifts the caller and callee with `--closure`, the checker's `UNKNOWN_EXTERNAL:<callee id>` by `callee-models` at the call's `line`, with no `at` (ownership section 7); other cases follow 7.1
     7.1: S0 is the methods of R for which steps 1 to 3 gave no reason; no row of section 7 refuses a method whose
          `this` is an object class of kind abstract (OwnTypeLeafExtended's Ctr#next()I: IR lifted, manifest
          UNSUPPORTED_TYPE), so review.W#g()I is in S0 and, with --closure (goldens, scan), in M*: the lifter lifts
          callInherited()I; the checker rejects W#g()I (ownership 3.1, `this`) and so callInherited()I by
          callee-models: UNKNOWN_EXTERNAL:review.W#g()I at the call's line, with no `at`
ok   7.3's stage for a call of a method declared on a node agrees with 7.1 and callee-models
== D (F3): docs/naming.md, closed class trees: the test of a node operand and the projection to a variant
     beside it: For a variant operand, some gives `1#32` exactly when that variant is P or below P.
ok   a node operand's test gives 1#32 for P's own case: 'variants that are P or below P'
ok   the projection gives a variant destination its own case's payload: 'a case at or below the destination'
M6-T4a text round: 28 ok, 0 failed
```

## Foreground T0 table

```text
tier t0: step                                result          seconds    limit      cpu   factor   judged     throttled
content hash of the checkout                 ok                  1.2        -        -
gradle test (excluding deep, gate)           ok                 64.5    176.1      0.8
install the achates command                  ok                  0.1    110.9      0.2
achates fixtures lint                        ok                  0.4    110.7      0.6
achates fixtures build (--affected)          ok                  0.5    110.3      0.8
achates fixtures list                        ok                  0.7    109.7      0.9
golden IR and Lean of the fixtures (--affected) ok                  0.5    109.0      0.8
lake build AchatesExec                       ok                  0.1    177.7      0.0
achates diff --affected --profile smoke      ok                  0.3    108.4      0.5
gradle daemons                               accounting            -        -    201.2
the gate's own shell                         accounting            -        -      6.3
Q sources: cpuset=/sys/fs/cgroup/cpuset.cpus.effective (fallback /sys/devices/system/cpu/online); /sys/fs/cgroup/cpu.max=400000 100000
probe readings (quiet CPU 1.9): at s, took s, CPU s, factor
  at      0.0  took   0.9  cpu   1.4  factor 1.00
total ok wall=72.5 budget=60 limit=180.0 C=212.4 f=1.00 judged=212.4 Q=4/1 S=240.0 (wall over the budget)
```
