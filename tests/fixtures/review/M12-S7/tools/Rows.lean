import AchatesExec.Sem

/-! Reviewer rows for M12-S7 (round 1): what an assignment does to the environment of the IR semantics, read from the state
that `Sem.exec` returns. No wall clock: the cost the task repaired is judged by its cause, the environment's length after a
loop (IR spec section 4, State: one current value for each name), and the meaning by the values, which ../run.sh compares
with the JVM's (Twin.java, the same statements). Run with `lake env lean`; a `length` row prints `ok <label>` or the file
fails. Against `main`'s `St.bind` (a new head for every assignment) the first `length` row with a pass fails; the `value`
lines are the same. -/
namespace RvS7
open Sem Sem.Ir

def i (n : Int) : Expr := .const .I (toString n)
def get (name : String) : Expr := .load (.local name)
def ret (e : Expr) : Stmt := .ret (some e)
def add (a b : Expr) : Expr := .binop "iadd" a b

def step : Method := {
  id := "rv.S7#step(I)I", params := [{ name := "x", ty := .I }], ret := { ty := .I }
  body := [ret (add (.binop "imul" (get "x") (i 31)) (i 7))] }

def host (locals : List Local := []) : Method := { id := "rv.S7#host()I", ret := { ty := .I }, locals, body := [] }

def doc : Doc := { methods := [.lifted step, .lifted (host)] }

/-- The state and completion after `body`, from `start`. -/
def after (start : St) (body : List Stmt) : IO (St × Compl) :=
  match exec doc host start body with
  | .ok (.fine out) => pure out
  | other => throw (IO.userError s!"no state: {reprStr other}")

def check (label : String) (ok : Bool) (shown : String) : IO Unit :=
  if ok then IO.println s!"ok {label}" else throw (IO.userError s!"FAIL {label}: {shown}")

/-- The names of an environment, each as often as it is bound, sorted: the environment's own order is not judged. -/
def names (s : St) : List String := (s.locals.map (·.1)).mergeSort (· ≤ ·)

/-- A counted loop of `n` passes, the bound in a local that the body only reads (the shape of `toS`): the counter `c`,
a temporary `t` and the sum `s` are assigned in every pass. -/
def counted (n : Int) : List Stmt := [
  .assign "hi" (i n), .assign "c" (i 0), .assign "s" (i 0),
  .loop 0 [
    .ite (.cmp "icmpge" (get "c") (get "hi")) [.brk 0] [],
    .assign "t" (add (get "s") (i 1)),
    .assign "s" (get "t"),
    .assign "c" (add (get "c") (i 1))]]

/-- The same with a lifted call in the body: a call's result is bound by the call's completion, not by `assign`'s rule. -/
def calling (n : Int) : List Stmt := [
  .assign "hi" (i n), .assign "c" (i 0), .assign "s" (i 0),
  .loop 0 [
    .ite (.cmp "icmpge" (get "c") (get "hi")) [.brk 0] [],
    .assign "s" (.call "rv.S7#step(I)I" [get "s"]),
    .assign "c" (add (get "c") (i 1))]]

/-- Two loops, a `continue` of the outer one from the inner one, and a `break` of the block around both. -/
def nested : List Stmt := [
  .assign "c" (i 0), .assign "a" (i 0),
  .block 9 [
    .loop 0 [
      .ite (.cmp "icmpge" (get "a") (i 40)) [.brk 9] [],
      .assign "a" (add (get "a") (i 1)),
      .assign "b" (i 0),
      .loop 1 [
        .ite (.cmp "icmpgt" (get "b") (i 5)) [.cont 0] [],
        .ite (.cmp "icmpgt" (get "c") (i 100)) [.brk 9] [],
        .assign "c" (add (get "c") (get "a")),
        .assign "b" (add (get "b") (i 1))]]]]

/-- An array store in every pass; the array's local is assigned once, the heap object is written 16 times. -/
def storing : List Stmt := [
  .assign "xs" (.newarray (.arr .I) (i 16)), .assign "c" (i 0),
  .loop 0 [
    .ite (.cmp "icmpge" (get "c") (i 16)) [.brk 0] [],
    .store (.elem (.local "xs") (get "c")) (.binop "imul" (get "c") (get "c")),
    .assign "c" (add (get "c") (i 1))],
  .assign "last" (.load (.elem (.local "xs") (i 15)))]

def int (s : St) (name : String) : Option Int :=
  match lookup s.locals name with
  | some (.int v) => some v.toInt
  | _ => none

def value (label : String) (s : St) (ns : List String) : IO Unit := do
  let vs ← ns.mapM fun n => match int s n with
    | some v => pure (toString v)
    | none => throw (IO.userError s!"FAIL {label}: {n} is no int")
  IO.println s!"value {label}: {" ".intercalate vs}"

def rows : IO Unit := do
  -- 1. the counted loop: the value, and one binding for each name however many passes ran.
  for n in [0, 1, 2, 300, 4096] do
    let (s, _) ← after {} (counted n)
    value s!"counted {n}" s ["s", "c"]
    check s!"counted {n}: length" (names s == (if n == 0 then ["c", "hi", "s"] else ["c", "hi", "s", "t"])) (reprStr (names s))
  -- 2. a call in the body: 31 * s + 7 per pass, in 32 bits.
  let (s, _) ← after {} (calling 1000)
  value "calling 1000" s ["s", "c"]
  check "calling 1000: length" (names s == ["c", "hi", "s"]) (reprStr (names s))
  -- 3. nested and labelled.
  let (s, compl) ← after {} nested
  value "nested" s ["c", "a", "b"]
  check "nested: length" (names s == ["a", "b", "c"] && compl == .normal) (reprStr (names s))
  -- 4. a store in the body.
  let (s, _) ← after {} storing
  value "storing" s ["last", "c"]
  check "storing: length" (names s == ["c", "last", "xs"] && s.heap.objs.length == 1) (reprStr (names s))
  -- 5. a raw state with a hidden second binding of `x` (IR section 4 gives a name one value: the first binding is the one
  --    `load` reads, before and after). The assignment replaces that one and leaves the hidden one hidden, behind it.
  let raw : St := { locals := [("x", .int 1), ("y", .int 2), ("x", .int 99)] }
  let (s, _) ← after raw [.assign "x" (add (get "x") (get "y")), .assign "z" (get "x"), .assign "y" (get "z")]
  value "raw duplicate" s ["x", "y", "z"]
  check "raw duplicate: length" (names s == ["x", "x", "y", "z"] && (s.locals.filter (·.1 == "x")).map (·.2) == [.int 3, .int 99])
    (reprStr s.locals)
  -- 6. a load before any assignment of the name is no value (stuck), as before: nothing is bound by default.
  match exec doc host {} [.assign "p" (get "q")] with
  | .ok .stuck => IO.println "ok unassigned load: stuck"
  | other => throw (IO.userError s!"FAIL unassigned load: {reprStr other}")

#eval rows

end RvS7
