# The emitter for control flow (M2-T3b): what was learned by running Lean

Written while building `frontend/emit` for loops, switches, calls and recursion against Lean v4.34.1 (D0), JDK Temurin 21.0.12.1+1. Everything here was run, not recalled; the scratch files are in the text. The design is in `docs/naming.md` ("Control flow") and decision "M2-T3b" in `docs/decisions.md`; this file keeps the evidence, and what `partial_fixpoint` costs at scale, which is M2-S3's input for D2.

## Compiled code keeps the tail calls

- A loop function that calls itself in tail position runs 10,000,000 iterations with `ulimit -s 256` (256 KB of stack): 4.2 s for `for (i < n) { if (i % 3 != 0) s += i; }`, about 420 ns an iteration, as D2 measured. The loop body had a local join point (`let jp1 : JInt → JResult JInt := fun s => ...`) that held the recursive call: Lean compiles a local function that is only tail-called into a join point of the C function, not into a closure.
- A mutual block of two functions that call each other in tail position (`ev`/`od`, 10,000,000 deep, same stack) runs too: the C compiler turns the sibling calls into jumps. A generated package therefore may put the code after a branch in a function of its own without a stack that grows with the iterations. (This rests on the C compiler's tail-call optimization for calls between different functions; Lean itself only promises it for a function that calls itself. The deep test runs a 5,000,000-iteration loop whose body ends in a call of another function of the block, so a change of C compiler or flags shows.)

## What Lean's proof of monotonicity does with the shapes an emitter writes

`partial_fixpoint` proves that the function is monotone in its recursive calls (`Lean/Elab/Tactic/Monotonicity.lean`, run by `solveMono`), then the kernel checks the proof. The two steps decide what the emitter may write.

1. **A `let` whose value holds a recursive call is replaced by its value at each use** ("We cannot float the let to the context, so just zeta-reduce", `solveMonoStep`). A `let` whose value holds none is floated and costs nothing. So a local join point (`let jp := fun x => <the rest of the loop body>` with the recursive call in it) is copied at every jump to it. Measured on a loop function with *k* diamonds in a row, each `if c then jp a else jp b` with the next diamond inside `jp`: *k* = 8 0.7 s, 10 1.9 s, 12 7.9 s (about ×4 for each two more); a plain `def` of the same body takes 0.5 s at *k* = 12. A block of random methods took more than 3 GB. **The emitter makes a join point of a function that is in a cycle a function of its own in the cycle's block** (`join<n>`, `LeanEmitter.liftJoins`): a call is not copied. A block of 64 such functions elaborates in 3.1 s (4: 0.4 s, 16: 0.6 s, 32: 1.1 s).
2. **A `match` inside a `partial_fixpoint` definition costs the kernel time and memory that grow with the nesting.** A function that matches on a value and, in one arm, matches again, with a `let` in an arm of the inner match and the recursive call in a sibling arm, ran past 3 GB ("(kernel) excessive memory consumption"); the same shapes as a chain of `if`s build in 0.4 s, and a chain of 128 tests in 1.2 s. **The emitter writes a `switch` as a chain of `Java.icmpeq` tests**, and the choice among the exits of a loop as a chain of tests on the tag.
3. **The kernel unfolds the first argument of a bind when it checks the proof, and unfolds a large constant one step at a time.** This is the cost that is left and the one that is not in the emitter's hands. Minimal examples (each is a recursive function whose body is `<step>; f p y`, a plain definition of the same body checks in 0.3 s):

   | step | result |
   |---|---|
   | `Java.checkDivisor (Java.iadd p 100#32)` | 0.4 s |
   | `Java.checkDivisor (Java.iadd p 10000#32)` | 0.9 s |
   | `Java.checkDivisor (Java.iadd p 65536#32)` | 4.4 s |
   | `Java.checkDivisor (Java.iadd p 1000000#32)` | "(kernel) excessive memory consumption" after 14 s |
   | `Java.checkDivisor (Java.iadd 1000000#32 p)` (constant first) | 0.4 s |
   | `Java.checkDivisor (Java.iand p 1000000#32)` | 0.4 s |
   | `Java.checkDivisor (Java.isub (-5#32) p)`, `Java.checkDivisor (Java.lshr (-5#64) p)`, `Java.idiv 7#32 (Java.iadd p (-1#32))` | fail |
   | `Java.checkDivisor (Java.isub 5#32 p)`, `Java.idiv 7#32 (Java.isub p 1#32)`, `Java.irem p 1000000007#32` | 0.4 s |
   | `let q := Java.iadd p 1000000#32` (no bind), the same inside the condition of an `if`, or as the argument of the recursive call | 0.4 s |

   The step branches on its argument (`Java.checkDivisor`, `Java.idiv` and the rest test the divisor against 0; a call of a function of the package that does), the argument is a sum or a difference of a variable and a constant that is large (or negative, which is large as a bit vector: `-1` is 4294967295), and the kernel reduces `Nat.add (toNat p) 1000000`, which is not a sum of two literals, by recursion on the second operand. The same step as the `bind` of a function that is not in a cycle is not checked this way (`partial_fixpoint` is what asks for the proof). The remedies that were tried and do not help: binding the divisor by `let` first (the kernel replaces a `let` variable by its value), binding it by `← pure` (it helps for `Java.idiv 7#32 (Java.iadd p 1000000#32)` and not when the divisor is a variable whose `let` value is large, or in a nested `if`), a `have`, a `def` that holds the expression (the kernel unfolds it), and a callee that does the division with its divisor bound by `← pure` (the kernel unfolds the callee and the bind with it: `call h2 var arg` fails). The only encoding that is free of it is the fuel fallback of D2: the same function with `fuel : Nat` and structural recursion elaborates in 0.8 s (`docs/decisions.md` D2; `loop3` of the random package below).

   **For M2-S3:** D2's `partial_fixpoint` holds for the programs of the examples (`m2-…`, eight documents) and for 150 random methods of the deep test whose constants are small; it fails to build (loudly, never as a wrong model) for a recursive function that divides or checks by an expression with a constant that is large or negative added to a variable. The rate on random documents with unrestricted constants is in "Numbers" below. If it matters for the programs of M3 and after, the fallback is a change of the emitter and the build of generated code (`Options` and one new parameter), not of the IR.

## Numbers (D2 at scale, for M2-S3)

`ScaleFlowTest` (deep tier; `build/reports/scale-flow.tsv`), run on 2026-10-02 at a load of 4 to 8 on 4 cores. Documents of nine random structured methods (`RandomFlow`: `if`, `switch`, `block`, `loop`, `break`/`continue`/`return` from any depth, calls between the methods, recursion by a depth that counts down, outlined blocks; every run ends), built by `lake build` in a scratch package (the figure is the whole build: Lean, the C compiler and the link):

| constants | mode | built | longest | all together |
|---|---|---|---|---|
| small and not negative (at most 1000) | `partial_fixpoint` | 24 of 24 | 8.3 s | 123.0 s |
| small and not negative | fuel | 24 of 24 | 7.6 s | 117.9 s |
| the whole range (`MIN`, `MAX`, `-1`, 2^32, …) | `partial_fixpoint` | 7 of 12 | 36.9 s | 151.5 s |
| the whole range | fuel | 12 of 12 | 8.8 s | 68.6 s |

The five documents of the third row that did not build are "(kernel) excessive memory consumption" or "deep recursion" (kernel, item 3 above), never a wrong model. A document of 54 methods whose methods call each other did not build with `partial_fixpoint` even with small constants (one loop, through the real bodies of its callees: the kernel evaluates the callees), and builds in fuel mode (`RandomFlowRunTest` in the gate: those 54 methods, the build and the 8,000 rows, 19 s). The time of an iteration, a counting loop of 3,000,000 iterations including the start of the process: 410 ns with `partial_fixpoint`, 388 ns with fuel (D2 measured about 370). Random documents of the deep test (`RandomFlowRunTest`, 540 methods, fuel mode) agree with the interpreter of section 4 of the spec on every input tried.

## For M8: a generated model with a join point after a branch

`partial_fixpoint` accepts a loop body whose `if` is not in tail position (the shape the M1 plan expected, the one `do` notation writes for `if c then x := 1 else x := 2; <rest>`), but the emitter does not write it that way: a statement that is followed by code is written with the code as a join point, so that the recursive call stays a tail call and Lean's proof does not copy the code. In a function that is in a cycle the join point is a function of the block. The first model to prove is `skip` of the spec's `m2-loops` (a loop whose `if` is followed by the update of the counter); its text is `src/test/resources/m2/m2-loops.fixpoint.Funs.lean` and, once M2-T6a has written the goldens, `tests/fixtures/expected/lean/…`:

```lean
mutual
-- p.A#skip(I)I loop 0
def p.A.skip.loop0 (n : _root_.JInt) (s : _root_.JInt) (i : _root_.JInt) : _root_.JResult _root_.JInt := do
  if _root_.Java.icmpge i n then  -- line 10
    .ok s
  else
    _root_.Java.checkDivisor 3#32  -- line 11
    let r1 ← _root_.Java.irem i 3#32  -- line 11
    if _root_.Java.icmpne r1 0#32 then  -- line 11
      let s := _root_.Java.iadd s i  -- line 12
      p.A.skip.join1 n s i
    else
      p.A.skip.join1 n s i
partial_fixpoint

-- p.A#skip(I)I join 1
def p.A.skip.join1 (n : _root_.JInt) (s : _root_.JInt) (i : _root_.JInt) : _root_.JResult _root_.JInt := do
  let i := _root_.Java.iadd i 1#32  -- line 10
  p.A.skip.loop0 n s i
partial_fixpoint
end
```

The same function in fuel mode keeps the join point local (`let jp1 : JInt → JResult JInt := fun s => ...`) and has no `partial_fixpoint` (`m2-loops.fuel.Funs.lean`).
