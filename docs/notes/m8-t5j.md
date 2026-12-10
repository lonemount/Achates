# M8-T5j: recomputing tagged statements and witnesses

Builder-trusted, 2026-10-26–27, lane T (cores 0,2,4,6), base
`122b00f3c` (`Merge M8-T5h`). Implements the M8-T5j entry and
`docs/promise/proof-templates.md` sections 1, 2 and 5 from branch `M8-T5`
at `32ad3a4be01660137ff3deb4e90e36238bbeb094`: decision "M8-T5b",
round 5, item 42, binding design steps 7 and 8 and "The check".
No schema byte or fingerprint changes.

## Implementation, by task item

1. `Templates.Instance` records the kind, fingerprint, resolved model,
   written binder names and checked type expressions, precondition, optional
   spec/post/function, and loop witness inputs. `Templates.Witness` records
   the resolved theorem name and inputs. Both parametric attributes store
   these records. `templateOf?`, `modelOf?` and `witnessOf?` retain their
   signatures and values through projections. The source attribute syntax
   remains available, with default hole data; the suite's scan refuses
   that spelling. The commands set the complete records directly.

2. `AchatesProof.Templates.verify (decl : Name) : TermElabM Unit` reads the
   records. `checkedType` validates the kind/fingerprint and exact hole set,
   model provenance and signature, binder count/names/exact types, closed
   typed independent holes and loop inputs, and the consumer constant's
   module. It rebuilds the schema type through `schemaType`, the common
   schema-byte substitution, parse and elaboration function. `verifyStatement`
   compares with `Expr.equal`, printing the template, expected type and actual
   type on failure. For imported statements, the model module prefix comes
   from the declaration's module, rather than the checker's main module.
   Witness verification also verifies its target statement, checks every
   input through `checkHole`, compares loop inputs with `isDefEq`, and uses
   `Kernel.isDefEq` for the actual witness type against the recorded
   precondition applied to the inputs. Missing and simultaneous tags fail.

3. The command's syntax elaboration uses the same `modelSignature`, binder
   checks, `checkFn` and `checkHole` as recomputation. `elabHole` retains the
   coercion check and then calls `checkHole`; `checkedType` produces the
   statement type before proof elaboration. After declaration and `setParam`,
   both commands call `verify`. The witness still reads the precondition
   from the theorem's type, checks its syntax round trip with the kernel,
   and runs `decide` before declaring its fresh named theorem.

4. `TemplatesTest` directly attaches records with `setParam`, then calls
   `verify` under `#guard_msgs`. The four required plants fail: an unrelated
   `∀ (a b : JInt), True` theorem with otherwise valid funCorrect data;
   a precondition reaching the model; a binder with the wrong domain;
   and a witness whose type is not the precondition at its inputs. Further
   plants cover strict expression equality (renamed binders), fingerprint,
   hole set, duplicate/reserved binder names, a wrongly typed/open hole,
   loop witness disagreement, and a witness input reaching the model.
   Every existing zero-, one- and two-parameter instance is reverified, in
   addition to the verification each command performs. A quoted keyword
   binder also builds and rechecks. No verdict fixture changes.

5. `python3 docs/notes/m8-t5j/snapshot.py` constructs
   `build/m8-t5j-snapshot`, without a worktree or branch. It reads each prover
   branch's file list with `git ls-tree -r --name-only`, and every file's
   bytes with `git show <revision>:<path>`. It copies only the expected
   IR/manifest files named by the models' SOURCE records. Main's command
   builds first, then this branch's library replaces it and rebuilds the
   unchanged prover sources. The twelve `#check` outputs must compare byte
   for byte. A separate importing module explicitly calls `verify` on all
   twelve statements and twelve witnesses, testing serialized attribute
   expressions and declaration-module provenance. `make proofs` regenerates
   the models and audits the axioms; the statement check uses the branch's
   draft as `--doc`. Raw logs remain under `build/`.

## What is recomputed, and what remains a syntax check

