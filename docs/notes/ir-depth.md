# Depth in `frontend/ir` (M1-T1c)

What was built for decision "IR expression depth" (`docs/decisions.md`), items 1, 2 and 4, and for the four defects of
`git show M1-T2:docs/notes/ir-deep-trees.md`. `docs/ir-spec.md` does not state V-SYN-4 until M1-T1d; until then the
decision is the authority.

## The rule as implemented

- **V-SYN-4 (a).** `IrValidator.exprDepth` counts a node as the decision defines it (`const`, `load` 1; `unop`, `conv`
  1 + `arg`; `binop` 1 + the larger of `left`, `right`; a `load`'s `place` does not count) with an explicit work list, not
  recursion. `Ir.MAX_EXPR_DEPTH` is 64. The `value` of `assign` and `return` and the `divisor` of `check.divisor` are
  checked; one error for each deeper member, at that member's pointer, and the ordinary rules still run on the tree.
- **V-SYN-4 (b).** `JsonTree.MAX_NESTING` is 256 (the document object is level 1). `JsonTree.parse` counts the nesting
  itself and refuses the object or array that would be level 257 before it reads anything of it. The caller gets a
  `SyntaxException` whose `rule()` is `V-SYN-4` (`V-SYN-1` for every other failure), and `IrValidator`, `IrReader` and
  `achates validate-ir` report it with method `-` and an empty pointer, as they report V-SYN-1. Jackson's own
  `maxNestingDepth` is 257, one above, so the check in `value` always fires first: a Jackson limit (a string of over 20
  million characters, a name over 50,000, a number of over 1,000 digits) stays V-SYN-1. `IrValidator.validate(Node)`
  (a tree built in memory) first runs `JsonTree.nestsDeeperThanAllowed`, which is iterative, so the validator is safe
  on any tree.
- A text of 100,000 or a million `[` is refused after 257 levels; the rest of the text is decoded (linear) and not read.

## The four defects

1. **Jackson's nesting bound** (1000): now 257 and meant to be hit by our own check at 257, reporting V-SYN-4.
2. **Null `JsonLocation`.** `StreamConstraintsException` has `getLocation() == null` (checked on Jackson 2.16.1: a
   1,000-digit number and a 50,000-character member name). `JsonTree.parse` leaves the position out of the message.
3. **Recursion.** Every recursive walk is bounded: the reader (`JsonTree.value`), `IrReader`, `IrValidator` (`expr`,
   `operand`, `guard`, `reads`) and the record `equals` on nodes recurse at most 256 levels, because (b) stops any
   text, and `validate(Node)`, first. Measured: the whole validator and reader pass a document nested exactly 256 levels
   on a 256 KiB stack (`DepthTest.theBoundsHoldOnA256KiBStack`). For records built in memory, which can be any depth,
   the choice is **no recursion**: `IrWriter.expr` walks with an explicit work list of nodes and the text between them,
   so `IrWriter.write` writes a tree of 200,000 levels (tested on a 256 KiB stack) and the validator then refuses its
   bytes with V-SYN-4. No exception is added, and the writer never refuses. The records' own `equals`, `hashCode` and
   `toString` are recursive (they are `record`s) and outside the guarantee, as the decision says: a test that
   compares or prints a tree deeper than a few thousand levels overflows.
4. **Pointers.** `IrValidator.Ptr` links a pointer to its parent's and renders the text only in `IrError`'s
   construction, so a validation holds memory linear in the depth. `Ptr.equals` and `hashCode` are iterative (the validator
   compares the pointer of a `toBool` and of a `Z` load with the place where they are allowed).

## Tests

`DepthTest` (fast): 64 and 65 in `assign`, `return`, `check.divisor`; left and right of a `binop`, a sum `a + ... + a`
and a chain of `conv`; every too deep member reported once; exactly 256 levels judged by the other rules and 257 alone;
100,000 and a million open nests in bounded time; the M1-T2 review's documents (500, 1,000, 30,000 terms); records of 65 to
200,000 levels through the writer; Jackson limits; deep pointers. The table check in `InvalidDocumentsTest` is written
so that it holds with and without the V-SYN-4 row in the spec's table: every rule of the table has a file, and the only
file whose rule is not in the table is V-SYN-4. `V-SYN-4--*.json` under `src/test/resources/ir/invalid/` are written by
`SpecDoc.invalidCorpus` (`-Pregenerate`). The JSON Schema cannot state a depth, so V-SYN-4 is not one of the
`SHAPE_RULES`.
