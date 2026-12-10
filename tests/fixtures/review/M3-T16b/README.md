# Reviewer fixtures for M3-T16b

The review of `lean/AchatesExec/Bridge/Json.lean` for the M3 values (`B`, `S`, `C`, arrays of 1 to 30
dimensions, `void` outcomes, `post`; the typed layer by format type) is in `docs/reviews/M3-T16b.md`.
`run.sh` runs everything here; the gate runs it (`scripts/gate.sh`, `review_fixtures`). None of these
files is a fixture in the sense of `docs/fixture-format.md` (no `// achates-fixture` marker): they are
the reviewer's drivers and case lists. The verdict drivers of the M1-T4b set (`../M1-T4b/Diff.java`,
the Java codec's verdict on a case file; `../M1-T4b/Diff.lean`, the bridge's, in the same words) are
reused as they are; that set keeps the M1 types, the vectors and the stress cases.

**The property.** For every signature over `Z`, `B`, `S`, `C`, `I`, `J` and arrays of them (one to
30 dimensions) and every line, the bridge gives the verdict `docs/value-format.md` gives: the id of
the first error in the order of section 9, or the canonical text of the value read; and that verdict
is the Java codec's. The typed layer never passes a value as one of another type: the format type
written in the entry, not the Lean type, decides the range read and the number written.

| File | What it checks |
|---|---|
| `Props3.lean` | the Lean type of each format type and the shapes of `Args` and `Comps` (decision "M3-T16b" item 4: none `Unit`, one itself, more right-nested with no `Unit` at the end), with the shapes not taken as `#check_failure`; the old layer still has no instance for a narrow type or an array; `respondOn` with the identity on `BitVec 16` under the four pairs of `short`/`char` types (the parameter's type decides the range, the result's the spelling), a `byte`, a `void` method writing two arrays, a value with two written arrays, the 30-dimension type as parameter and as written parameter, `()V`; the writer against a reference writer written from sections 3, 4 and 9 (decimal text by repeated division) on every edge, every 8- and 16-bit pattern and 3,000 seeded values of seeded types up to 30 dimensions, each also read back as itself by `decodeInput`, `decodeOutcome` (in `ok` and in `post`), `Json.parse` + `readVal`, and through `Ty.ofVal`/`Ty.toVal`; `ok:null` one text for `void` and the null array |
| `pins.py`, `pins.tsv` | 851 lines whose verdict is written from the text (sections 3, 4, 6 and 9): the narrow scalars at and beyond their edges and against every non-canonical and wrong-kind token; arrays of every element type with `null`, rows, wrong elements, errors left to right; nested arrays with null rows; the 30-dimension type with a scalar at the bottom in `args`, `ok` and `post`, and the 31st level as `syntax`, `type-mismatch` or `unsupported-type`; `void` against the null array; `post` arity, types, order against `ok`, beside other kinds; whitespace, member order and escapes; the canonical writer. Both readers must give exactly the listed verdict. Format: `dir <TAB> sig <TAB> post <TAB> line <TAB> verdict` |
| `cases.py` | 27,262 agreement cases, generated at run time (not committed): every type of up to three dimensions against 72 value tokens as the parameter, the return and the written parameter; pairs of parameters; one- and two-character descriptor strings as parameters, return and `post`; 28 to 40 dimensions against values of neighbouring depths |
| `Gen3.java` | `Gen3 <n> <seed> <out.tsv>`: seeded lines over the M3 types with 0 to 31 dimensions, `post` of written and other parameters, values replaced by tokens of other types and edges, values wrapped in 1 to 32 brackets so that their depth crosses the 32-level limit, text edits, whitespace and `\u00xx` respellings (ASCII; no surrogate escape, where the two readers differ by design: decision M1-T4b item 6) |

Case format of `cases.tsv` and the generated files: `dir <TAB> sig <TAB> post <TAB> line`, `line` raw or
`hex:<utf-8 hex>` when it holds a control character; `#` starts a comment.

Environment knobs of `run.sh`: `GEN3_N` (generated lines, default 30000) and `GEN3_SEED`. The set runs about
25 CPU s alone; it has no wall-clock limit (the timed cases are in `../M1-T4b/Stress.lean`).

What the review tried beyond the set, once (`docs/reviews/M3-T16b.md`): 300,000 more generated lines (seeds
2 to 4), 0 differences.

**M6-T4e reviewer step before round 1 (2026-10-23).** The bridge's `Ty` gains `node` (docs/value-format.md 15); `Props3.lean`'s
`randVal` match is total again with its case (`randTy` makes no node type, as it makes no object type). Nothing else of the set reads
nodes: the node vectors are the Java codec's (value-format 11), the bridge's node reader has `AchatesProof.BridgeM3`/`BridgeM6`.
