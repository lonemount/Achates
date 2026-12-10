# `jstep`: what the D3 spike learned (M0-T6)

Checked 2026-09-30 on Lean v4.34.1 (commit `5045d005…`) in the agent image, JDK Temurin 21.0.12.1+1. The decision is D3 in `docs/decisions.md`. The files:

| File | What it is | Run with |
|---|---|---|
| `lean/Spikes/D3.lean` | The spike: `Spec`, `jstep`, `jstep*`, two models, their specs, the checks. Self-contained. | `cd lean && lake env lean Spikes/D3.lean` (about 4 s; prints five `#print axioms` lines) |
| `lean/Spikes/d3attr/` | The same tactic and proofs with a real `@[jspec]` attribute, in a scratch Lake package built in a temporary directory. | `bash lean/Spikes/d3attr/run.sh` (about 7 s) |
| `lean/Spikes/D3mvcgen.lean` | The same two models through Lean core's `mvcgen`, one `WPMonad` instance away. | `cd lean && lake env lean Spikes/D3mvcgen.lean` (about 1 s; prints the "experimental" warning twice) |

Sources read: `Lean/Elab/Tactic/Do/Attr.lean` (the core's own spec attribute: a `SimpleScopedEnvExtension` of a `DiscrTree`), `Lean/Meta/Tactic/{Cases,Intro,Replace}.lean`, `Lean/Meta/WHNF.lean` (`reduceMatcher?`), `Std/Do/{WP,PredTrans}/…`. Nothing of Aeneas's `step` was read or copied; the design below is from the plan's description.

## The design in one page

- **`Spec x P Q`** (`x : JResult α`, `P : α → Prop`, `Q : JExn → Prop := fun _ => False`): `x` terminates and either returns a value satisfying `P` or throws an exception satisfying `Q`; `div` satisfies nothing. It is a `match` on `x`, so `Spec (.ok a) P Q` is `P a` by `rfl`. `Spec.iff` states it as a disjunction of the two outcomes, and `example`s pin that it is not vacuous (`Spec div _ _` is false; a method that can throw does not satisfy a spec with the default `Q`; no `Spec` holds of a loop that never ends, because `partial_fixpoint` makes it `div`, D2's `spin_div` repeated). Total correctness is the default; partial correctness (`div ↦ True`) would be the same rules and the same tactic with one more constant, and is not built.
- **Rules** (`namespace Spec`): `bind` (`Spec x P' Q'`, `∀ a, P' a → Spec (f a) R Q`, `∀ e, Q' e → Q e`), `mono` (the same for the last call of a computation), `pure`, `throw'`, `ite`, `dite`. Each is a five-line proof by `cases`.
- **`jstep`** looks at `Spec x P Q` and at the head of `x` (after beta and `reduceMatcher?`): `let` (kept as a local definition: `s : JInt := Java.iadd a b` stays in the context, so sharing is preserved), `ite`/`dite` (two goals `h`, `hn`), `pure`/`.ok` (goal `P a`), `.throw` (goal `Q e`), `bind m f` or a tail call `m` (find a spec, unify, discharge its hypotheses, continue with `∀ a, P' a → Spec (f a) P Q`, introduce `a` under the Java local's name and `h_a` for the postcondition, split `∧` and `∃` into `h_a₁`, `h_a₂`, …). A tuple result is not destructured: the matcher on it reduces by structure eta, so the goals speak of `r.1`, `r.2`.
- **`jstep*`** repeats `jstep` on every goal, depth first, closes goals with a `False` hypothesis, and returns what is left: the stuck goals in program order (postconditions, calls without a spec), then the hypotheses of spec lemmas that the discharger could not close, in program order. A step that fails is not an error there. `jstep [t₁, t₂]` and `jstep* [t₁, …]` give extra spec proofs (tried first: a lemma name, an induction hypothesis); `(disch := tac)` replaces the discharger (default: `first | assumption | omega | (simp <;> fail)`).
- **Finding a spec** (`findSpec`): candidates are the extra terms, the local hypotheses whose conclusion is a `Spec` (latest first), and the registry. Each is instantiated with `forallMetaTelescopeReducing`, its conclusion `Spec m' P' Q'` is unified with the call at reducible transparency, and the hypotheses that unification did not fix are the lemma's preconditions. A candidate whose preconditions the discharger closes wins; otherwise the first candidate that matched is used and the open preconditions become goals. A lemma with an argument that unification cannot fix (the induction parameter `k` of `loop0_spec`) is not a spec: the k-free form `loop0_spec'` is the one a caller uses.
- **The registry.** An attribute cannot be used in the file that declares it, so `D3.lean` scans its own theorems (below). The production form is in `d3attr/`, and is 30 lines:

```lean
abbrev Ext := SimpleScopedEnvExtension Entry (DiscrTree Name)   -- Entry: keys, declaration name
initialize ext : Ext ← registerSimpleScopedEnvExtension {
  addEntry := fun d e => d.insertKeyValue e.keys e.name
  initial := {} }
def specKeys (declName : Name) : MetaM (Array DiscrTree.Key) := do   -- key of `x` in `Spec x P Q`
  let (_, _, concl) ← forallMetaTelescopeReducing (← getConstInfo declName).type
  let some p := parseSpec? concl | throwError "@[jspec]: {declName} does not conclude with `Spec x P Q`"
  DiscrTree.mkPath p.x
initialize registerBuiltinAttribute {
  name := `jspec
  descr := "a spec lemma for `jstep`: its conclusion is `Spec (f args) P Q`"
  add := fun declName _ attrKind => do
    let keys ← (specKeys declName).run'
    ext.add { keys, name := declName } attrKind }
def declaredSpecs (m : Expr) : MetaM (Array Name) := (ext.getState (← getEnv)).getMatch m
```

  Only `declaredSpecs` differs between `D3.lean` (a scan of `env.constants.map₂`, ignoring `m`) and the package. `d3attr/gen.py` cuts `D3.lean` into `Basic` (sections 1–2 and the extension), `Tactic` (section 3 without the scan) and `Test` (sections 4–9 with the spec lemmas tagged `@[jspec]`); `D3Attr/Use.lean` is hand-written. Checked in the package: the same proofs elaborate; a spec is found from another module; `Java.idiv_full`, declared without the tag, is not a candidate (in `D3.lean` the scan sees it, see "order" below); `@[jspec]` on `Java.iadd a 0 = a` fails with `@[jspec]: D3.Java.iadd_notspec does not conclude with `Spec x P Q``; `attribute [local jspec]` works inside a `section` and not outside it. `DiscrTree.insertCore` is deprecated in v4.34.1 for `insertKeyValue`.

## Lean facts learned by running things (v4.34.1)

- **Attribute in the same file.** A `initialize`d attribute gives `Unknown attribute [myspec]` when used in the file that declares it (probe: an `initialize` of a `SimplePersistentEnvExtension` and `registerBuiltinAttribute`, then `@[myspec] theorem …`). Environment extensions and attributes must live in an imported module. PLAN §5 already separates `AchatesProof/{Spec,BV,Step}.lean`; `Step.lean` can hold the tactic but its users need the extension in an earlier module of the same library (`AchatesProof/Spec.lean` or a new `Attr.lean`).
- **`"jstep*"` is not one token.** In the `tactic` category the first atom of a syntax is a non-reserved keyword, i.e. an identifier, so `syntax "jstep*" : tactic` never matches: `jstep*` reads as `jstep` then `*` ("unexpected token '*'; expected command"). Write `"jstep" noWs "*"`. `noWs` produces no syntax child, so the optional groups after it are at indices 2 and 3 (an off-by-one silently ignored the `[ih]` list for a while, because `ih` is also found in the local context).
- **`MVarId.changeLocalDecl` re-introduces the hypothesis** under a new `FVarId`; the old id is then "unknown free variable". For a change known to be definitional (beta after instantiation) use `MVarId.replaceLocalDeclDefEq`, which keeps the id.
- **`MVarId.apply` is not needed for a rule.** `forallMetaTelescopeReducing` on the rule, `isDefEq` of its conclusion with the goal, then collect the explicit binders left unassigned (an explicit `a` of `Spec.pure` is assigned by unification and must not be returned as a hypothesis).
- **Speculative tactic runs.** To try a discharger and back out: `Tactic.saveState`, `setGoals [g]`, run under `Tactic.withoutRecover`, restore on failure. Two traps found: (1) `done` inside `first | … | (simp; done)` logs "unsolved goals" and throws `abortTactic` (internal exception 5), which is not caught as an ordinary failure; write `(simp <;> fail)`. (2) A user discharger `simp_all; omega` fails when `simp_all` already closed the goal ("no goals"); write `simp_all <;> omega`.
- **Quoted tactics are hygienic.** `` `(tactic| first | exact h.elim | …) `` after `g.intro `h` does not see the introduced `h`. Use `assumption` and friends, or build the syntax with the same identifiers.
- **`simp` and the goal's shape.** `simp only [h, ↓reduceIte]` leaves an `mdata` wrapper around the goal (strip it before matching on `Spec`) and, with the default `zeta := true`, inlines the `let`s of the model (write `simp (config := { zeta := false }) only […]` to keep them). `have x := v; b` in a `do` block is the same `let` with a non-dependent flag, not a `letFun` application.
- **`omega` and `bv_omega` do not relate `BitVec.toInt` to `BitVec.toNat`.** `example (i : BitVec 32) (k : Nat) (hi : i.toNat + k = 4) : 0 ≤ i.toInt := by bv_omega` fails with `b ≤ -1, 0 ≤ a ≤ 4` (`b := i.toInt`). `BitVec.toInt_eq_toNat_of_lt` bridges it. `omega` also fails on `0#32 ≠ c ⊢ c ≠ 0#32` ("No usable constraints found"). The Bool guard of `if_icmplt` (`Java.icmplt i 4#32 = true`) is opaque to `omega`; the loop proof rewrites it away with a lemma (`Java.icmplt_four`). These bridges belong in `AchatesProof/BV.lean`.
- **`bv_decide` and let-bound locals.** In the loop proof, with `d : JLong := Java.ladd wi carry` (a `let` kept by `jstep`) in the context, `bv_decide` failed with `unknown free variable `_fvar.…``; `clear_value d` before it fixed that. (Not isolated further: the failing goal also had `w'` and the array facts in context.) Unfold the lets with `simp only [d]` instead, or, as here, do not use the solver: `d &&& MASK &&& ~~~MASK = 0` is `simp [BitVec.and_assoc]`, which keeps the loop spec on the three standard axioms. When `bv_decide` does reach the SAT solver, the axiom `…_native.bv_decide.ax_1_20` appears, as D0/D1 said.
- **Keep division out of the SAT problem.** `generalize (a + b).sdiv c = m` before `bv_decide` (as D1 found for multiplication and division): the statement is then about atoms and shifts.
- **`this`.** The Java receiver is a parameter called `this` (PLAN §6.3); an anonymous `have := …` or `simp at this` shadows it. Name every hypothesis in proofs about methods.
- **`autoImplicit = false`.** The package option `autoImplicit = false` (`lean/lakefile.toml`) does not apply to `lake env lean Spikes/X.lean`, but it will apply to `AchatesExec`. `D3.lean` compiles with `-DautoImplicit=false` (it needs `universe u` and `variable {α : Type u}`); `Spikes/D1.lean` does; `Spikes/D2.lean` does not (101 errors: `Type u`, and `instance : PartialOrder (JResult α)`). M1-T3 must fix that when it moves D2's definitions into `AchatesExec`.
- **Elaborating the model.** A `do` block of about 640 statements (320 `←` steps and 321 `let`s) hits `maximum recursion depth` in the definition itself, before any tactic runs; `set_option maxRecDepth 4000` fixes it. D2 found the same for nested `if`s.
- **`mvcgen`** is builtin and needs no `initialize` of ours. See below.

## Order, and the scan

`D3.lean` scans the theorems of the file whose conclusion is a `Spec` (except `D3.Spec.*`), sorted by name, so which lemma is used for a call depends on which lemmas are declared before the proof. `Java.idiv_full` (no precondition, so it always "discharges") sorts before `Java.idiv_spec` and would win every later proof: it is declared last, and the tactic is told to use it with `jstep* [Java.idiv_full]`. With an attribute the lemma is simply not tagged. Two tagged lemmas that both match one call are a separate matter: in the one test (`Java.idiv_spec` for every divisor and a lemma for `idiv a 1#32`) `DiscrTree.getMatch` returned the general lemma first and the specific one was never used, so the production attribute needs a priority (the core's `@[spec]` has one) and a rule for ties. Not decided here.

## The JDK oracle for model 1 (`D3.lean`, section 8)

Run with `java Scale.java` on Temurin 21.0.12.1+1, outside the repository. `D3.lean` holds the 19 rows as `scaleRows` (`none` is `ArithmeticException`, out of band as in D1) and checks both the model and the statement of `scale_exact` against them. The loop's rows are D2's oracle output, on the same loop with D1's `lshr`; the copied operations are checked on D1's edge rows (`ishl`, `ishr`, `lshr`, `idiv`).

```java
public class Scale {
    static String scale(int a, int b, int c) {
        try {
            int s = a + b;
            int q = s / c;
            int r = q << 2;
            return "ok " + (r + (s >> 31));
        } catch (ArithmeticException e) {
            return "throw " + e.getClass().getName();
        }
    }
    public static void main(String[] x) {
        int MIN = Integer.MIN_VALUE, MAX = Integer.MAX_VALUE;
        int[][] rows = {
            {7, 5, 2}, {7, 5, 0}, {-7, 2, 2}, {-8, -1, 2}, {1, 2, 0}, {0, 0, 0}, {0, 0, 1},
            {MIN, 0, -1}, {MIN, 0, 1}, {MAX, 1, 1}, {MAX, 1, -1}, {MAX, 0, MAX}, {-1, 0, MIN},
            {MIN, MIN, 3}, {100, -101, 7}, {5, -6, MIN}, {2, 3, -1}, {-2, -3, 1}, {1000000, 1000000, 3}
        };
        for (int[] r : rows) System.out.println("scale " + r[0] + " " + r[1] + " " + r[2] + " = " + scale(r[0], r[1], r[2]));
    }
}
```

Output (sha256 `c31b8dc9b20e9d400836fbced8ec62931e9d5571e4c9141d7f0a057b1666f1f3`):

```
scale 7 5 2 = ok 24
scale 7 5 0 = throw java.lang.ArithmeticException
scale -7 2 2 = ok -9
scale -8 -1 2 = ok -17
scale 1 2 0 = throw java.lang.ArithmeticException
scale 0 0 0 = throw java.lang.ArithmeticException
scale 0 0 1 = ok 0
scale -2147483648 0 -1 = ok -1
scale -2147483648 0 1 = ok -1
scale 2147483647 1 1 = ok -1
scale 2147483647 1 -1 = ok -1
scale 2147483647 0 2147483647 = ok 4
scale -1 0 -2147483648 = ok -1
scale -2147483648 -2147483648 3 = ok 0
scale 100 -101 7 = ok -1
scale 5 -6 -2147483648 = ok -1
scale 2 3 -1 = ok -20
scale -2 -3 1 = ok -21
scale 1000000 1000000 3 = ok 2666664
```

## Mutation check of `D3.lean`

Fourteen one-line changes, each in a scratch copy, each run against the whole file: the value of one JDK row; `idiv` without the zero test; `idiv` with the unsigned `/`; `ishl` without the count mask; `scale_spec` with `<<< 3`; `Spec` with `div ↦ True`; `Limbs.MASK` widened; `Limbs.SHIFT` 27; the loop bound 3; `lshr` logical; `icmplt` unsigned; `ishr` logical; `lastore` off by one; `laload` without its negative-index test. Thirteen fail the file. The last one survives and is equivalent: for a negative `i`, `i.toNat` is at least 2^31 and no array is that long, so the second test already throws. (The first run left `ishl` without a mask alive too, because neither model shifts by 32 or more; section 8 now checks the copied operations on D1's edge rows.) This also says that the index check of an array access can be one unsigned comparison, `i.toNat < a.length`, exactly because D4 bounds the length by 2^31 − 1; the spike keeps D2's two-part test.

## How long the tactic takes

A generated method `let s0 := a + b; (let q ← idiv s b; let s' := s + q)^n; ok s_n`, proved by `unfold; jstep*; trivial` with `idiv_spec` only (shared host, so ±30 %): the tactic plus the kernel take under 0.3 s at n = 20, about 1.6 s at n = 160 (about 320 statements) and about 7.6 s at n = 320. Growth looks quadratic (each doubling costs about four times as much). With `Java.idiv_full` in the registry it is about 4.5 s at n = 160, because every exception clause then goes through `simp_all`, at 20 ms each and growing with the context. Sources of the quadratic part, not tuned: the candidate list scans the whole context and the whole file at every step; `instantiateMVars` on a goal that shrinks by one statement per step. A `DiscrTree` lookup and a check of hypotheses only when the context changed would remove most of it. The spike does not need it: the two models are 4 and 12 statements.

## `mvcgen` as the alternative (`Spikes/D3mvcgen.lean`)

Lean core has a monadic verification condition generator (`Std.Do`, tactic `mvcgen`, attribute `@[spec]` on Hoare triples `⦃P⦄ x ⦃Q⦄`), builtin in v4.34.1. What it took for `JResult`:

- `instance : WP JResult (.except JExn .pure)` with `wp (.ok a) = pure a`, `wp (.throw e) = PredTrans.throw e`, `wp .div = PredTrans.const ⌜False⌝`; `WPMonad` from `wp_pure a := rfl` and `wp_bind x f := by cases x <;> rfl`; `LawfulMonad` as in D2. About ten lines. The postcondition of `.except JExn .pure` is a pair `(α → Prop) × (JExn → Prop)`: exactly `(P, Q)` of `Spec`.
- Spec lemmas as triples (`@[spec] theorem Java.idiv_spec … : ⦃⌜b ≠ 0#32⌝⦄ Java.idiv a b ⦃⇓ r => ⌜r = a.sdiv b⌝⦄`). Each is proved by `mintro h; mpure h; simp [Java.idiv, …, wp, PredTrans.apply, pure, Pure.pure, PredTrans.pure, PostCond.noThrow, Assertion]`: the interpretation has to be unfolded by hand.
- Model 1: `mvcgen [scale]` steps through the `let`, the `idiv` and the end, discharges `idiv`'s precondition itself, and leaves one condition, closed by `simp [wp, …, hq]` (the arithmetic then falls to `simp`, without the solver).
- Model 2, length only: `mvcgen [ih] <;> first | omega | (simp_all [Java.iadd, BitVec.toNat_add] <;> omega)` closes the whole recursive step (four conditions: the two array preconditions, the precondition of the recursive call, the postcondition).

Against `jstep`: the core tactic is maintained by others and costs no meta code; but it says of itself "experimental and still under development. Avoid using it in production projects", its conditions and hypothesis names are inaccessible (`r✝`, `h✝`), preconditions are not discharged for you, the goals carry the `SPred` layer (`⌜·⌝`, `(wp⟦…⟧ …).down`), specs are Hoare triples instead of the statement the user wants to read, and it depends on the core's internal `Std.Do`, which is what D6 wants to avoid across the Aeneas toolchain. Not compared: proofs of the full loop spec (the prefix and mask clauses), loops with several exits, `@[spec]` priorities, and stability across toolchain versions. The emitter's output shape is the same for both (`let` for total steps, `←` for fallible ones, `.ok`/`.throw`); `mvcgen` would also accept `pure`/`throw`.

## Not done

- No partial-correctness variant, no `fixpoint_induct` proof through `jstep` (D2 shows those by hand).
- No `match` other than on tuples, no `switch`, no nested or mutually recursive loops in `jstep`'s tests (a call to an inner loop is a call with a spec like any other; not tried).
- No `jstep at h`, no `as ⟨…⟩` patterns for names; the automatic names (`h_q`, `h_q₁`) are enough for the two models.
- No priority or erase for the attribute; no `jstep?` to print the steps taken.
- The real `Spec`/`jstep` files for `AchatesProof` are M8 work; this spike is not imported by anything.
