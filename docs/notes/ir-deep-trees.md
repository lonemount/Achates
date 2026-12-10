# Deep trees in `frontend/ir`: what the M1-T2 review found, what was measured, what has to change

Written by builder-trusted, round 2 of M1-T2 (2026-09-30), for the owner of `frontend/ir` (M1-T1b, builder). `frontend/ir` is not in the
`builder-trusted` paths of `agents/paths.toml`, so the change below was not made here: it was tried in a scratch copy
outside the repository (`/tmp`, not kept) and is described so that it can be made once, in the right place.

> **Status (M1-T2 round 2, 2026-10-01).** Decision "IR expression depth" (`docs/decisions.md`) answered this note, and in a
> different way from its item 2: instead of making `frontend/ir` accept every depth a class file can build, it bounds the
> IR (an expression is at most 64 deep, V-SYN-4) and makes the lifter store deeper subtrees in temporaries (L13). The last
> section, "Which proposals the decision took", says what was taken. The text above it is the evidence as it was written
> in round 1 of the review; "What the lifter does meanwhile" is replaced by that section.

## The defect

`tests/fixtures/review/M1-T2/Deep.java` has `sum1000(int x) { return x + x + ... + x; }` (1000 terms: 2 KB of bytecode, which the
JVM runs). The lifter's answer is one `return` whose value is a left-nested tree 1000 deep. `docs/ir-spec.md` has no bound on the
depth of a tree (sections 3, 10), so the document is valid, and `IrWriter.write` and `IrValidator.validate(byte[])` must accept
it. They do not, in four ways:

1. **Jackson's nesting bound.** `JsonTree.FACTORY` is built with Jackson's default `StreamReadConstraints`, whose
   `maxNestingDepth` is 1000. A tree 1000 deep is about 1004 levels of JSON (the tree, the `return`, `body`, the method,
   `methods`, the document).
2. **A `NullPointerException` in the error path.** The bound is reported as a `StreamConstraintsException`, a
   `JsonProcessingException` whose `getLocation()` is `null`; `JsonTree.parse` (line 88) calls `e.getLocation().getLineNr()`. The
   caller gets a raw NPE, not a V-SYN-1 error.
3. **Recursion.** `JsonTree.value`, `IrValidator`'s `LiftedCheck.expr` and `operand`, `IrWriter`'s expression writers and
   `IrReader.expr` recurse once per level. On the default thread stack (1 MB for the `java` launcher's main thread and for a
   Gradle test worker) the writer overflows between about 1000 and 2000 levels, and where it does depends on the state of the stack
   (the reviewer saw 994 terms lifted in one run and overflowed in another). That is an `Error`, which no caller expects.
4. **Quadratic memory in the validator.** `IrValidator.at(ptr, key)` builds the JSON pointer of each node eagerly, and each frame
   of the recursion keeps its own: a tree n deep holds about n(n+1)/2 pointer segments at once. Measured with the two changes
   above made and a 512 MB heap: 10,000 terms pass, 30,000 terms end in `OutOfMemoryError: Java heap space` inside `at`.

A class file holds up to about 32,700 `iload; iadd` pairs, and up to about 65,500 `ineg` (one byte each), so the depth a
class file can reach is 65,535 or so. A fix that stops at 1000 is not one.

## What was tried (scratch copy, not kept)

- `JsonFactory.builder()...streamReadConstraints(StreamReadConstraints.builder().maxNestingDepth(Integer.MAX_VALUE).build())`
  in `JsonTree`, and `IrWriter.text` and `IrValidator.validate(byte[])` each run on a thread with a 256 MiB stack.
- With those two changes and the lifter of this branch, `tests/fixtures/review/M1-T2/run.sh` ends `all ok` (the `FrameTop` line
  stays `deferred`): `sum500` and `sum1000` are lifted, valid, left-nested sums of loads, and equal to the JVM on 28 runs each;
  `DeepTest.whenTheIrModuleAcceptsTheDepthTheLifterLiftsIt` runs (it is skipped today) and passes at 1100, 3000 and 10000.
- The same without the big-stack threads (the bound raised, nothing else): in `run.sh` `sum1000` overflows the stack in the validator
  (`IrValidator.at`); in a probe on a fresh main thread 1000 terms passed and 3000 overflowed. The boundary is the stack's state.
- The lifter at 30,000 terms, a 1 GB stack and the default heap: lifted and valid in 4.4 s (`frontend/lift` is iterative over the
  instructions; the time and the memory at that depth are the pointer strings of item 4).

## What has to change in `frontend/ir`

1. `JsonTree`: no nesting bound from Jackson (or one above what a class file can reach, stated in the spec), and no dereference of
   a possibly null `JsonLocation` (report the error as V-SYN-1 without a position when there is none).
