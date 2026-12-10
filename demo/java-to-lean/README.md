# Java to Lean: a small end-to-end demo

> This demo reflects Achates at the close of M3 (2026-10-05). It shows the M3 subset and the output of the M3 pipeline. Later milestones (M4 objects and calls, and on) widen the subset and may change the generated Lean, so the listings here are as of M3.

Six small Java methods go through Achates: javac, the lifter, the ownership checker, the emitter, `lake build`. The JVM and the generated Lean model are run on the same inputs and agree on every one. Then a Lean package proves some easy theorems about the generated functions, and disproves three plausible claims with a counterexample each.

Everything here is in the subset supported as of M3: `int`, `long`, `boolean` and the narrow types, branches, loops, recursion, primitive arrays. Nothing of M4 (objects, calls on objects) is used. The demo is not part of `make t0` or `make gate`.

```
demo/java-to-lean/
  Demo.java        the six methods (package demo, class Demo)
  inputs/*.ndjson  the inputs for the JVM/model comparison, one file per method
  run.sh           the whole pipeline, as a walkthrough or a batch run; exit 0 only when every step passes
  proofs/          a Lake package: lakefile.toml, Proofs.lean (the theorems and the refutations)
                   and Rejected.lean (a false claim that Lean must refuse; not built by the package)
  out/             everything the run writes (git-ignored)
```

## Run it

```
demo/java-to-lean/run.sh                  # a walkthrough in a terminal, a straight run otherwise
demo/java-to-lean/run.sh --interactive    # the walkthrough, forced
demo/java-to-lean/run.sh --batch          # straight through, no explanations, no waiting
```

It needs `java` 21, `javac`, `javap`, `lake` and `lean` on the path (the toolchain of `make bootstrap`). A first run takes about half a minute, most of it Lake building the runtime library `lean/AchatesExec` (and what the proofs import of `lean/AchatesProof`) and the generated package. A second run is quicker, as Lake keeps its build products. Results go under `out/`; the library builds also fill `lean/.lake/` (git-ignored), and Lake writes `proofs/lake-manifest.json` (git-ignored).

**The walkthrough** (`--interactive`, and the default when stdin and stdout are a terminal). Before each step it prints a short explanation of what the step does and why, then the exact command (as it can be typed from the root of the checkout), then runs it, then shows the artifact it produced, with its path under `out/` and an excerpt, and waits: Enter goes on, `q` quits. The steps are the ones below, numbered the same; the walkthrough shows the bytecode of `sumBelow` (step 1), its IR (2), the manifest entries of `sumBelow` and `setFirst` with what each assumption word means (3), their generated Lean (4), the build log (5), a table per method of the inputs, the JVM's result, the model's result and whether they agree (6), three true theorems with their proofs and `#print axioms` for two (7), and the negative cases (8). To check it without a person: `yes '' | demo/java-to-lean/run.sh --interactive`.

**Batch mode** (`--batch`, and the default when stdin or stdout is not a terminal) runs the same pipeline and the same checks, and prints only the step headings and the results. It exits non-zero if any step fails, so it serves as a smoke check: `demo/java-to-lean/run.sh > /dev/null || echo broken`. There is one script and one copy of the pipeline; the walkthrough only adds the words and the excerpts.

To rebuild only the proofs after `run.sh` has produced `out/pkg`: `cd demo/java-to-lean/proofs && lake build`. To see Lean refuse the false claim by hand: `cd demo/java-to-lean/proofs && lake env lean Rejected.lean`.

## The steps

### 0. The Java: `Demo.java`

```java
public static int add(int a, int b) { return a + b; }

public static int clamp(int x, int lo, int hi) {
    if (x < lo) { return lo; }
    if (x > hi) { return hi; }
    return x;
}

public static int sumBelow(int n) {
    int s = 0;
    for (int i = 0; i < n; i++) { s += i; }
    return s;
}

public static void setFirst(int[] a, int v) { a[0] = v; }
```

The file also has `max` and `quotient` (`a / d`, which throws when `d` is 0).

### 1. `javac` -> class files

`javac --release 21 -d out/classes Demo.java`. Achates reads bytecode, not source; Kotlin and other compilers' class files go the same way (`--compiler=` says which compiler wrote them).

### 2. `achates extract`: bytecode -> IR (`out/demo.ir.json`)

