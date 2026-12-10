# M6-T4b-f1, trusted step 1 (2026-10-20)

The approved design is `m6-t4b-f1.md` (sections 3, 4 and 7), decisions
“M6-T4b-f1, the design”, “M6-T4b-f1-r1” and “M6-T4b-f1-r2”, approved at step 0
round 3 (`a282efcd`). This is the builder-trusted step only, on S1 (cores
12–15, CPU quota 4). No gate, review-set run as a record, mutation run or deep.

## Base and rule 5

`git merge-tree --write-tree HEAD main` named no conflict. Merged main at
`afb69cb3e2e0e56f2d2477accf0b1981d98aad25`, merge commit `07f44a216`.
DF8 and M6-T1e are absent there: TB is its own paragraph/check; TJ4 acts at the
existing field, move and call sites. The merge contains no own/ir change.

Read `git diff main -- STATUS.md`: this task's lines only; no removed line was
restored by the union driver. That reading and the claim are committed separately
at `5e1fea496`. Before it, the required foreground root Gradle command passed
(about 290 s); its hook's t0 passed (wall 12.6 s, judged 9.0/240 CPU s).

## Spec/API reading and placement

Read ownership sections 1–5.1, 8, 9 and 12; IR V-FIELD-1, V-ASG-1, V-STORE-1,
V-CALL-1, V-TEST-1, V-NARROW-1, L36 and the must-analysis; PLAN sections 3, 4,
6, 7 and 8; the approved note's construction and round-3 observations O13–O16.

