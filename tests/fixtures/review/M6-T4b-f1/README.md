# Reviewer set for M6-T4b-f1 (typed junctions TJ0 to TJ4 and the bound TB in `frontend/own`)

Filed by the reviewer on 2026-10-20 at round 1 of `docs/reviews/M6-T4b-f1.md`, against branch `M6-T4b-f1` at `d9bef1cd` (base `main` at
`afb69cb3`; the trial merge with `main` at `73f28f54` is clean). The round found no defect; the set pins the product's answers, each
derived from the text, on the shapes that the diff touches and that the earlier sets do not hold.

**Property.** `docs/ownership.md` section 4, "Typed junctions": a field place, a move and an argument are junctions, typed at a path `p`
when a class of the place is a class of `p`. A junction that is not typed forms no path, so its read, write or effect is not made; at a
`Ref` operand with reference types on both sides no execution reaches the statement, the statement is judged as its row says, and the
state after it is `⊥`. The write rule: a usable base that is not typed at its place forms no slot and writes nothing; 5.1 rule 4: an
argument that is not typed at its parameter has no effect. Everything before the arm's first junction, and every live arm, is judged as
before, and the model of an accepted method gives the outcomes the text gives.

**Run.** `tests/fixtures/review/M6-T4b-f1/run.sh [<repo root>]`. Needs `python3`, `java`, `javac`, `lake`, the CLI's install and `lean/`
with its library built. About 11 CPU s alone by the shell's count (7.5 s wall on lane T, 1-minute load 3.5; one javac, one JVM, four
check/lean/lake/run rounds). `PIN=1` rewrites `expected/judge.txt` (the reviewer, never the gate). What it reads is in `reads`.

| Tool | What it is |
|---|---|
| `tools/docs4bf1.py` | 11 hand-written IR documents in review/M6-T4b's DSL (`../M6-T4b/tools/docs4b.py`, imported by path) over the tree `r.S {r.V1 {int n}, r.V2 {final V1 x}}`, a holder `r.H {int c; V1 v}` and the value tree `v.S {v.V0 {int n}, v.V1 {final int k}}`, with the reviewer's expectation for each (`expect.txt`, C lines as docs4b.py) and the model runs of check 2 (`models.txt`): a01 the dead arm's junction inside a loop body that continues, with a live tail after the loop; a02 the arm's statements in an outline; a03 the arm in a switch case beside live cases; a04 the arm leaving a block by a `break` after its junction; a05 a write to `g` before the arm's junction and one to `h` after it; a06 the narrowed local as the argument of a writer, beside the live call; a07 a value-class variant's arm (in (b)'s scope) and the live read after the join; a08 the narrowed local as the receiver of a variant's instance method; a09 a live argument whose path goes through the sibling-typed field (typed: the callee's write is made at `p`); a10 a callee's shape `(0, .x, .n)` through that field, on a plain and on a live narrowed argument; a11 a constructor whose dead arm reads through the narrowing, then the receiver's fields assigned after the join. |
| `../M6-T4b/tools/Judge4b.java`, `judge4b.py` | Review/M6-T4b's driver (validator, reader, writer, checker in one JVM) and its reading of the expectations, reused. |
| `expected/judge.txt` | The product's answers, byte for byte (18 expectations, all held at the pin). |
| `expected/findings.txt` | Recorded disagreements: none. |

**Check 2** builds a01 to a04 with `achates check`, `achates lean` and `lake build` (no warning) and runs their models on hand inputs:
`ok` is the returned value and `post` the written parameter `h` as the live statements leave it (a01 and a04: `c` 1 after the live
write, returned; a02: `c` 1; a03: `c` 2, 5 or 0 by the case taken). No dead arm's write reaches an outcome.

**Power.** With `main`'s `frontend/own` (compiled from `git archive main`, first on the class path) in place of the branch's: Judge4b
is still running at 30 s on a01 (the finding of `docs/notes/m6-t4b-f1.md`, section 1: the loop's head never settles), and on the other
ten documents 8 of 17 expectations fail and 7 pinned lines differ, each by the dead arm's reads or writes (`reads=[p]` kept, `writes=[h]`
or `[p]` from the arm: a02 to a06, a08, a11). Under the branch every answer is the text's.

**What it does not do.** No producer is involved (the documents are the reviewer's, and no file here is a fixture: no marker, no header).
The comparisons that need `main`'s tree (the 43 `own` and `ir` patches' per-document digests, the 3,844 step-0 documents against the
prototype and the trial merge) are in the review record, not here.

**Merge step (e) (2026-10-20, the limited round on the merge of `main` after M6-T1e; `docs/reviews/M6-T4b-f1.md`, "Merge step (e)").**
Five documents added to `tools/docs4bf1.py`, each an attack by construction on section 10's rule for M6-T1e's sites ((a) at `call`'s
`M` arguments, `State.read`'s slot and the move's held slots; (b) at `Ref` operands only) and round 1's O17 (`callBot` reads only the
`Ref` arguments of the incoming state). b01 to b03 are kotlinc documents (a nullable parameter needs V-FLAG-1's flags; `kt()` sets
them): b01 `asq`, the `as?` join's `M((P(0)))` of class `V1` passed to a nullable `V2` parameter, with and without a callee write, then a
write to `p`: the effect is left out, the state goes on and `writes [p]`; the pre-section-10 merge tree `f76607823` gives `writes []`
there (O17's defect). b02, the `Ref` control: the narrowed local as the argument ends its arm, and the arm's store to `h` is not made;
`m2` is the typed, live call. b03, an `M` argument typed at its parameter forms the callee's effect. b04, a copy group's held slot
through a typed move, written through the other local after it. b05, the group's move whose value is not typed at the slot: the slot's
write is made, the rewrite is left out, `⊥` after it, the write after the join is live. Check 2 runs b01's `f` and `fw` and b02's `m`
through `check`, `lean`, `lake build` and `run` (the write after the nullable call is in the model). The pin gained these documents'
lines only; every earlier line is unchanged. About 45 CPU s alone by the shell's count on lane S2, where `review/M6-T4b` counts 79
against its recorded 40.
