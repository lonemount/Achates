# The fixpoint check on a generated package (M2-T3a)

What was inspected in Lean v4.34.1 before the check learned to scan an imported module and to read the shape of a definition, and the recipe that M2-T3c's build step follows. Decision: "M2-T3a" in `docs/decisions.md` (items 5 to 9). The check itself: `lean/AchatesProof/FixpointCheck.lean`; the user-facing summary: `docs/naming.md`, "The check on a generated package".

## The recipe, as it was run

A scratch Lake package shaped like a generated one (the five modules of `docs/naming.md`, `Types`, `Consts`, `Funs`, `Bridge`, `Main`, as `achates lean` wrote them for a fixture; `[[require]] name = "Achates" path = "<lean/>"`), with the loops below appended to its `Funs.lean`, and a `Check.lean` beside it. (The first version of this note ran a package cut down to three modules and scanned `Funs` alone; the review of M2-T3a, round 1, showed what that leaves out, see "Strays and the modules to name".)

```lean
-- Funs.lean, after the header the emitter writes (what it will write for a loop, a method that calls it, and a mutual pair)
def p.A.sum.loop0 (n : _root_.JInt) (i : _root_.JInt) (acc : _root_.JInt) : _root_.JResult (_root_.JInt × _root_.JInt) :=
  if _root_.Java.icmplt i n then
    p.A.sum.loop0 n (_root_.Java.iadd i 1#32) (_root_.Java.iadd acc i)
  else
    .ok (acc, i)
partial_fixpoint

def p.A.sum (n : _root_.JInt) : _root_.JResult _root_.JInt := do
  let (acc, _) ← p.A.sum.loop0 n 0#32 0#32
  .ok acc

mutual
def p.A.isEven (n : _root_.JInt) : _root_.JResult _root_.JInt :=
  if _root_.Java.icmpeq n 0#32 then .ok 1#32 else p.A.isOdd (_root_.Java.isub n 1#32)
partial_fixpoint
def p.A.isOdd (n : _root_.JInt) : _root_.JResult _root_.JInt :=
  if _root_.Java.icmpeq n 0#32 then .ok 0#32 else p.A.isEven (_root_.Java.isub n 1#32)
partial_fixpoint
end
```

```lean
-- Check.lean
import Main
import AchatesProof.FixpointCheck

#assert_all_jresult_fixpoints_in Types Consts Funs Bridge Main
```

```
lake build                         # in the package: builds Types, Consts, Funs; no warning
lake env lean Check.lean           # after `lake build AchatesProof` in lean/ (the build of generated code does that first)
```