Checked [JVMS 21 §4.10.1.2](https://docs.oracle.com/javase/specs/jvms/se21/html/jvms-4.html#jvms-4.10.1.2),
particularly `isJavaAssignable` and the null rules. Verification accepts class
references at interface destinations without requiring an implementation relation;
null also passes reference destinations. Thus an untyped junction alone cannot
justify bottom: TJ4(b) needs a `Ref` operand and reference classes on both sides.
The interface and open-root tests exercise this distinction. Narrowing retains
the original path; the IR's must-analysis establishes which execution can reach
that narrowed arm. No verifier rule or assumption vocabulary changes here.

All 14 quotations of the note's section 4 occur word for word in ownership.md
(whitespace normalized, the lattice quotation's explanatory ellipsis omitted).
“Past either limit” becomes “Past any of the three limits”, as instructed.

The sites of TJ4(a), computed on the merged base by section 3.7's rule:

| Site | TJ rule and treatment |
| --- | --- |
| `loadField`, `Path.plus(fieldStep)` | TJ1 filters each base path at its declaring class, including unusable bindings; omitted targets are stale. |
| `storeField`, slot and `Path.plus(fieldStep)` | TJ1 makes no slot at an untyped base. The row still reports and records its move/copy facts. A typed base keeps its write when TJ2 omits the move's rewrite (F1). |
| `move`, `Path.append` | TJ2 reads the moved value's full path, then keeps only typed rewritten suffixes. The original reviewed move signature and patch runs remain. |
| `call`, `CallAccess` effects | TJ3 guards reads, writes, shapes and write invalidation. Independence's comparisons and all reports still use the original arguments. |
| `call`, independence and `alias` | Compare paths only, form no retained path; unchanged. |

Array-only `Path.plus` sites remain as before: valid array operands have their
array types by V-ASG-1/V-STORE-1/V-CALL-1. TB catches planted growth at those sites.
TJ4(b) ends a state after the junction's row has reported and made its facts and
other typed effects. State updates preserve bottom so that the enclosing
assignment or constructor store cannot revive it.

The implementation reuses the reviewed round-3 prototype's protected placement
and transfer structure. Its environment switches and census are removed. The
store records its moved value explicitly (ordinary uses have no side effect),
allocation types are recorded at dispatch, and L's statement walk is iterative.

TJ0 steps read only reference classes. TB reads a node's variants before testing
openness. L includes each outline body once, without following outline references;
the statement walk for L uses a queue. Allocation roots keep the type made by the
statement, not the receiving local's class. TB is beside `budget.take`, reads all
binding paths and the method's own summary at round entry, and never asks a root
for its type. The message retains “array path” for index-only paths.

## Preservation computed at this base

[The audit](m6-t4b-f1-step1/preserve.py) reads each hunk using both header counts,
including a truly empty context line (O14). It matches the full preimage in the
base file at the match nearest the header, rather than using header coordinates.
Every own preimage is unique at this base. It checks actual edit intervals against
both removed lines and runs between the first and last changed line.

- [hunks.tsv](m6-t4b-f1-step1/hunks.tsv): file, patch, header line, actual line,
  first/last changed positions, removed lines. All own files: 63 hunks, 54 distinct
  removed lines. MethodAnalysis alone: 48 hunks/runs and 41 distinct removed lines.
  Zero removed lines or protected runs changed; no insertion inside a run.
- [review-users.txt](m6-t4b-f1-step1/review-users.txt): the base's review-tool member
  users found by searching package/type names. To cover every member they can name
  or reflect on, the signature comparison preserves **all** pre-existing members,
  including private ones, rather than only those found by the search.
  [member-signatures.py](m6-t4b-f1-step1/member-signatures.py) compares `javap -p -s`
  against the base jar saved after the root build and before edits. The baseline
  [members.tsv](m6-t4b-f1-step1/members.tsv) has 526 members in 48 classes;
  zero signatures missing or changed. Compiler-generated lambda bodies are
  excluded; their names are not source members.
- [plants.tsv](m6-t4b-f1-step1/plants.tsv): all 75 exact own plant preimages searched
  by the tools of `M4-T1d`, `M4-T2b`, `M4-T16d`, `M5-T1b` retain their counts.
  The census was searched anew: other source users compile/reflect on members or
  apply catalog patches. Both the existing null-field return and the call/allocate
  plant texts remain, including the three texts round 1's prototype broke.

`git apply --check` checks all 103 catalog patches: 95 apply unchanged. The eight
below fail on context only and need the role-correct builder step 2b. None has a
removed line changed by TJ. No catalog patch was edited by this step:

1. `own-off-alias-return-fresh-moved.patch`
2. `own-off-alias-return-params-borrowed.patch`
3. `own-off-alias-store-fresh-allocations.patch`
4. `own-off-alias-store-params-borrowed.patch`
5. `own-statics-store-into-owned-tree-allowed.patch`
6. `own-summary-drop-callee-writes.patch`
7. `own-summary-drop-receiver-writes.patch`
8. `own-summary-writes-move-readonly.patch`

Step 2b changes context and line numbers only. The later triage step owns
`mutate --targets own --check-patches`; the review owns the manifest/resolution
digest comparison with and without TJ (O9). Neither was substituted by this audit.

## Tests and handoff

`TypedJunctionsTest` has 15 tests, with 28 module-resource documents spelling the
approved examples. These are module tests, not verdict fixtures. They cover:

- the nine section-1 documents, the note's section-5 manifests, and O13's alternate
  loop and recursion;
- typed/untyped field reads and stores, unusable bindings and partially omitted
  paths; typed/untyped move rewrites, below a node result too; typed/untyped call
  arguments and effect suffixes; inside and outside TJ4(b)'s scope;
- F1's three moves: typed slot writes and move facts kept; F2's receiver-copy and
  receiver-argument reports and static-write/alias reports beside an untyped
  argument; O1's `vwrite` gets a manifest;
- O2's interface destination and open roots, with state continuation and stale
  moved bindings; value-class copies remain outside TJ2;
- F4's open-node result, open variant with a reference field (O15), and same-named
  reference variant chains of different depths, with the independent `ok` method;
- L versus L+1 for binding paths and both summary sets, index-only message,
  unknown allocation/parameter roots, finite open cycles, the class-flow pass,
  and outline allocations/call results. An extra outline new flows into a shallow
  local so the test specifically needs the new's own class in L (O7).

F3's nullable `M` arguments and held-slot tests require M6-T1e, which is absent.
As the note's section 10 requires, whichever merges second carries those tests
and applies TJ4(a) at `call`'s admitted M arguments, `State.read`'s held slot and
`move`'s held-slot rewrite; TJ4(b) remains at Ref only. This is the planned handoff,
not an implementation of M6-T1e in this step. No verdict fixture is missing beyond
O1's `vwrite`, which the next reviewer step adds to its own set as already planned.

The emitter's two changed expectations are only `post`: all six dead-sibling
field runs now have `post: []` (the untyped first field read ends the arm before
its writes); the dead scalar-write run also has `post: []`. Concrete returned
values and the live sibling write-back expectation stay identical. These are the
two test cases named in the approved note's section 6.

Validation (foreground on S1):

| Command/check | Result |
| --- | --- |
| `./gradlew -q :frontend:own:test :frontend:emit:test` | PASS: own 443, emit 126; zero failures/errors/skips. Final run 6.966 s, emit already passed on the changed source; final run adds the class-flow regression. |
| Preservation and patch check above | PASS; eight context-only patches listed for 2b. |
| `bin/achates fixtures build --out build/fixtures && bin/achates fixtures golden` | PASS: 1,932 built, 0 errors (4.160 s); all 1,932 IR documents, 1,932 manifests and 9,988 Lean modules equal (13.546 s), no missing golden. |
| Required foreground root Gradle command after final STATUS edit | PASS, exit 0, 283.477 s. No native-trace stop in either root command. |
| `make t0` before implementation commit (also enforced by the commit hook) | PASS, exit 0: W34.7/180 s, C59.5, f1.75, judged33.9/240 CPU s, Q4/1. [Table](m6-t4b-f1-step1/t0-table.txt). |

Next: the builder's 2b first, then the reviewer step's re-pins of the sets the note
names (including O1's added case). The approved step-0 review file is left intact;
triage writes the later review request after its patch run and gate.
