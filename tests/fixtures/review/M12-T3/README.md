# Review fixtures: M12-T3

The IR semantics in Lean on branch `M12-T3` (`lean/AchatesExec/Sem/**`, implementation `9d3a20d6b`; round 2 on the repairs `378b7faa6`), judged against design
note `docs/notes/m12-t1.md` sections 1 to 8 as M12-T1's step 0 approved it (round 10) and the texts it cites.

**Property.** The semantics gives an IR term the meaning the cited texts give it; `Sem.tv` holds for a model only when the
model agrees with that meaning on every entry the manifest's words admit: no word reads `False` where the JVM has an entry,
no class set is wider or narrower than the note's, and the first conjunct and the nodes' values on concrete data are
computable by `decide` (note sections 7 and 9).

`run.sh [<repo root>]` checks the configuration (`scripts/lake.sh --check`), builds `AchatesExec` and runs each module below
with `scripts/lake.sh env lean` (the one way); it then runs the JVM on `tests/fixtures/java/spec/StaticTableScalar.java`
and the CLI's `extract`/`check` on `tools/n/M.java` and `tools/c/M.java`. About 8 s on a built checkout; no wall-clock limit (not a timed set).

The Branch column of the first six rows is round 1's, on `9d3a20d6b`. On `378b7faa6` (round 2) every check passes.

| File | What it checks | Branch |
|---|---|---|
| `lean/ReviewM12T3/F1Constants.lean` | F1. The goldens' `spec.StaticTableScalar` (`Z B S C I J` scalars) and `spec.StaticTableByteKt#at(I)I` (a `[B` record), as terms: `Sem.constantSlots` gives the JVM's slots (`.byte`, `.char`, `.short`, `.bool`), `Sem.entry` runs every method with the JVM's results. Controls: the raw `Sem.run` on the JVM's slots | fails (11 guards) |
| `lean/ReviewM12T3/F1Vacuous.lean` | F1, the statement. Must not elaborate, and only in `noEntry`: on the branch `extracted_constants` reads `False` on every entry of `b()B`, so `Sem.tv` holds for a model returning 7 (JVM: −100) | elaborates: fails |
| `lean/ReviewM12T3/F2NodeScope.lean` | F2. A node of an unsupported tree (`n.N` under `n.R`, whose `n.X` has a `float`) is no supported node, so `n.H {final N n}` is no value class (note section 5; ownership 3.1, "Nodes"). Controls: `n.V`, `n.V2`, `n.H2` value, `n.X` not | fails (2) |
| `lean/ReviewM12T3/F3Decide.lean` | F3. `decide` closes `sigOk` (a static method, a constructor), a `const`'s value, `isInstance` at a call's entry, a `switch` key, `methodClass`, `valueClass`. Controls: the same facts by `#guard`. Since M12-T7a (item 2: the words equal `Sem.expectedWords`, `docs/promise/assumptions.md` section 4's list) the two `sigOk` facts carry each method's complete words (`clinit_ok`, `no_stack_overflow`, `no_oom`; before, an empty list, which is no method's), and beside each the same call is refused, by `#guard` and by `decide`, on the empty list, on each list one always-listed word short, and on a list one word over (`extracted_constants`; `nonnull(this)`, `unshared(this)` for the constructor's receiver) | fails (8) |
| `tools/Drive.java` | F1's JVM witness: prints `true -100 -30000 65000 123456789 -130000` | passes |
| `tools/n/M.java`, `expected/F2-classes.json` | F2's witness: the checker REJECTS `tagN`, `getH`, `idH` (UNSUPPORTED_TYPE) and ACCEPTS `tagN2`, `getH2`, `idH2`; the extracted records equal the expected file, which `F2NodeScope.lean` transcribes | passes |
| `lean/ReviewM12T3/R2Trees.lean` | Round 2, F2's repair. Four tree shapes read on the root's tree: a sibling variant holding the node (`c.XA {final NA n}`: a cycle through a node and its tree, open), an owned sibling (`c.XB {int[] a}`: `NB` supported, `HB` value, `OB` owned), a field on the root (`c.RC {final int k}`: every node and `VC` open), a root two levels up (`c.ND2`). Variants keep their types; `valueClass` by `decide` | passes |
| `lean/ReviewM12T3/R2Word.lean` | Round 2, F1's and F3's repairs. `F1Vacuous`'s term: the first conjunct by `decide`, `extracted_constants` proved `True` on the JVM's entry; the six carriers' range ends; `Sem.decimal` and `Sem.className` on boundary strings (`-0`, `+1`, `01`, `1_000`, non-ASCII digits; empty and digit-led segments, `u.Hö`) | passes |
| `tools/c/M.java`, `expected/R2-classes.json` | R2Trees' classes: the checker REJECTS `tagNA`, `getHA`, `tagNC`, `getHC`, `tagND`, `getHD` (UNSUPPORTED_TYPE) and ACCEPTS `xVA`, `tagNB`, `getHB`, `idHB`, `getOB`; the extracted records equal the expected file | passes |

`reads`: `lean`, `scripts/lake.sh`, the CLI and the one Java fixture.