Every rule about a recorded expression or its environment is recomputed:
model module/prefix/signature; binder arity, names and expression-equal types;
exact holes; closedness, inferred type against the expected type by defeq,
transitive model reach (including recorded implementation-block roots and
Lean's matcher exception); constant/module requirement on the consumer;
loop witness count; schema type; witness inputs, loop equality and kernel
precondition equality. The schema and placeholder tables are shared, not
copied into a second checker.

The command alone checks the model's written `_root_` spelling, whether
elaboration inserted a coercion (the info-tree trace), and which holes the
prover wrote. A closed expression records the resolved constant and the
explicit term after elaboration; it cannot recover those source choices.
The record's exact hole shape and all resulting term properties are checked
again. The source scan and the external listing's calls to `verify` are
M8-T5k's work; M8-T5j leaves their scripts unchanged.

## Inspected APIs and details beyond the design

Sources are the pinned Lean v4.34.1 installation's `src/lean/`:

- `Lean/Attributes.lean`, `ParametricAttribute.getParam?` and `setParam`
  (lines 305–333): the extension stores its parameter across imports;
  the setter refuses imported declarations and a second tag of its kind.
  Guarding a `run_cmd` error does not undo a successful setter inside it.
  The forged-record tests therefore save and restore their environment
  in `finally`; the tests assert that no forged tag remains.
- `Lean/Expr.lean`, lines 802–823: `BEq Expr` uses `Expr.eqv`, which ignores
  binder names and annotations; `Expr.equal` includes them. The new
  statement comparison and shared binder-type comparison use the latter.
  The renamed-binder plant distinguishes it from both alpha equivalence
  and kernel defeq.
- `Lean/Environment.lean`, lines 2786–2799: `Kernel.isDefEq` takes an
  environment and local context, returns `Except ... Bool`, and accepts no
  metavariables. Witness inputs are closed before its call, as in the
  existing precondition round-trip check.
- `Init/Data/ToString/Name.lean`, lines 88–124: `Name.toString` does not
  escape parser keywords by default and some names do not round-trip.
  Recorded names replace source spellings now. `nameText` quotes tokens
  too, parses the result as an identifier and requires the original Name.
  Thus a keyword binder reconstructs correctly and an arbitrary record
  cannot introduce schema syntax through a malformed name. This is the
  additional encoding check needed when the schema builder takes Names
  rather than the original syntax.

## Acceptance evidence

Required cold root build before the claim: exit 0. Claim `dcac13033`:
explicit t0 7.2 s, hook t0 5.4 s, both passed. No M6-flake3 occurrence.
`env -C lean lake build AchatesProof`: exit 0 (64 jobs, including
TemplatesTest and the proof-support audit). The test module has the existing
unused-variable warning at line 637; no new warning.

| Checkout command | Exit | Wall s |
|---|---:|---:|
| `make proofs` | 0 | 26.64 |
| `bash scripts/check-proof-statements.sh --self-test` | 0 | 10.97 |
| `bash scripts/check-proof-statements.sh --doc build/proof-templates.md` | 0 | 0.77 |
| `bash tests/fixtures/review/M8-T1b/run.sh` | 0 | 5.98 |
| `bash tests/fixtures/review/M8-T5i/run.sh` | 0 | 2.51 |
| `bash scripts/exec-keywords.sh` | 0 | 0.06 |

Checkout audit: 1,405 declarations, 788 use standard axioms; native
certificate dependencies listed separately, audit ok. The suite is still
empty in the checkout, so the three prover branches are tested by the snapshot.

Snapshot revisions (also written to its `build/m8-t5j/revisions.json`):

- M8-T3a: `9d034924e2aa27c42c7060fa11442cb1ad0b16d6`.
- M8-T3b: `132a3b71ee58fefa2b816ed46a0d8db642d8441d`.
- M8-T3c: `c8f261e6e0f015c04062986ab9e5f57be85f9889`.
- M8-T5 draft: `32ad3a4be01660137ff3deb4e90e36238bbeb094`.

| Snapshot command | Exit | Wall s |
|---|---:|---:|
| base library and suite build | 0 | 7.17 |
| baseline listing | 0 | 3.47 |
| baseline twelve `#check` results | 0 | 0.45 |
| new library and suite build | 0 | 6.16 |
| new twelve `#check` results (identical bytes) | 0 | 0.47 |
| `verify` on twelve imported statements and twelve witnesses | 0 | 2.02 |
| `make proofs` | 0 | 31.86 |
| statement check with snapshot's draft `--doc` | 0 | 4.40 |
| keyword check | 0 | 0.07 |

Snapshot statement check: `ok (12 statements, 12 witnesses, 4 templates in
the doc)`. Audit: 1,614 declarations, 965 use standard axioms, native
certificate dependencies listed separately, audit ok. No prover statement,
proof or witness is refused; no session 5 opens. The importing verifier was
also rerun after correcting only its success-message interpolation; it
prints `reverified 12 imported statements and 12 imported witnesses`.

The gate is recorded after the implementation commit in
`docs/notes/m8-t5j/gate.md`. Raw logs and listings remain under `build/`.

Implementation commit `ebd4f0379`: explicit t0 passed (8.2 s), hook t0
passed (5.6 s). The single foreground gate then finished over budget only:
every step ok, no set over its cap, nothing ended by the limit. Wall
1,380.4 s; judged 5,120.8 CPU s of a 2,400 s share. This counts under the
repository rule and is not rerun. Full table and raw-log checksum:
`docs/notes/m8-t5j/gate.md`.

Before the final status/review commit, explicit `make t0` passed: 5.6 s
wall, 6.8 judged CPU s of a 240 s share.
