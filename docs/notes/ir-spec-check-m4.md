# How `docs/ir-spec.md` was checked for M4 (M4-T1a)

M4-T1a is a text. As in M1 to M3 (`docs/notes/ir-spec-check.md`, `ir-spec-check-m2.md`, `ir-spec-check-m3.md`), the rules were written down once as prose and once as programs, and the programs were run against the JVM. The scale is smaller than M3's: M3-T1a had four readings of its text, three of them by sessions that saw only the text. For M4 the other readings are the tasks that follow on the same branch and after it: the validator and the writer of `frontend/ir` (M4-T1b), the lifter (M4-T1c, M4-T2a), the checker (M4-T1d, M4-T2b) and the review. This note says what this task checked itself and what it left to them.

## 1. The kit (`docs/notes/ir-spec-check-m4/`)

| File | What |
|---|---|
| `ex/<name>/p/A.java` | The five sources of the examples `m4-…`, as printed in section 11 |
| `irlib.py` | The writer of section 9 (canonical layout, `classes` included), and a reader of the examples of the spec. `python3 irlib.py` writes back every example of the spec and compares the bytes |
| `examples.py` | The five documents, built from `javap -c -l` and the rules of section 6; `python3 examples.py` compares them with the text of the spec |
| `mini.py` | A scratch checker for the rules the examples meet: V-SIG-1 (`this`), V-USE-1, V-ASG-1, V-STORE-1, V-RET-1, V-NN-1, V-CALL-1 to V-CALL-3, V-FIELD-1, V-CLS-1 (order), V-CLS-2 (closure, reachability, presence), V-LOC-1 |
| `interp.py`, `drive.py`, `Drive.java` | An interpreter of section 4 (objects with fields and the narrowing of a store, arrays, the checks, calls, `throw`) and the scenarios, run on the IR and on the JVM; the two print the same line for each scenario |
| `patches.py` | Applies every patch of 10c to its example and lists what the scratch checker reports |
| `run.sh` | All of it: `bash docs/notes/ir-spec-check-m4/run.sh` from the repository root |

## 2. Checks and results

| # | Check | Result |
|---|---|---|
| 1 | The writer of section 9 on the examples of M1 to M3 and on the new ones | **30 of 30** written back **byte for byte** (25 older, 5 new) |
| 2 | The five documents of `examples.py` against the text of the spec | equal |
| 3 | The scratch checker on the five documents | no finding |
| 4 | The IR of `m4-objects`, `m4-dispatch`, `m4-throw` and `m4-args` run on the interpreter and the JVM, same scenarios | **43, 35, 33 and 53 runs, 164 in all: every line equal.** The scenarios: constructors with a negative and a zero length; `set` of eleven `int` values through a `byte`, a `boolean` and an `int` field (300 reads back as 44 and 1); `use`, `make` (the `ineg` of the smallest `int`), a receiver and an argument that are `null`; the three `throw` forms against every value; `flag`, `small`, `useFlag`, `useByte` and `viaArrays` at the edges of their types, with an array of length 0 and a negative one; `fill` |
| 5 | The 44 patches of 10c | all 44 resolve and apply; of the 40 on the new examples the scratch checker reports 26, finds nothing in 13 (rules it does not implement: V-CLS-1's kinds and duplicate fields, V-NEW-2, V-THROW-1, the `dispatch` values, V-HEAP-1, V-FLAG-1 and the like) and cannot read one document (V-SYN-2's missing member). They are for the validator of M4-T1b, which is the reading that decides |
| 6 | The 4 patches that stop being violations (section 0, 10c, notes section 6) | read by hand against the rows, and applied (`m2-calls`, `m3-arrays`, `m3-new`): the replacements are violations by the rows' text |
| 7 | ECJ 3.46.100 on the five sources | the same instructions in the same order for `objects`, `dispatch` and `throw`; `args` and `refused` differ in the layout of the loop of `fill` (the test at the bottom, ECJ's usual form, which `m2-loops` covers), in `same` (two returns in place of a `goto`) and in the order of a record's methods |
| 8 | The JVM, `Exp2` (`docs/notes/ir-spec-m4-jvm/`, three execution modes) | the table of `docs/notes/ir-spec-m4.md` section 2: the four narrow field types, the order of a null receiver against its operands, the default of a new object |
| 9 | `make t0` and the Gradle tests of `frontend/{ir,lift,structure,emit}`, which read the spec | pass: the readers that existed before M4 see only the markers and sections they knew |

## 3. What this task did not do

- **No second lifter and no independent validator.** The lifter of M4-T1c is written from the text and compared with the five examples; its first disagreement is a question for this text or for the lifter. The validator of M4-T1b reads the 44 patches of 10c, and the ones that it does not report by the rule they name are findings.
- **No random programs with objects.** M4-T5a's generator is that, and the differential run of M4-T2a's activation runs the pipeline on them.
- **No kotlinc.** The examples are javac's. The Kotlin forms (`checkcast` over an array, `Intrinsics` on object parameters, `lateinit`, `object`) are M4-T1c's tests and `[M4.kotlin]` of M4-S2.
- **`bastore` into a `boolean[]` of a class file of version 49 or 50** (decision "M3-T9c"): M4-T1f's case.
- **The selection of JVMS §5.4.6** for default and maximally specific methods (L34): the examples have one implementation of one method; the lifter's tests have the others.

## 4. How to run it

From the repository root, in the agent image: `bash docs/notes/ir-spec-check-m4/run.sh`. It needs `javac` and `python3`, writes under `build/ir-spec-check-m4/`, and takes about ten seconds.
