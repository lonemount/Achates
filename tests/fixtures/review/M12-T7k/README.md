# M12-T7k review — audit honest documents without list-length reduction

The property this set defends (`docs/reviews/M12-T7k.md`): the statement
listing's words audit (`scripts/check_statements.lean`, `wordsAudit`) must
audit every honest manifest against its `Ir.doc` **at every size the emitter
emits**, under Lean's default recursion and heartbeat options, and must still
refuse a dishonest manifest. The product change replaced the audit's full
`Meta.reduceAll` of the document term with `closeInputTerm`: a syntactic
closure over the input definitions' kernel values that leaves the data
unreduced (rewriting the writer's `List.flatten` to the executable
`List.flattenTR`), so neither Meta recursion depth nor Meta reduction work
grows with the length of a list in the document.

On `main` the old `Meta.reduceAll` unfolds the writer's chunked `List.flatten`
into a cons term as deep as the flattened list and overruns Lean's default
recursion limit 512: the audit reports `cannot audit … maximum recursion depth
has been reached` for an honest document the emitter really produces. This set
builds such documents and asserts that the audit now **lists** them, and that a
dishonest manifest is still **refused**.

## What the cases are

`tools/gen_ir.py` writes honest `achates-ir/0.1` documents at the emitter's
real boundaries (the sizes real code reaches: up to ~800 statements, 140
locals, 64 divisions per method; and the IR's own limits: 255 array
dimensions, expression depth 64, statement nesting 32). Each is checked by
`achates check`, emitted by `achates lean`, compiled, and listed.

- **honest** cases assert the audit lists the document (exit 0) and the
  listing's two word columns agree for every method (the decision accepts).
  These fail on `main` with the recursion-depth error.
- **weak** cases take an honest document, drop `nonnull(p0)`/`unshared(p0)`
  from the manifest row of a method buried deep in a long method list, and
  assert the audit refuses the mismatch — the audit must compute the strong
  `Sem.expectedWords` from the evaluated document even at that size.
- the **phantom** case adds an ACCEPTED manifest row for a method absent from
  the document and asserts the audit refuses it.

- the **resid** case (C2-T1zi) plants a residual input constant in an emitted
  module (`tools/resid.py`: an inductive type of the module, and the method
  list under a function of that type) and asserts the audit refuses it at the
  listing with `the reduced term still names input constant`: no definition the
  audit compiles names a constant of an input module. With the scan taken out
  of a copy of the script the planted document lists, both entries' words
  equal, so the scan alone refuses it.
- the **unit5** case (`--deep`; C2-T1zi, `docs/reviews/C2-T1zi.md`; decision
  "C2-T1zh", item 1) is a generated unit of five programs in the shape of the
  generator's `ecj/c0000`: 300 methods in two parts of the methods list, 30
  classes with 35 fields, 10 extracted constants, and 290 + 50 `Nat` numerals
  in its records and constants (the real unit: 306, 30, 35, 10, 265 + 50).
  Before C2-T1zi the audit compiled the whole closed document as one
  definition. The pinned compiler's simplifier nests once for each binding of
  the code it simplifies, against a depth of 8,192 (the compiler's own floor,
  `withAtLeastMaxRecDepth 8192`; the listing's default 512 lies below it). This
  document needs a depth between 9,344 and 9,350, the real unit between 8,232
  and 8,240, so both stop with `maximum recursion depth reached in the code
  generator`; the set's other honest documents need less (`methods600` lists).
  C2-T1zi compiles the document in definitions of at most 192 nodes (the
  largest here and on the real unit: 107), so the case lists. **unit5-weak**
  drops `extracted_constants` from the last program's reader of a constant and
  must be refused.

The default (gate) run uses the cheap boundary documents; `--deep` adds the
larger ones (many methods, the mixed large-method shape, the generated unit). The sibling sets
`../M12-T7f` (native reduction and smart unfolding stay refused) and
`../M12-T7j` (eliminator tags and extensions stay refused) guard the refusal
side; this set guards the honest-size and correctness side.

## Files

| file | role |
|---|---|
| `run.sh` | the driver: `run.sh [<repo root>] [--deep]` |
| `tools/gen_ir.py` | writes honest boundary IR documents (judges nothing) |
| `tools/weaken.py` | drops a precondition word from one manifest row |
| `tools/resid.py` | plants a residual input constant in an emitted `Ir.lean` |

No file carries the `// achates-fixture` marker: the documents are generated at
run time, not committed as judged fixtures.
