# M5-deeprow: the evidence for decision "M5-deeprow"

Architect, 2026-10-10, branch `M5-deeprow`. The code was read on `main` at `443e6ef2` and not run. The record was read on branch `M5-T1c` at `2a1c2b28`. This note holds what the decision's items 1, 2, 3 and 6 rest on, with line numbers, so that the builders of M5-deeprow-f1, f2 and f3 start from it.

## 1. The model's batch stops at its fourth failure

`frontend/conformance/src/main/java/achates/conformance/BatchProcess.java`:
- line 31: `MAX_FAILURES = 3`.
- `run` (lines 77 to 116): `failures` starts at 0 for the batch, and nothing resets it. Each attempt that ends before the batch does, by a timeout or by the process dying, is one failure (line 94).
- Below the cap, the failed row gets the failure's line and a fresh process starts at the next row (line 107).
- Above it (line 96), every row left gets the same line (line 98). That includes the failed row, and every row after it, which never runs.
- The class comment says "A run of `MAX_FAILURES` such rows gives up". The code counts every failure of the batch, not a run of consecutive ones.

`frontend/diff/src/main/java/achates/diff/Diff.java`, `compute`:
- line 263: the batch is all of a method's inputs, unless `stopAtFirst`.
- line 294: rows are reported from 1.
- Model timeouts are counted from the lines equal to the timeout line, and crashes from the batch's count. So the unrun rows count as the last failure's kind.

`frontend/cli/src/main/java/achates/cli/RunCommand.java`, line 100: `achates run` passes `Integer.MAX_VALUE`, no cap. Its comment says why: "a call that timed out must not hide the outcomes after it".

**The record's counts** (`git show M5-T1c:docs/notes/m5-t1c-shared-deep-rerun.md`):
- Each compiler has 5,060 rows and 657 mismatches.
- The first five displayed mismatches are rows 1144, 1833, 3505, 4407 and 4408. So exactly three rows failed before 4407.
- If row 4407 was the fourth failure, the mismatches are 3 + (5,060 − 4,407 + 1) = 3 + 654 = 657. This is the count of both compilers, in this run and at M4-T1a (`docs/notes/M4-T1a-gate.md` section 5), with the same five rows.
- Triage's run 1 gave 2,432 per compiler. That is the same stop, at row 5,064 − 2,432 = 2,632.
- Rows 1144, 1833, 3505 and 4407 show the JVM's `out-of-memory`. Row 4408 shows the JVM's `ArrayIndexOutOfBoundsException` against a model `timeout`: the batch never ran it, and `achates run` answers it alone (triage's run 5).

M5-deeprow-f2's step 1 turns this reading into a test before any change.

## 2. The two tasks' tree leaves the method's differential as `main`'s

`git diff --stat main...M5-T1c -- lean frontend/diff frontend/verify frontend/jvmrun frontend/cli frontend/conformance frontend/value frontend/fixture tests/fixtures/review/M3-T4b tests/fixtures/expected` prints nothing. The merge base is `3f825762`, and `M5-T1c` holds `M5-T1b` whole (`e54820ef`, merged at `8e4af097`). The branch's records give the goldens as unchanged: 1,690 IR documents, 1,690 manifests and 8,450 Lean modules. The near-miss passed by hand, seed 1791607066 (`2a1c2b28`).

## 3. The input generator already bounds an array's elements; the header cannot ask

- `frontend/diff/src/main/java/achates/diff/DiffInputs.java`, line 75: "A range of an array parameter bounds its elements". `arrayLines` passes the range at a parameter's position to `ArrayInputs` as its element range.
- `ArrayInputs` keeps the element type's edge values that lie inside the range, writes patterns between `lo` and `hi`, and folds random values into the range.
- The test `ArrayDiffTest.aLengthBoundAndAnElementBoundHold` shows it on `[[I` with the range `-3..3`.
- `frontend/fixture/src/main/java/achates/fixture/Resolver.java`, line 211: a target that is not `len(...)` must be a parameter of primitive integer type. Otherwise the error is `bound-target`, "not a primitive integer".
- `frontend/cli/src/main/java/achates/cli/DiffUnits.java`, `addRanges` (line 320): sets the range of a named parameter at its position, with a hull across parts. So once the header admits `elem(p)`, giving it `p`'s position is the whole change on this side.
- `Diff.inputBounds` keys every range by position, with absent entries. Only a bounded method's key moves.

## 4. A header's `len(p)` reaches no input

- `DiffUnits.addRanges`, line 320: a `len(...)` target gets `k = -1` and is dropped. The method's comment says "which the differential does not take before M3".
- `DiffUnits.shapes`, line 302: every fixture method's shape has `DiffInputs.ArrayOptions.NONE`, so no length range reaches `ArrayInputs`.
- `ArrayInputs.LENGTHS`, line 26, is then the lengths of every innermost array: {0, 1, 2, 3, 5, 8, 17}.

Six files carry `len` bounds: `tests/fixtures/java/tricky/RecursionArray.java`, `tests/fixtures/kotlin/tricky/RecursionArray.kt`, `tests/fixtures/review/M4-T1c/Casts.java`, and `tests/fixtures/review/M4-T3a/Paths.java`, `Calls.java` and `WriteBackIndex.java`. (`spec/FieldArray.kt`'s `len in -3..40` names a parameter called `len`.)
