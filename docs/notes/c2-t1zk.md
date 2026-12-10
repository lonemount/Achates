# C2-T1zk — the words audit's preflight walk on guava's whole document

Architect, 2026-11-24, branch `C2-T1zk` from `7ab6b2af2` (`Merge C2-T1zj`); lane S1 (cores 12 to 15), this container 16 GB. Decision "C2-T1zk" (`docs/decisions.md`) rests on these readings. C2-T1zi was read at `4b4c7d1ba` (branch `C2-T1zi`, not merged); its files under its worktree were read only, and the four model `.olean` files used here were copied into this worktree's `build/zk/`. Nothing was built but the two probe programs below, run by the toolchain's `lean --run`; no listing, model, gate or timed run.

## 1. The inputs

Two models C2-T1zi built, by their four modules' `.olean` files (each copied from the package's build directory, `lib/lean`):

| Model | `Types` | `Consts` | `Funs` | `Ir` |
|---|---|---|---|---|
| guava 32.1.2, whole document (C2-T1zi's note, "Guava's whole-document inventory": IR `3f4e7ebb…`, `Ir.lean` `1a909923…`) | `b237d07e…` | `d7779c72…` | `88d3fa52…` | `a55e39c2…` (142,412,128 bytes) |
| the five-program unit `ecj/c0000` of seed 20261116 (IR `6dd4d824…`) | `321130fb…` | `67ed3d6c…` | `6d03fae2…` | `6953514b…` (11,420,864 bytes) |

The checkout library is this worktree's (lean/'s build directory, `lib/lean`, built by `make t0`); its `AchatesExec` `.olean` files equal C2-T1zi's by SHA-256, and `lean/` is unchanged between `7ba1117a6` (C2-T1zi's base) and `7ab6b2af2`.

## 2. The probes

`docs/notes/c2-t1zk/walks.lean` imports the four input modules with `loadExts := false`, as the listing's inert environment does, and runs:

- **main**: `tvCompiledApart?` as the script has it on `main` and on C2-T1zi's branch: one unit of fuel on every pop, names already seen included;
- **repaired**: decision "C2-T1zk"'s form: the same stack and the same inspection, one unit of fuel on each first inspection of a name; a pop of a name already seen costs nothing; the refusal fires when a name not yet inspected is popped with the fuel spent.

Both start from the script's fuel, the environment's constant count plus one. The probe also counts the input constants the closure reaches by kind, and how many times each occurs in the reached definitions' values, walked as a tree (as the words audit's term walk, `closeInputTerm` on `main`, `closeWordsTerm` on the branch, closes them). `docs/notes/c2-t1zk/binders.lean` lists the binders in the values of module `Ir`'s definitions by kind and type head, and their deepest nesting.

```sh
# <toolchain-bin>: the pinned toolchain's bin (lean/lean-toolchain); <library>: lean/'s build directory's lib/lean
for d in guava unit; do
  env -i PATH="<toolchain-bin>:/usr/bin:/bin" LEAN_PATH="$PWD/build/zk/$d/olean:<library>" \
    taskset -c 12-15 lean --run docs/notes/c2-t1zk/walks.lean Ir.doc Types Consts Funs Ir
  env -i PATH="<toolchain-bin>:/usr/bin:/bin" LEAN_PATH="$PWD/build/zk/$d/olean:<library>" \
    taskset -c 12-15 lean --run docs/notes/c2-t1zk/binders.lean Ir
done
```

Each exits 0, about 7 s for guava. The outputs, whole:

guava:
```text
environment constants: 117692 (fuel 117693); of the input modules 19070, of the others 98622
main: refused: Sem.Ir.Reason.mk closure walk exhausted before every term was inspected; pops 117693, first inspections 10975, pushes 117895, fuel left 0
repaired: none (the closure passes); pops 171471, first inspections 15702, pushes 171470, fuel left 101991
input constants reached, by kind: #[(definition, 15622)]
input constants by occurrences in the closed values (occurrences, constants): #[(1, 15621)]
binder nodes in the input values reached: 4594
Ir definitions whose value holds a binder: 128; deepest binder nesting: 6
binders by kind and name: #[(let : List _, 4657)]
```

the five-program unit:
```text
environment constants: 100325 (fuel 100326); of the input modules 1703, of the others 98622
main: none (the closure passes); pops 9068, first inspections 422, pushes 9067, fuel left 91258
repaired: none (the closure passes); pops 9068, first inspections 422, pushes 9067, fuel left 99904
input constants reached, by kind: #[(definition, 344)]
input constants by occurrences in the closed values (occurrences, constants): #[(1, 343)]
binder nodes in the input values reached: 70
Ir definitions whose value holds a binder: 3; deepest binder nesting: 6
binders by kind and name: #[(let : List _, 133)]
```