2. A stack that does not depend on the caller: either make the reader, the writer, the validator and `IrReader` iterative (an
   explicit stack of work items; the expression tree has four node kinds), or run each entry point on a thread with a fixed large
   stack. A fixed stack keeps a boundary (frames are larger when the JIT has not compiled them), so pair it with an explicit depth
   bound checked first, in one iterative pass, well below what the stack holds and above 65,535 + the nesting of the document
   (100,000, say). The bound is then a rule (a V-SYN code and a line in the spec, which is the architect's and the human's to
   accept) and not an accident of the stack. Without a bound, only the iterative version gives equal behaviour for equal input.
3. `IrValidator`: the pointer of a node is built when an error is reported (a parent link, or a path of keys rendered on demand),
   not at each step.
4. Tests in `frontend/ir`: a valid document whose `return` is a chain of 1,100, 10,000 and 65,000 nodes is valid and writes to
   bytes that read back equal; the reader's error for a depth above the bound (if one is chosen) is a V-SYN error and never an
   exception. `Ir`'s records compare and print recursively too (`equals`, `hashCode`, `toString`): a test or a caller that
   compares two deep trees with `equals` overflows the stack in the same way, and that is for the readers of `Ir` to know.

## Which proposals the decision took

The four items of "What has to change in `frontend/ir`", against decision "IR expression depth" (items 1 to 4) and
`docs/notes/ir-depth.md` (M1-T1c, which carried them out in `frontend/ir`):

1. **No Jackson nesting bound, no null `JsonLocation`.** *Half taken, half replaced.* The null dereference was fixed as
   proposed (a Jackson limit is a V-SYN-1 error without a position; M1-T1c, defect 2). The nesting bound is not removed or
   raised above what a class file can reach. The reader has a bound of its own, 256 levels of JSON (V-SYN-4 (b), section 9
   of the spec), checked before Jackson's limit, which is set one above it. A valid M1 document nests at most 70 levels, so
   256 refuses no valid document, and it leaves room for the nested statements of M2.
2. **A stack that does not depend on the caller: iterative walks, or a fixed stack plus an explicit depth bound.** *Not
   taken as written; the note's reason was taken.* The note said that without a bound only iterative walks give equal
   behaviour for equal input, and that a fixed stack needs a bound that is a rule, not an accident of the stack. The
   decision made the bound a rule, and chose it far lower than the note's 100,000: 64 for an expression and 256 for the
   nesting of the text. Every walk of the reader and the validator is then bounded by 256 before it starts (it passes on a
   256 KiB stack), so they stay recursive; no fixed-stack thread was added. The one walk that is not bounded by the text,
   `IrWriter.write` over records built in memory, has no recursion (M1-T1c: an explicit work list). So the decision took
   the second alternative's rule (an explicit depth bound, a V-SYN code and a line in the spec), at other numbers, and added
   the first alternative for the writer only.
3. **JSON pointers built when an error is reported.** *Taken* as proposed (M1-T1c, defect 4: `IrValidator.Ptr` links to the
   parent's and renders only when an `IrError` is made); memory is linear in the depth.
4. **Tests in `frontend/ir`: a valid chain of 1,100, 10,000 and 65,000 nodes.** *Not taken: under the rule those documents
   are invalid.* The tests are the other side of the bound: depth 64 passes and 65 is V-SYN-4 in each statement kind,
   nesting 256 passes and 257 is V-SYN-4 alone, records of 200,000 levels write and then fail validation, and the
   documents of this review (500, 1,000 and 30,000 terms, as invalid trees) are refused (`DepthTest`). The note's remark
   on the records' own `equals`, `hashCode` and `toString` is in the decision's "What follows": valid documents are safe
   for them, a test that builds a tree deeper than 64 in memory is outside the guarantee.

What the note did not propose and the decision added: **the lifter's side (L13)**. A method whose bytecode builds a deeper
tree is lifted all the same, with a temporary for each subtree that would reach depth 65, so no method is refused or fails
for its depth, and `sum1000` is 15 temporaries and a `return`, not one tree 1000 deep.

**On the lifter's defences.** Round 1's `Lifter.validate` still turns anything the writer or the validator throws, and an
error that names no method, into a `LiftFailure` that names the method, and `DeepTest` still pins that with a stand-in. It
is not needed for depth any more: no document the lifter writes has a statement deeper than 64, so the writer and the
validator never see one. It stays because L12 promises that no exception of another kind leaves `Lifter.lift`, whatever
`frontend/ir` does for another reason. `M1-T2b`'s worry in the last paragraph of the round-1 note (`extract` overflowing where
`lift` did not) is gone with the bound: both write the same document, whose nesting is at most 70.

**What replaced `DeepTest.whenTheIrModuleAcceptsTheDepthTheLifterLiftsIt`.** That test skipped until `achates.ir` could write
and validate 1,100, 3,000 and 30,000 terms. `whateverTheBytecodeBuildsAValidDocumentComesBack` runs unconditionally on the
same depths and on 65,000 `ineg`: a valid document comes back, nothing is refused, and the deepest statement is exactly 64.
