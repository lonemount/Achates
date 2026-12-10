/-!
# Sealed definitions: a primitive the kernel cannot unfold (spike M3-D2spike)

`sealed def f (x : A) : B := body` declares `f` so that Lean's **kernel** cannot reduce an
application of `f` to `body`, while everything else about `f` stays what `def` gives: the
compiler runs `body`, and a proof may rewrite with an equation theorem.

Why: in a `partial_fixpoint` definition the kernel checks a monotonicity proof, and to do so it
reduces the first argument of a `bind`. When that argument is a primitive such as
`Java.checkDivisor (Java.iadd p 1000000#32)`, the kernel unfolds the primitive down to
`Nat.add (toNat p) 1000000` and reduces it one unit at a time (`docs/notes/emitter-m2.md`,
item 3). A reducibility attribute does not help: it is read by the elaborator, not by the
kernel. An `opaque` constant is never unfolded by the kernel, so the primitive goes behind one.

`sealed def f binders : ty := body` expands to four declarations:

* `f.real binders : ty := body`: the definition, an ordinary `def`. It is what the compiled
  code of a model runs (see the last item).
* `f.holder : Java.Sealed @f.real`: an `opaque` constant. The kernel treats it as an unknown
  value; it carries `f.real` and the proof that its value is `f.real`, so it adds no
  assumption (a constant that is an opaque declaration with a value is not an assumption).
* `f := f.holder.val`: the name the emitter writes (`Java.iadd`). It unfolds, in the kernel
  too, but only to a projection of `f.holder`, which does not reduce.
* `@[csimp] theorem f.csimp : @f = @f.real`: the compiler replaces `f` by `f.real`, so a
  model runs the real definition, with no call through the holder. This is the one theorem
  here, and it has to be: the compiler reads it where the code of a model is compiled, which is
  after this library and not in `AchatesProof`.

The equation `theorem f_def binders : f args = body`, which a proof rewrites with
(`rw [Java.iadd_def]`, `simp only [Java.iadd_def]`), is not here: `AchatesProof` declares one for
every holder (`AchatesProof/SealedEquations.lean`), so this library holds definitions and the
one substitution theorem only (PLAN D7).

The macro uses the `Init` syntax only (the library depends on Lean core only).

Nothing here can make a false statement provable: every declaration is checked by the kernel
as it stands, and `AchatesProof/Sealed.lean` fails the build when an equation or a `csimp`
theorem depends on a global assumption that `f.real` does not.
-/

universe u

namespace Java

/-- A value `val` together with a proof that it is `v`. Held by an `opaque` constant, it is a
name that stands for `v` in every proof (`eq`) and for nothing that the kernel can compute. -/
structure Sealed {α : Sort u} (v : α) where
  /-- The value the holder stands for. -/
  val : α
  /-- The value is `v`. -/
  eq : val = v

end Java

/-- `sealed def f binders : ty := body`: see the module docstring. -/
syntax (name := sealedDef) (docComment)? "sealed " "def " ident bracketedBinder* " : " term " := " term : command

open Lean in
macro_rules
  | `($[$doc?:docComment]? sealed def $id:ident $binders:bracketedBinder* : $ty:term := $body:term) => do
    let n := id.getId
    let real := mkIdentFrom id (n ++ `real)
    let holder := mkIdentFrom id (n ++ `holder)
    let csimp := mkIdentFrom id (n ++ `csimp)
    `(def $real $binders* : $ty := $body
      opaque $holder : Java.Sealed @$real := ⟨@$real, rfl⟩
      $[$doc?:docComment]? def $id := @Java.Sealed.val _ _ $holder
      @[csimp] theorem $csimp : @$id = @$real := Java.Sealed.eq $holder)