(The binder counts differ in scope: 4,594 and 70 in the values `Ir.doc`'s closure reaches; 4,657 and 133 in every definition of module `Ir`, `Ir.entries` among them.)

What they show:

- **The stop is the fuel's accounting.** guava's closure needs 15,702 first inspections and 171,470 pushes (171,471 pops). The fuel, 117,693, counts the environment's constants, the most first inspections a walk can make. Charged per pop, it runs out after 10,975 inspections, with names left on the stack: the refusal C2-T1zi recorded, the same constant (`Sem.Ir.Reason.mk`) as its stderr names. Charged per first inspection, the walk ends with every name inspected, no refusal, and 101,991 units left.
- **Where main's walk ends without exhausting, both forms give the same result**: same stack, same pops, same inspections (the unit: 9,068 pops, 422 inspections, `none` in both). Only the fuel left differs.
- **Every reached input constant is a definition**, so no other refusal of the preflight (`is no definition`, the attributes, native reduction) is reached on guava once the fuel is repaired.
- **Each reached definition occurs once** in the values (15,621 of 15,622 on guava, 343 of 344 on the unit; the root none). So the term walk closes each definition once on these documents. By the writer's construction (`frontend/ir/src/main/java/achates/ir/IrLeanWriter.java`) this holds for every document: each method is named by its index from one part, each constant node from its constant's list, each constant and part from one parent list. On guava's `Ir.lean` source, 15,621 of its 15,624 `def`s are named exactly once and three (`doc`, `sha256`, `entries`) never.
- **The binders** are `let`s of type `List _`, at most 6 deep, the same on the unit and on guava.

## 3. The pinned Lean, read (v4.34.1 sources, `src/lean/Lean/`)

- `CoreM.lean:441`: `CoreM.toIO` begins the heartbeat count when it is called (`initHeartbeats := IO.getNumHeartbeats`); `MetaM.toIO` runs through it (`Meta/Basic.lean:648`). The words audit makes one `toIO` per document (`wordsAudit`), so a check of the count that is not inside a unit's `withCurrHeartbeats` reads the work done since the document's start. On the branch, only `compileWordsUnit` begins a count of its own.
- `Meta/Basic.lean:1818-1830, 1938-1944`: `Meta.withLocalDecl` and `Meta.withLetDecl` call `isClass?` on the new local's type. `isClassQuick?` (1383-1413) answers at once for a type headed by an inductive (`List`). For a type headed by a definition, a `let` or a projection it answers "unknown", and `isClassExpensive?` reduces the type with `whnf` (1553-1555), whose `checkSystem "whnf"` (`Meta/WHNF.lean:1084`) checks the count.
- `CoreM.lean:796`: `tryCatch` in `CoreM` rethrows runtime exceptions (`maxHeartbeats`, `maxRecDepth`), so `isClass?`'s own `try … catch` (1575-1576) does not absorb them.
- `Meta/Basic.lean:1843-1846`: `withLocalDeclNoLocalInstanceUpdate` adds the local to the context without `isClass?`. There is no `let` form of it; a `let` local is added the same way with `LocalContext.mkLetDecl`, as `withLetDeclImp` does before `withNewFVar`.
- `Util/CollectAxioms.lean:37-75`: `collect` caches every constant in `seen` and has no fuel.

## 4. The walks and budgets of `scripts/check_statements.lean` (at `4b4c7d1ba`, by `grep -n 'fuel\|budget\|while\|partial def\|fold\|toIO\|Heartbeats'`)

| Walk or budget | What it counts | Against | Reading |
|---|---|---|---|
| `tvCompiledApart?` (`wordsAuditPreflight`) | every pop, repeats included | the constants plus one, the most first inspections | **the stop**: a count of pushes (edges) against a count of names |
| `inputNativeReduction?` | one fold over the constants; each type, value and recursor rule once | no budget | counts each constant once |
| `listingDeclarations`, `inputDeclarationChecks`, `inertInputPreflight`, `checkProgramImports` | one pass over the constants, the named declarations, the modules and their extensions | no budget | counts each once |
| `typeForm` | one declaration's type, for its record | no budget | one term |
| `spendWordsNodes` (branch) | a unit's expression nodes, repeats counted | U = 192 and the piece bound 48, both counted the same way | the count and the bound are the same measure, and a unit holds its own piece only: the cut keeps pieces of at most 48 nodes, at most three children a node, references closed over the binders in scope (at most 6 `let`s, the same on the unit and on guava) |
| `closeWordsTerm` (branch), `closeInputTerm` (`main`) | every occurrence of an input definition | no budget | each definition occurs once in the writer's output (section 2) |
| Lean's heartbeat count in the words audit | the work since the count began | Lean's default maximum, per declaration | each unit's compilation counts from its own start (`withCurrHeartbeats`); between units the count began at the document's start (section 3), and only the binder steps' `isClass?` could read it: today, on writer output, never (`List _` types) |
| Lean's recursion depth | the current nesting at each `withIncRecDepth` | the context's 1000 | a depth, not a sum: inside a unit by the unit's size |
| `Meta.isProp`, `verifyTagged`, `collectAxioms` (the records) | one declaration each, each its own `toIO` | Lean's default maximum, per call | counts from each call's start; `collect` caches by name |
| `Sem.expectedWords`, `Sem.method` (trusted, `lean/AchatesExec/Sem/Words.lean`) | the word search's queue | `wordsClosureFuel` | decision "C2-T1zj", item 1: the queue's entries are fewer than the fuel for every document |

The same fuel form (`env.constants.fold (init := 1)`) occurs nowhere else under `scripts/*.lean` or `lean/AchatesProof/TvCheck/`. The validation check's `axiomClosure` keeps a visited set and has no fuel, and its `typeHead` has a fuel of 64 for each type head.