`bin/achates extract --compiler=javac --classpath=out/classes --out=out/demo.ir.json --entry='demo.Demo#add(II)I' ...` lifts each named method to the IR (`docs/ir-spec.md`): structured statements and expressions, no stack, no jumps (the structurer turns the bytecode's graph into `if` and `loop`). A method the lifter cannot take is listed with reason codes instead; here none is. `add`, whole:

```json
{
  "id": "demo.Demo#add(II)I",
  "compiler": "javac",
  "params": [ {"name":"p0","type":"I",...}, {"name":"p1","type":"I",...} ],
  "ret": {"type":"I",...},
  "locals": [],
  "body": [
    {"k":"return","value":{"k":"binop","op":"iadd","left":{"k":"load","place":{"k":"local","name":"p0"}},"right":{"k":"load","place":{"k":"local","name":"p1"}}},"line":9}
  ]
}
```

The loop of `sumBelow` is a `loop` with a `break` (javac compiles `for` as test-at-the-top, the IR keeps that shape):

```json
{"k":"loop","id":0,"body":[
  {"k":"if","cond":{"k":"cmp","op":"icmpge","left":<l2>,"right":<p0>},"then":[{"k":"break","target":0}],"else":[],"line":34},
  {"k":"assign","local":"l1","value":{"k":"binop","op":"iadd","left":<l1>,"right":<l2>},"line":35},
  {"k":"assign","local":"l2","value":{"k":"binop","op":"iadd","left":<l2>,"right":{"k":"const","type":"I","value":"1"}},"line":34}
]}
```

(`<l2>` stands for `{"k":"load","place":{"k":"local","name":"l2"}}`.) Names are `p<k>` for parameters and `l<k>` for locals: the class file has no source names. `setFirst` shows what the IR says about arrays: explicit checks, then the store.

```json
{"k":"check.nonnull","place":{"k":"local","name":"p0"},"line":47},
{"k":"check.index","array":{"k":"local","name":"p0"},"index":{"k":"const","type":"I","value":"0"},"line":47},
{"k":"store","place":{"k":"elem","array":{"k":"local","name":"p0"},"index":{"k":"const","type":"I","value":"0"}},"value":{"k":"load","place":{"k":"local","name":"p1"}},"line":47},
```

### 3. `achates check`: ownership checker -> manifest (`out/demo.manifest.json`)

`bin/achates check --out=out/demo.manifest.json out/demo.ir.json`. The checker (`docs/ownership.md`) decides for each method whether the model is trustworthy: `ACCEPTED`, or `REJECTED` with reason codes (a method that the lifter refused is `REJECTED` here with the same codes: `FLOAT` for one that uses a `double`, `UNSUPPORTED_TYPE` and `UNSUPPORTED_INSN` for one that calls `String.length`). It also writes what the model assumes about the call. All six are accepted. `quotient` and `setFirst`:

```json
{
  "id": "demo.Demo#quotient(II)I", "lean": "demo.Demo.quotient", "status": "ACCEPTED",
  "reads": [], "writes": [], "returns": {"kind":"value","updated":[]},
  "assumes": ["clinit_ok","no_stack_overflow","no_oom"],
  "externals": [], "callees": [], "hazards": ["division"]
},
{
  "id": "demo.Demo#setFirst([II)V", "lean": "demo.Demo.setFirst", "status": "ACCEPTED",
  "reads": ["p0"], "writes": ["p0"], "returns": {"kind":"void","updated":["p0"]},
  "assumes": ["nonnull(p0)","unshared(p0)","clinit_ok","no_stack_overflow","no_oom"],
  ...
}
```

`writes: ["p0"]` says the method changes its array parameter; `assumes` is the list the guarantee holds under: the array is non-null and not shared with another argument, nothing overflows the stack. The emitter refuses to run without this manifest, and refuses a manifest that is not the checker's own for the same IR (`docs/promise/assumptions.md` lists the words).

### 4. `achates lean`: IR + manifest -> a Lean package (`out/pkg/`)

`bin/achates lean --manifest=out/demo.manifest.json --out=out/pkg out/demo.ir.json`. The package (`docs/naming.md`, "Generated code") has `Types`, `Consts`, `Funs` (the model), `Bridge` (one entry per method, for the runner) and `Main`. Each method becomes a function to `JResult α` (`.ok v`, `.throw e` or `.div`). From `Funs.lean`:

```lean
def demo.Demo.add (p0 : _root_.JInt) (p1 : _root_.JInt) : _root_.JResult _root_.JInt := do
  .ok (_root_.Java.iadd p0 p1)  -- line 9

def demo.Demo.clamp (p0 : _root_.JInt) (p1 : _root_.JInt) (p2 : _root_.JInt) : _root_.JResult _root_.JInt := do
  if _root_.Java.icmplt p0 p1 then  -- line 22
    .ok p1  -- line 23
  else if _root_.Java.icmple p0 p2 then  -- line 25
    .ok p0  -- line 28
  else
    .ok p2  -- line 26

def demo.Demo.quotient (p0 : _root_.JInt) (p1 : _root_.JInt) : _root_.JResult _root_.JInt := do
  _root_.Java.checkDivisor p1  -- line 42
  let q1 ← _root_.Java.idiv p0 p1  -- line 42
  .ok q1  -- line 42

def demo.Demo.sumBelow.loop0 (p0 : _root_.JInt) (l1 : _root_.JInt) (l2 : _root_.JInt) : _root_.JResult _root_.JInt := do
  if _root_.Java.icmpge l2 p0 then  -- line 34
    .ok l1
  else
    let l1 := _root_.Java.iadd l1 l2  -- line 35
    let l2 := _root_.Java.iadd l2 1#32  -- line 34
    demo.Demo.sumBelow.loop0 p0 l1 l2
partial_fixpoint

def demo.Demo.setFirst (p0 : _root_.JArrayRef _root_.JInt) (p1 : _root_.JInt) : _root_.JResult (_root_.JArrayRef _root_.JInt) := do
  let «#P0» := p0
  _root_.Java.checkNonnull p0  -- line 47
  _root_.Java.checkIndex p0 0#32  -- line 47
  let arr1 ← _root_.Java.iastore «#P0» 0#32 p1  -- line 47
  let «#P0» := _root_.Option.some arr1  -- line 47
  .ok «#P0»  -- line 48
```

What to read in it:

- An `int` is `JInt = BitVec 32`, so `Java.iadd` wraps. Every operation is the runtime's (`lean/AchatesExec`, listed in `docs/naming.md`), each with the JVMS instruction it implements.
- `clamp` has the shape javac gave it (`x > hi` is compiled as the jump on `x <= hi`).
- A division checks its divisor first and can throw `ArithmeticException`.
- A loop is a function of its own, `partial_fixpoint`; it is `div` where the program would not end.
- An array is a value, `JArrayRef JInt = Option (JArray JInt)` (`none` is `null`). The store does not change an object: it makes the new array, and `setFirst` returns it. That is how a written parameter comes back: the model's result is the parameter after the call.

### 5. `lake build`

`lake build` in `out/pkg` builds the generated package against the runtime in `lean/`. It must print nothing but Lake's progress lines (no warning): `run.sh` fails otherwise. This is also the first check on the emitter: the text type-checks.

### 6. The JVM and the model on the same inputs

For each method, `achates jvm-run` runs the compiled method on the JVM on every line of `inputs/<method>.ndjson` (the value format, `docs/value-format.md`), and `achates run` runs the built model executable on the same file. Each prints one outcome line per input line, in a canonical form, and `run.sh` compares the two files line by line. A few pairs, `quotient` and `setFirst` (the arguments, then the outcome that both sides wrote, abridged from `out/runs/`):

```
quotient [5,0]                 -> "throw":"java.lang.ArithmeticException"
quotient [-2147483648,-1]      -> "ok":-2147483648            (MIN / -1 = MIN, no exception)
setFirst [[1,2,3],9]           -> "ok":null,"post":[[9,2,3]]     (void; the array after the call)
setFirst [[],7]                -> "throw":"java.lang.ArrayIndexOutOfBoundsException"
```

The inputs are 58 hand-picked lines, with the edges of `int` (MIN, MAX, wrapping sums) and of the arrays (empty). The product's own check, `achates diff`, does this over the fixtures and generated programs, with a comparison that follows `docs/promise/same-behavior.md`; it works on fixtures built by `achates fixtures build`, not on an arbitrary class path, so the demo uses the two runners it is made of. For the pairs `ok`/`ok` and `throw`/`throw` that table asks for the same thing as equal lines. The inputs hold no `null` array: `nonnull(p0)` is in the manifest, so `null` is outside the cases the guarantee covers (the model still handles it, `setFirst_null`).

### 7. The proofs, positive: `proofs/Proofs.lean`

`proofs/lakefile.toml` requires the generated package (`../out/pkg`, which gives module `Funs`) and the checkout's `lean/` (`../../../lean`, which gives `AchatesExec` and `AchatesProof`). `run.sh` builds it and fails if a theorem uses `sorry` (or `native_decide` appears in the file), if the build prints a warning, or if a theorem rests on an axiom other than Lean's three standard ones and the one `bv_decide` records.

### 8. The proofs, negative: `proofs/Rejected.lean`

The refutations above show that Lean *accepts* a proof of a negation. The walkthrough also shows the other direction: Lean *refusing* the false claim itself. `proofs/Rejected.lean` is not a module of the Lake package (`lakefile.toml` builds `Proofs` only), so `lake build` never meets it. It states "adding a positive int makes it larger" about the generated `add`, with the signed comparisons of `BitVec` so that `bv_decide` applies:

```lean
theorem add_makes_larger (a b : JInt) (h : (0#32).slt b = true) :
    ∃ r, demo.Demo.add a b = .ok r ∧ a.slt r = true := by
  simp only [demo.Demo.add, Java.iadd_def]
  refine ⟨a + b, rfl, ?_⟩
  bv_decide
```

`cd proofs && lake env lean Rejected.lean` fails, and `bv_decide` says why, with inputs for which the claim is false (the SAT solver picks them; one run gave):

```
Rejected.lean:23:2: error: The prover found a counterexample, consider the following assignment:
b = 2102744401#32
a = 782936751#32
```

The sum is 2885681152, which wraps to -1409286144 in 32 bits: smaller than `a`. `run.sh` then runs the compiled `add` on the JVM, and the model, on that pair and on `(2147483647, 1)`, and they give the wrapped answers (and agree with each other). In `--batch` mode this step is a check: Lean must reject the file, the output must name a counterexample, the counterexample must refute the claim in `int` arithmetic, and the JVM must give the wrapped value; the run fails if Lean ever accepts the file.

## What the theorems say

Each is about a function that was generated, not a copy of it. `JInt` is `BitVec 32`; `.toInt` reads a value as signed.

| Theorem | Says |
|---|---|
| `add_eq`, `add_comm'` | `add a b = .ok (a + b)`; `add a b = add b a` |
| `max_ge` | `max a b` returns some `r` with `a.toInt ≤ r.toInt` and `b.toInt ≤ r.toInt` (signed) |
| `clamp_in_range` | if `lo.toInt ≤ hi.toInt`, `clamp x lo hi` returns `r` with `lo.toInt ≤ r.toInt ≤ hi.toInt` |
| `quotient_zero`, `quotient_nonzero` | `quotient a 0` throws `ArithmeticException`; for `d ≠ 0` it returns `a.sdiv d` |
| `sumBelow_nonpos` | for `n ≤ 0` the loop does not run: `.ok 0` |
| `sumBelow_spec` | for every `n ≥ 0` the method ends and `2 · result = n (n - 1)` (mod 2^32: the sum may wrap, so the result is known up to its top bit) |
| `sumBelow_small` | for `0 ≤ n ≤ 1000`, `sumBelow n = .ok (n (n - 1) / 2)`; an instance: `sumBelow 5 = .ok 10` |
| `setFirst_null`, `setFirst_empty`, `setFirst_writes` | `null` throws `NullPointerException`, an empty array `ArrayIndexOutOfBoundsException`; otherwise the result is an array of the same length with element 0 equal to `v` and the others unchanged |
| `add_not_monotone` | refutation: not every `a`, `b` with `0 < b.toInt` have `a.toInt < (a + b).toInt`; witness `2147483647`, `1` |
| `clamp_not_always_in_range` | refutation: not every `x lo hi` give a result in `lo..hi`; witness `lo = 1`, `hi = 0` |
| `sumBelow_not_exact` | refutation: not every `n ≥ 0` have `2 · result = n (n - 1)` over `Int`; witness `n = 65537` |

### How the proofs work

The generated functions call sealed operations: `Java.iadd` is a `sealed def`, so the kernel cannot unfold it (that is what lets the model of a loop build, D2). A proof says what an operation computes with its equation, `Java.iadd_def : Java.iadd a b = a + b`, which `AchatesProof.SealedEquations` declares for every operation (D3). After the rewrite the goal is about `BitVec` and `Int`:

```lean
theorem add_comm' (a b : JInt) : demo.Demo.add a b = demo.Demo.add b a := by
  rw [add_eq, add_eq, BitVec.add_comm]       -- add_eq: simp only [demo.Demo.add, Java.iadd_def]

theorem max_ge (a b : JInt) :
    ∃ r, demo.Demo.max a b = .ok r ∧ a.toInt ≤ r.toInt ∧ b.toInt ≤ r.toInt := by
  simp only [demo.Demo.max, Java.icmplt_def]     -- the branch is `a.slt b`
  split                                           -- one case for each branch
  · rename_i h
    exact ⟨b, rfl, by have := BitVec.slt_iff_toInt_lt.1 h; omega, Int.le_refl _⟩
  · ...
```

- Branches: `Java.icmplt_def` turns the condition into `BitVec.slt`; `split` takes the cases; `BitVec.slt_iff_toInt_lt` makes each condition an `Int` inequality; `omega` does the rest.
- Exceptions: the `do` block is a `bind` of `JResult`; once the divisor test is decided, the block reduces by `rfl`.
- Arrays: `setFirst_writes` uses the library's `AchatesProof.Array.iastore_ok` and the definition of `JArray.withElem` (a `List.set`).
- The loop. `partial_fixpoint` gives one equation for the loop function (`loop_step`, proved by `rw [demo.Demo.sumBelow.loop0]`). A statement about every run is an induction on the number of steps left (`n - i`), using that equation once per step: `loop_spec` proves the invariant `2 r = 2 s + n(n-1) - i(i-1)`, `sumBelow_spec` instantiates it at `i = 0`. The exact result for `n ≤ 1000` (`loop_small`, `sumBelow_small`) needs that the products do not wrap; `tri_succ : tri (i+1) = tri i + i` for `0 ≤ i ≤ 1000` is the one step proved by `bv_decide`, which hands the 32-bit multiplications to a SAT solver.
- Axioms: `#print axioms` after each theorem (the end of `Proofs.lean`) shows `propext`, `Classical.choice`, `Quot.sound`; only `sumBelow_small` also has `tri_succ._native.bv_decide.ax_1_5`, the axiom `bv_decide` records for its checked certificate (PLAN §13 lists "compiled `bv_decide` where it is used" in the trusted base).

The loop proof here is written by hand for one loop. General proof support for loops (invariant templates, a stepping tactic `jstep`, the proof regression suite) is M8's; this shows that a loop theorem is possible as of M3, and also that it is more than a line of `simp`.

## Disproving a claim (step 8a of the walkthrough)

A plausible claim about the Java can be false, and then the proof is a counterexample. Three theorems in `proofs/Proofs.lean` state the negation of a naive claim and prove it with one input; each says which theorem above it explains. Each statement is about the generated function (`∃ r, demo.Demo.f … = .ok r ∧ …`), and `JInt` is `BitVec 32`:

```lean
theorem add_not_monotone :
    ¬ (∀ a b : JInt, 0 < b.toInt → ∃ r, demo.Demo.add a b = .ok r ∧ a.toInt < r.toInt)

theorem clamp_not_always_in_range :
    ¬ (∀ x lo hi : JInt, ∃ r, demo.Demo.clamp x lo hi = .ok r ∧ lo.toInt ≤ r.toInt ∧ r.toInt ≤ hi.toInt)

theorem sumBelow_not_exact :
    ¬ (∀ n : JInt, 0 ≤ n.toInt → ∃ r, demo.Demo.sumBelow n = .ok r ∧ 2 * r.toInt = n.toInt * (n.toInt - 1))
```

| Naive claim | Witness | What the JVM answers (and the model, line by line in `run.sh`) | Explains |
|---|---|---|---|
| adding a positive `b` makes the number larger | `add(2147483647, 1)` | `-2147483648`: the sum wraps | `add_eq` says `a + b` in `BitVec 32` |
| `clamp` returns a value in `lo..hi` | `clamp(5, 1, 0)` (`lo = 1`, `hi = 0`) | `0`, which is below `lo`: no value is in an empty range | `clamp_in_range` assumes `lo ≤ hi` |
| `sumBelow(n)` is `n (n - 1) / 2` for every `n ≥ 0` | `sumBelow(65537)` | `-2147450880`: the sum, `2147516416`, passes `Integer.MAX_VALUE` and wraps negative | `sumBelow_small` stops at `n ≤ 1000` |

The witnesses are lines of `inputs/add.ndjson` (`[2147483647,1]`, already there), `inputs/clamp.ndjson` (`[5,1,0]`) and `inputs/sumBelow.ndjson` (`[65537]`), so the JVM/model comparison of step 6 covers them.

How they are proved:

- `add_not_monotone`: instantiate the claim at the witness, rewrite with `add_eq` (the result is `2147483647 + 1` in `BitVec 32`), and `decide` that its `toInt` is not larger.
- `clamp_not_always_in_range`: with `lo = 1` and `hi = 0` no `Int` satisfies `1 ≤ r ≤ 0`, so `omega` closes it whatever `clamp` returns.
- `sumBelow_not_exact`: the 65,537-step loop is not evaluated in the kernel (`loop0` is a `partial_fixpoint`, which the kernel cannot unfold), and there is no need. The claim would need an `int` whose double is `65537 · 65536 = 4295032832`, and `r.toInt < 2^31` rules that out (`BitVec.toInt_lt`, then `omega`). The value the JVM gives, `-2147450880`, is the sum `2147516416` minus 2^32; `sumBelow_spec` already says the result is right modulo 2^32, which is all that survives wrapping.

Like the other theorems, these use no `sorry`, no `native_decide` and no axiom beyond Lean's three standard ones (`#print axioms` at the end of `Proofs.lean`).

## What the subset M3 supports, and what comes when

Supported by the lifter, the checker and the emitter at M3 (M1 to M3): `int`, `long`, `boolean` (at the boundary), `byte`, `short`, `char` with their conversions; the arithmetic, shift and bit operations, `long` comparison; `if`, `while`, `for`, recursion, and calls between static methods of the analysed code (`--closure` adds the callees); primitive arrays of one or more dimensions (`new int[n][m]` with every dimension given; `anewarray` and `new int[n][]` are not); static methods only. Every method must be accepted by the checker: a parameter array is borrowed, may be written in place, and must not be stored or returned.

Not supported, with the reason code a method gets and the milestone that adds it (`PLAN.md` §12, §14):

| Not yet | What the tool says | When |
|---|---|---|
| Objects: fields, constructors, `invokevirtual` / `invokespecial`, final classes with mutable fields, summaries for calls on objects; `achates scan` readiness report | `UNSUPPORTED_INSN`, `UNSUPPORTED_TYPE` | M4 (`scan` is built; the object pipeline is the milestone's work) |
| Static constants (`static final int[]` tables), JDK models (`Math.abs`/`min`/`max`, `Arrays.fill`, `System.arraycopy`, `Integer.bitCount`, ...), unknown externals as template entries | `UNKNOWN_EXTERNAL`, `CLINIT_SIDE_EFFECT`, `VERIFIER_CHOICE` | M5 |
| Kotlin specifics: nullable types, unsigned, data classes, sealed classes | the Kotlin reader | M6 |
| Real-world libraries, readiness reports | | M7 |
| Proof support: spec lemmas, `jstep`, loop-invariant templates, a regression suite of theorems | | M8 |
| Exceptions with handlers (`try`/`catch`) | `EXCEPTION_HANDLER` | M10 (stretch) |
| Closed hierarchies in Java | | M11 (stretch) |
| `float`, `double` | `FLOAT` | not planned for v0.1 (research, M13) |
| `String`, `invokedynamic` (lambdas, string concatenation, records' `equals`) | `UNSUPPORTED_TYPE`, `INVOKEDYNAMIC` | not planned for v0.1 (M13 for an immutable `String`) |
| Object arrays (`anewarray`), `synchronized`, identity comparison, writes to statics outside `<clinit>` | `NULL_ELEMENTS`, `MONITOR`, `IDENTITY`, `MUTABLE_STATIC` | refused by design (PLAN §7); object arrays with definite initialization are M11 (stretch) |

A method outside the subset is not an error of the tool: it is listed as refused or rejected with its reasons, and the others are still modeled. Try it: add a method with a `double` to `Demo.java`, list it as an `--entry` in `run.sh`'s `methods` (or call `bin/achates extract` yourself) and read `out/demo.ir.json` (`"refused"`) and the manifest (`"REJECTED"`).

## What the demo does not show

- The guarantee itself. The model is the model of the checker-accepted method *under the manifest's assumptions*; the differential run above is evidence, not a proof. Its statement is `docs/promise/soundness.md`; its trusted parts are in PLAN §13.
- Anything about generated programs at scale, or about Kotlin. That is the work of `make gate` and `make deep`.