| Package | `lake build` | `lake env lean Check.lean` |
|---|---|---|
| the one above | no warning | `jresult fixpoints checked: 2 in Types, Consts, Funs, Bridge, Main; partial_fixpoint functions: 3`, exit 0 (`Bridge` and `Main` hold no opaque constant) |
| plus `def p.A.Res := _root_.JResult _root_.JInt` and a loop `p.A.bad : p.A.Res` in `Funs` (D2's trap) | **no warning, build succeeds** | `Check.lean:4:0: error: p.A.bad: the bottom is Classical.ofNonempty, not div (declare the result type as JResult _)`, exit 1 |
| plus `partial def p.A.spin … := p.A.spin …` in `Funs` | no warning, build succeeds | `Check.lean:4:0: error: p.A.spin: an opaque constant (`partial def` makes one): its value is hidden, so no bottom was checked`, exit 1 |
| plus, in `Consts`, the trap loop `p.A.helper.loop0 : Res`, and in `Funs` a method `p.A.m i := p.A.helper.loop0 i` | no warning, build succeeds | with `Funs` only named (`#assert_all_jresult_fixpoints_in Funs`): `jresult fixpoints checked: 2 in Funs; partial_fixpoint functions: 3`, **exit 0**. With the five names: `error: p.A.helper.loop0: the bottom is Classical.ofNonempty, not div (…)`, exit 1 |
| plus a `mutual` pair `u1 i := u2 i`, `u2 i := u2 (i + 1)` in `Funs`, both with `partial_fixpoint` | **`warning: Funs.lean:43:0: unused `partial_fixpoint`, function is not recursive`** (the build step rejects any warning) | `checked: 3 …; partial_fixpoint functions: 4`, exit 0, for 5 `partial_fixpoint` lines in `Funs.lean` |

So `lake build` alone cannot tell the trap from a correct package, and the check module can. Notes for the build step:

- **`lake env lean Check.lean` needs the oleans of `AchatesProof.FixpointCheck`**, i.e. `lake build AchatesProof` (or `AchatesProof.FixpointCheck`) in `lean/` first. The gate already builds `AchatesProof`. The check module can also be a `[[lean_lib]]` of the package, which `lake build` then builds with the dependency's modules as needed; the first form was the one run.
- **`F`, the number of functions**, is what the build step compares with the text: `grep -c '^partial_fixpoint' Funs.lean` is 3 here, and `F` is 3. A line gives *at most* one function (the last row of the table: Lean drops the keyword on `u1`, which is in a `mutual` block but not in its cycle, and says so), so `F` is below the count only in a build that printed the warning, and the build step rejects that build before it compares anything. `F` above the count is a defect of the scan. `D`, the number of definitions checked, is 2 (the loop and the packed `p.A.isEven.mutual`); the compared number is `F`. The emitter must write `partial_fixpoint` at the start of its own line (as the scratch `Funs.lean` does) for the grep to count, or the build step can count `Funs.lean`'s fixpoint definitions another way, but not by reading `D`.
- **Name every module of the package.** Not only `Funs`: see "Strays and the modules to name".
- **A module name that is not imported is an error** (`the module X is not imported by this file`), so a typo cannot scan nothing. A module with no loop prints `checked: 0 … functions: 0`: a package whose text has loops and whose scan says 0 is a failure to be raised by the comparison above, not by the check.
- **The messages are in `FixpointNegative.lean` and `FixpointScan.lean`** (`#guard_msgs`), so a reworded message is a build failure of `AchatesProof`, not a silent change to a log that a script parses. A script should parse the first word of an error line's text (`error:`) and the exit code, not the wording.

## What `partial_fixpoint` makes (Lean v4.34.1, `#print`)

| Source | Value of the definition (after its lambdas) | `shapeOf` |
|---|---|---|
| a loop or recursive method (also with a fixed prefix of parameters, an `abbrev` result, a function-typed result written as a result type) | `Lean.Order.fix inst functional proof`, four arguments | `root` |
| a `mutual` block | the first function's packed `<first>.mutual` is `Lean.Order.fix …` (type `A ×' B …`); each function is `<first>.mutual.1`, `.2`, `.2.1`, … as `Expr.proj`, applied to the fixed parameters: `isEven.mutual.1`, `fun k => (m1.mutual k).2.1` | the block: `root`; each function: `member <first>.mutual` |
| a function-typed result written as a lambda, `def f (i) : JInt → JResult JInt := fun j => f (…) j` | `fun i a => f.mutual a i`: a packed `f.mutual` is made even though `f` is alone, and the arguments are reordered | `f.mutual`: `root`; `f`: `member f.mutual` |

The last row is a shape the first version of the rule did not know: the reviewer's `tests/fixtures/review/M1-T3/BottomSmuggle.lean` (`spinFun`) failed on it, and `Fixpoint.lean` has `spinFun` now so that the rule is pinned by this library's own build. The rule is: under the leading lambdas, `Lean.Order.fix` applied to arguments, or a projection chain over a constant applied to bound variables only, where the constant is named `<x>.mutual` and its own value is `Lean.Order.fix …`.

- **A hand-written `.1` is not an `Expr.proj`.** `isEven.mutual.1 x` in source elaborates to `PProd.fst α β isEven.mutual x`, an application of `PProd.fst` with the types as arguments. `aliasHead?` does not read it (arguments that are not bound variables), so such a definition is `other`: fail-closed, and what `Fixpoint.lean`'s `hand` pins (with `spinFun.mutual` applied to a computed argument, since the `PProd.fst` form never reaches the rule that checks the arguments).
- **Only the name `.mutual` is followed.** `fixpointValues` follows the references named `*.mutual` (M1-T3), and the instance check of a member relies on it: if the block had another name the member would not be seen to contain a `fix` at all. `shapeOf` requires the same name, so the two agree; it also keeps `def f n := g n` (a method that passes its parameters to a recursive method `g`) from being counted as a `partial_fixpoint` function.
- **`wrapped`, the case that the root shape rejects.** A plain `def` whose value is a `match` on `Lean.Order.fix` under our own instance, mapping `div` to `ok 0`. Every `fix` in it is ours, so the instance check accepts it, and `FixpointNegative.wrapped_ok` proves it returns `ok 0` for every input. Its value is a matcher application, so it is neither `root` nor `member`. The reviewer's `outer` (a real `partial_fixpoint` whose body contains a hand-assembled `fix` under our instance) is `root` and stays accepted.

## Strays and the modules to name (review of M2-T3a, round 1)

Two ways a loop could stay out of a scan, and what was done about each (decision "M2-T3a", item 9).

**A member whose block the scan did not read.** `partial_fixpoint` packs a `mutual` block (and a function-typed result written as a lambda, even alone) into `<first>.mutual`, and writes each function as an application of it to its own variables: `def spin (i j) := badFun.mutual j i`. That value has no `Lean.Order.fix`, so `scanConstants` did not put it in `checked`, but `shapeOf` calls it a `member` and the scan counted it as a `partial_fixpoint` function. When the block is in another module of the package (`Consts`), the scan of `Funs` counted one function it had never checked, and accepted it with `spin i j = ok 0` provable: `tests/fixtures/review/M2-T3a/lean/ReviewM2T3a/CheckFunsOnly.lean`. A scan now runs `problem` on each **stray**, a member whose block is not among the scanned constants; `problem` follows the reference to the `.mutual` constant wherever it is (`fixpointValues` reads the environment, not the module), and rejects it with the message of the block's instance, under the member's name. A member whose block is scanned is not run again: the block's message covers it (the messages of M1-T3 are unchanged, `FixpointNegative.lean`). The printed `checked` includes the strays. Pinned by `AchatesProof/FixpointStrayBlock.lean` (a bad block), `FixpointStrayBad.lean` (a member of it, `strayBad_ok : strayBad i j = .ok 0#32`), `FixpointStray.lean` (a member of `Fixpoint.spinFun.mutual`, which passes), all three scanned in `FixpointScan.lean`, and the current-module scan in `FixpointStrayBad.lean` and `FixpointStray.lean`. With this change a counted function is a checked one: a root is `checked`, a member is `checked` through its block or a stray.

**A plain definition that calls a loop of another module.** `def p.A.m i := p.A.helper.loop0 i` has no `Lean.Order.fix`, is not a member, is not counted and is not checked; the loop is in `Consts`. Nothing in a scan of `Funs` can see it, so the answer is the recipe: the check names every module of the package. The scratch package of the table above shows both: `_in Funs` exits 0, the five names exit 1. *Considered and not done:* have the scan reject a scanned module that imports a package module that is not scanned. Every scanned module also imports `Init`, `Lean`/`Std` or `AchatesExec`, which would be exempt, and this library's own scans (`FixpointScan.lean` reads `AchatesProof.Fixpoint`, which imports `AchatesProof.Result`) would need `AchatesProof` exempt too; the rule would be a list of names in the check, where the list of modules is the build step's own. M2-T3c writes the list from the five files.

## Opaque constants

A `partial def f … := f …` elaborates to an `opaque` constant `f` (implemented by `f._unsafe_rec`, an `unsafe` definition that is not the model). It has no value: nothing about it can be proved, and nothing says what it does at the bottom. The keyword scan of generated code (`scripts/build-generated.sh`) rejects `unsafe` as a substring of the text, and `partial` is not one of its four words, so a loop could be written as `partial def` and pass the build and the instance check (no `Lean.Order.fix` is in it). Both scans reject every `opaque` constant of the scanned module: a generated package has none. `opaque` declarations are rejected for the same reason (`FixpointNegative.someOpaque`).

## Mutants

Thirteen one-line mutants of the new code in `FixpointCheck.lean`, each built alone in a scratch copy with `lake build AchatesProof`, "killed" meaning the build fails:

| Mutant | Killed by |
|---|---|
| the root-shape rule dropped from `problem` | `FixpointNegative.lean` (`wrapped`) |
| `shapeOf` always `root` | `FixpointNegative.lean` |
| `shapeOf` without stripping the leading lambdas | `Fixpoint.lean` (every loop with a parameter) |
| `member` without the test that the block's value is a `fix` | `FixpointScan.lean` (`fake`) — **first survived**, killed once `fake` was added |
| `member` for any block name | `FixpointScan.lean` (`passes`) |
| `aliasHead?` accepting any arguments | `FixpointScan.lean` (`hand`) — **first survived** (the first `hand` was a `PProd.fst`), killed with `spinFun.mutual (Java.iadd i 1#32) i` |
| opaque constants ignored | `FixpointNegative.lean`, `FixpointScan.lean` |
| `functions` counting the packed definitions too | `FixpointScan.lean` |
| `functions` without the members | `FixpointScan.lean` |
| `_in` keeping the last module only | `FixpointScan.lean` (two modules) |
| `_in` skipping a module that is not imported | `FixpointScan.lean` |
| the scan not calling `problem` | `FixpointNegative.lean` |
| the instance test of `problem` always passing (`badInstance` replaced by `none`) | `FixpointNegative.lean` (the pinned messages). A first version of this mutant, `if false then`, left `bad` unbound and was "killed" by a compile error of `FixpointCheck.lean` itself; it was redone as a mutant that compiles |

Four more, for the strays, each built alone with `lake build AchatesProof`:

| Mutant | Killed by |
|---|---|
| the scan does not run `problem` on the strays | `FixpointStrayBad.lean` (its in-module scan), `FixpointScan.lean` |
| every member is a stray (no test of the block) | `Fixpoint.lean`, `FixpointNegative.lean`, `FixpointStrayBlock.lean` (the block's message and the member's, twice) |
| the count `checked` without the strays | `FixpointStray.lean`, `FixpointScan.lean` |
| a member is a stray when its block is not among the *member blocks* (instead of the scanned definitions) | `FixpointStrayBad.lean`, `FixpointStray.lean` |

A fifth, "the scanned set is the roots instead of the checked definitions", survives, and is equivalent: a block is a root and mentions `Lean.Order.fix`, so a block is in one set exactly when it is in the other (the two sets differ in definitions like `wrapped`, which no member applies).

## Not done

- The comparison of `F` with the text, the list of the package's modules for the check, the planted package for the trap and the hand-written package whose bottom is not `div`, and the memoization of the check: M2-T3c (`scripts/build-generated.sh` is not a trusted builder's file).
- A stricter rule on the result type (`JResult _` up to reducible unfolding): the M1-T3 review's other open point is unchanged. A function-typed result and a `×'` pair of results pass the instance check and reach `div` pointwise; the emitter writes `JResult (…)` only.
- `Lean.Order.fix` under `let`, `have` or `fun` inside the value of a *member* is not reachable: a member is an application of a block to bound variables.
