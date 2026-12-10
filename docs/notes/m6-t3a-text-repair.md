# M6-T3a: text review round 1 repair (builder-trusted, 2026-10-13)

Input: `75af91c9`, `docs/reviews/M6-T3a.md`, "The text, round 1".
Scope: F1 to F3 and the four wording notes N18 to N21. The approved redesign
and its rules remain the authority; this repair changes only documentation.

## Repairs

- F1: remove the final extra `}` from V-MARK-2's second patch and V-CALL-1's
  first patch in IR 10e. All nine patches now parse and apply.
- F2: use `p.A.«d$default»` in both naming-example positions, following
  "Names", rule 2 and the product's ordinary twin-class name.
- F3: add the complete paths for `OwnRecordEquals`, `OwnRecordToString`,
  `ExDarkoFalse` and `ExDarkoTrue` to the rule 3 (c) inventory in
  `docs/notes/m6-t3a-text.md` section 3. The golden census remains ten entries,
  all lifter-refused, zero accepted.
- N18: state that an accepted caller's `callees` may name a rejected marker
  entry. The transitive activation still traverses that callee, as section 8
  already requires. `docs/scan.md`'s activation sentence has the same reading;
  that document is outside this role's paths and is unchanged.
- N19: state the M3-T3c name comparison over accepted entries, preserving
  exact agreement with the emitter's name. A marker helper without an
  accepted entry is no difference.
- N20: cite step 1's existing `EXCEPTION_HANDLER` row for an invocation at a
  handler's start, rather than adding another source-form rule.
- N21: section 4's production sentence names both C constructors, including
  `C.<init>()V`, before `Object.<init>()V`.

The review labels the architect's PLAN-list note **N22**, although the
continuation brief calls it N23. It stays recorded under STATUS's "Needs a
human": the architect includes `OBJECT_METHOD` in the M6 plan-change note
when arranging the fixture-format row. The review's actual **N23** says
multi-rule patches are permitted by section 10; no patch isolation or
comparison is changed.

## Specification reading

Read [JVMS 4.7.3, Code](https://docs.oracle.com/javase/specs/jvms/se21/html/jvms-4.html#jvms-4.7.3):
`handler_pc` identifies the exception handler's start and must index an
instruction opcode in the code array. This supports N20's distinction
between a branch target and a handler's start. The browser fetch failed;
the same official page was read with Python `urllib.request`.
IR section 7's step-1 row already refuses any nonempty exception table with
`EXCEPTION_HANDLER`, using its first entry's `handler_pc`. Citing that row
keeps the marker call's accepted domain and refusal order unchanged.

## Validation and gate rule

`bash tests/fixtures/review/M6-T3a/run.sh .`: **PASS, exit 0**.
Shell `time`: W6.120 s, user10.070 s, system0.489 s (raw CPU10.559 s).
This lane-S acceptance checks the unchanged pins and repaired text; it is
not a set run judged against its cap or a store record.
The initial timing command could not start because `/usr/bin/time` is not
installed; the acceptance command then ran once with Bash's built-in timer.

```text
== compile tools/Probe3a.java
Note: /home/wenye/projects/codetrans/achates/wt/M6-T3a/tests/fixtures/review/M6-T3a/tools/Probe3a.java uses or overrides a deprecated API.
Note: Recompile with -Xlint:deprecation for details.
== run the probes (kotlinc, ASM, fresh loaders, the JVM)
== the product's verdicts of entries.txt today (extract --closure, check)
== KD4's census of the stored golden manifests (tools/census4.py)
ok   10 entries with one of the three names and descriptors, 0 accepted
== the text (docs/ir-spec.md 10e's example and patches; docs/naming.md's names for it; tools/text10e.py)
ok   10e: the example parses, 9 patches parse and apply; naming.md's `p.A.«d$default»` agrees with the product's name
ok   48 loader lines, 100 classes and 55 KD3 markers equal the pin
ok   34 accepted and 118 rejected entries equal the pin
M6-T3a review probes: ok (end)
```

`plan/M6-tasks.md`, "Every text task", item 2 asks for **one** lane-T
`make gate` before the text review request; that passed at text `e36a506f`
and is recorded in `ff7e9c4a` and `docs/notes/m6-t3a-lane-t/`.
It asks for no second gate after this documentation repair. The round-1
review's "Next" agrees. This lane-S session runs no gate and waits for no
host-load reading. Round 2 is requested after the repair commit.

Foreground `make t0`: **PASS, exit 0**, W73.9/180 s, raw and judged
C/f223.5/240.0 CPU s, f1.00, Q4/1. Every row finished ok; the wall time
exceeds the nominal 60-second budget but judged CPU is below its share.
The ordinary pre-commit hook runs T0 again.

```text
Note: scripts/GateSupervisor.java uses preview features of Java SE 21.
Note: Recompile with -Xlint:preview for details.
== gradle test (excluding deep, gate)
== install the achates command
achates 0.1.0
== achates fixtures lint
0 deferred part(s)
0 waiting part(s)
1227 fixture file(s), 1227 valid, 0 error(s), milestone M5
== achates fixtures build (--affected)
build --affected since HEAD: 0 of 1227 fixture(s)
== achates fixtures list
== golden IR and Lean of the fixtures (--affected)
golden --affected since HEAD: 0 of 1227 fixture(s)
== lake build AchatesExec (ran in the background)
Build completed successfully (19 jobs).
== achates diff --affected --profile smoke
diff: nothing affected since HEAD (no changed file can change a result)

tier t0: step                                result          seconds    limit      cpu   factor   judged     throttled
content hash of the checkout                 ok                  1.2        -        -
gradle test (excluding deep, gate)           ok                 65.9    176.1      0.8
install the achates command                  ok                  0.1    109.5      0.2
achates fixtures lint                        ok                  0.4    109.3      0.6
achates fixtures build (--affected)          ok                  0.5    108.9      0.8
achates fixtures list                        ok                  0.7    108.3      0.9
golden IR and Lean of the fixtures (--affected) ok                  0.5    107.6      0.8
lake build AchatesExec                       ok                  0.1    177.7      0.0
achates diff --affected --profile smoke      ok                  0.3    107.0      0.5
gradle daemons                               accounting            -        -    212.0
the gate's own shell                         accounting            -        -      6.5
Q sources: cpuset=/sys/fs/cgroup/cpuset.cpus.effective (fallback /sys/devices/system/cpu/online); /sys/fs/cgroup/cpu.max=400000 100000
probe readings (quiet CPU 1.9): at s, took s, CPU s, factor
  at      0.0  took   0.9  cpu   1.4  factor 1.00
total ok wall=73.9 budget=60 limit=180.0 C=223.5 f=1.00 judged=223.5 Q=4/1 S=240.0 (wall over the budget)
```

Repair commit `d87a59db` passed its ordinary hook T0: W7.5/180 s,
C/f8.7/240 CPU s, Q4/1, f1.00, every row ok. The next commit requests
text review round 2 over `main...M6-T3a`, naming this repair commit and
answering F1 to F3. STATUS removes the repair/rejection progress lines and
records the completed repair in the task's existing Done line.
