import AchatesExec.Sem

namespace SemTest
open Sem Sem.Ir

def i (n : Int) : Expr := .const .I (toString n)
def j (n : Int) : Expr := .const .J (toString n)
def get (name : String) : Expr := .load (.local name)
def elt (name : String) (index : Int) : Place := .elem (.local name) (i index)
def fld (base cls name : String) : Place := .field (.local base) cls name
def ret (e : Expr) : Stmt := .ret (some e)

def runBody (body : List Stmt) (ty : Ty := .I) (classes : List Class := []) :
    JResult (Out (Heap × Statics × Option Val)) :=
  let id := "p.A#entry()" ++ ty.descriptor
  run { methods := [.lifted { id, ret := { ty }, body }], classes } id []

def expect (label : String) (out : JResult (Out (Heap × Statics × Option Val))) (value : Option Val) : IO Unit :=
  match out with
  | .ok (.fine (_, _, actual)) =>
    unless actual == value do throw (IO.userError s!"{label}: {reprStr actual}, expected {reprStr value}")
  | other => throw (IO.userError s!"{label}: {reprStr other}")

def expectStuck (label : String) (out : JResult (Out (Heap × Statics × Option Val))) : IO Unit :=
  match out with
  | .ok .stuck => pure ()
  | other => throw (IO.userError s!"{label}: expected stuck, got {reprStr other}")

def expectThrow (label cls : String) (out : JResult (Out (Heap × Statics × Option Val))) : IO Unit :=
  match out with
  | .throw e => unless e.cls == cls do throw (IO.userError s!"{label}: {e.cls}")
  | other => throw (IO.userError s!"{label}: expected throw, got {reprStr other}")

def expr (label : String) (e : Expr) (expected : Val) : IO Unit := do
  let got := evalE {} {} e
  unless got == some expected do throw (IO.userError s!"{label}: {reprStr got}")

def runControlTests : IO Unit := do
  expect "assignment/return" (runBody [.assign "x" (i 7), ret (get "x")]) (some (.int 7))
  expect "if true" (runBody [.ite (.cmp "icmplt" (i (-1)) (i 0)) [ret (i 7)] [ret (i 9)]]) (some (.int 7))
  expect "if false/nullcmp" (runBody [.ite (.nullcmp "notnull" (.const (.arr .I) "null")) [ret (i 7)] [ret (i 9)]]) (some (.int 9))
  expect "switch key" (runBody [.switch (i (-2)) [(["-2", "-1"], [ret (i 7)])] [ret (i 9)]]) (some (.int 7))
  expect "switch default" (runBody [.switch (i 3) [(["-2", "-1"], [ret (i 7)])] [ret (i 9)]]) (some (.int 9))
  expect "loop normal/continue/break" (runBody [
    .assign "x" (i 0),
    .loop 0 [
      .assign "x" (.binop "iadd" (get "x") (i 1)),
      .ite (.cmp "icmpeq" (get "x") (i 1)) [.cont 0] [],
      .ite (.cmp "icmpge" (get "x") (i 3)) [.brk 0] []],
    ret (get "x")]) (some (.int 3))
  expect "outer break through loop/block" (runBody [
    .block 0 [.loop 1 [.block 2 [.brk 0]], ret (i 99)], ret (i 7)]) (some (.int 7))
  expect "outer continue" (runBody [
    .assign "x" (i 0),
    .loop 0 [.assign "x" (.binop "iadd" (get "x") (i 1)),
      .ite (.cmp "icmpeq" (get "x") (i 2)) [.brk 0] [],
      .block 1 [.cont 0]],
    ret (get "x")]) (some (.int 2))
  let outlined : Method := {
    id := "p.A#outlined()I", ret := { ty := .I },
    body := [.outlined 7, ret (get "x")],
    outlines := [⟨7, [.assign "x" (i 42)]⟩] }
  expect "outlined same state" (run { methods := [.lifted outlined] } outlined.id []) (some (.int 42))
  expect "void return" (runBody [.ret none] .V) none
  expectStuck "missing local" (runBody [ret (get "missing")])
  expectStuck "normal method completion" (runBody [])
  expectStuck "unhandled break" (runBody [.brk 9])
  expectStuck "unhandled continue" (runBody [.cont 9])
  expectStuck "missing outline" (runBody [.outlined 9])
  expectStuck "wrong return kind" (runBody [ret (j 1)])
  expectStuck "missing callee" (runBody [.call "missing" [], ret (i 0)])
  expectStuck "expression division zero" (runBody [ret (.binop "idiv" (i 1) (i 0))])
  expectThrow "check.divisor int" "java.lang.ArithmeticException" (runBody [.checkDivisor (i 0), ret (i 0)])
  expectThrow "check.divisor long" "java.lang.ArithmeticException" (runBody [.checkDivisor (j 0), ret (i 0)])
  expect "long divisor width" (runBody [.checkDivisor (j 4294967296), ret (i 7)]) (some (.int 7))
  expectThrow "check.newsize" "java.lang.NegativeArraySizeException" (runBody [.checkNewsize (i (-1)), ret (i 0)])
  expectThrow "check.nonnull" "java.lang.NullPointerException" (runBody [
    .assign "a" (.const (.arr .I) "null"), .checkNonnull (.local "a"), ret (i 0)])
  expectThrow "check.index" "java.lang.ArrayIndexOutOfBoundsException" (runBody [
    .assign "a" (.newarray (.arr .I) (i 1)), .checkIndex (.local "a") (i (-1)), ret (i 0)])
  expectStuck "null check.index is undefined" (runBody [
    .assign "a" (.const (.arr .I) "null"), .checkIndex (.local "a") (i 0), ret (i 0)])
  expectStuck "negative raw allocation" (runBody [.assign "a" (.newarray (.arr .I) (i (-1))), ret (i 0)])
  expectStuck "bad raw index" (runBody [.assign "a" (.newarray (.arr .I) (i 1)),
    .assign "x" (.load (elt "a" 1)), ret (get "x")])
  expectThrow "throw" "java.lang.IllegalStateException" (runBody [.throw "java.lang.IllegalStateException"])
  expectStuck "unsupported throwable" (runBody [.throw "java.lang.Error"])
  let exceptions : List Class := [
    { name := "p.E", super := "java.lang.RuntimeException" },
    { name := "kotlin.NoWhenBranchMatchedException", super := "java.lang.RuntimeException" }]
  expectThrow "application exception" "p.E" (runBody [.throw "p.E"] .I exceptions)
  expectThrow "library exception/default arm" "kotlin.NoWhenBranchMatchedException"
    (runBody [.throw "kotlin.NoWhenBranchMatchedException"] .I exceptions)
  for (cls, parent) in [
      ("kotlin.NoWhenBranchMatchedException", "java.lang.RuntimeException"),
      ("kotlin.KotlinNothingValueException", "java.lang.RuntimeException"),
      ("kotlin.UninitializedPropertyAccessException", "java.lang.RuntimeException"),
      ("kotlin.KotlinNullPointerException", "java.lang.NullPointerException"),
      ("kotlin.io.ReadAfterEOFException", "java.lang.RuntimeException")] do
    let classes : List Class := [{ name := cls, super := parent }]
    expectThrow cls cls (runBody [.throw cls] .I classes)
    unless ((exnOf { classes } cls).map fun e => e.supers.head?) == some (some parent) do
      throw (IO.userError s!"wrong library exception chain: {cls}")

def runHeapTests : IO Unit := do
  expect "array alias" (runBody [
    .assign "a" (.newarray (.arr .I) (i 1)), .assign "b" (get "a"),
    .store (elt "a" 0) (i 17), .assign "x" (.load (elt "b" 0)), ret (get "x")]) (some (.int 17))
  expect "alen" (runBody [.assign "a" (.newarray (.arr .I) (i 3)), ret (.alen (.local "a"))]) (some (.int 3))
  expect "multi distinct rows" (runBody [
    .assign "a" (.multianewarray (.arr (.arr .I)) [i 2, i 1]),
    .assign "r0" (.load (elt "a" 0)), .assign "r1" (.load (elt "a" 1)),
    .store (elt "r0" 0) (i 17), .assign "x" (.load (elt "r1" 0)), ret (get "x")]) (some (.int 0))
  expect "reference element identity" (runBody [
    .assign "a" (.multianewarray (.arr (.arr .I)) [i 2, i 1]),
    .assign "r" (.load (elt "a" 0)), .store (elt "a" 1) (get "r"),
    .store (elt "r" 0) (i 23), .assign "alias" (.load (elt "a" 1)),
    .assign "x" (.load (elt "alias" 0)), ret (get "x")]) (some (.int 23))
  expect "zero outer dimension" (runBody [
    .assign "a" (.multianewarray (.arr (.arr .I)) [i 0, i 2]), ret (.alen (.local "a"))]) (some (.int 0))
  expectStuck "negative inner dimension under zero" (runBody [
    .assign "a" (.multianewarray (.arr (.arr .I)) [i 0, i (-1)]), ret (i 0)])
  expectStuck "heap read inside expression" (runBody [
    .assign "a" (.newarray (.arr .I) (i 1)),
    ret (.binop "iadd" (.load (elt "a" 0)) (i 1))])
  expectStuck "mismatched reference element" (runBody [
    .assign "a" (.multianewarray (.arr (.arr .I)) [i 1, i 1]),
    .assign "b" (.newarray (.arr .J) (i 1)), .store (elt "a" 0) (get "b"), ret (i 0)])
  let classes : List Class := [
    { name := "p.Base", kind := "abstract", fields := [⟨"x", .I, false, false, false⟩],
      «sealed» := some ["p.Leaf", "p.Other"] },
    { name := "p.Leaf", super := "p.Base", fields := [⟨"x", .I, false, false, false⟩, ⟨"b", .B, false, false, true⟩,
        ⟨"a", .arr .I, false, false, false⟩] },
    { name := "p.Other", super := "p.Base" },
    { name := "p.Record", super := "java.lang.Record", fields := [⟨"x", .I, true, false, false⟩] }]
  expect "hidden declaring-class fields" (runBody [
    .assign "o" (.new "p.Leaf"), .assign "alias" (get "o"),
    .store (fld "o" "p.Base" "x") (i 2), .store (fld "alias" "p.Leaf" "x") (i 7),
    .assign "b" (.load (fld "o" "p.Base" "x")), .assign "l" (.load (fld "o" "p.Leaf" "x")),
    ret (.binop "iadd" (get "b") (get "l"))] .I classes) (some (.int 9))
  expect "field narrowing and unsigned erasure" (runBody [
    .assign "o" (.new "p.Leaf"), .store (fld "o" "p.Leaf" "b") (i 255),
    .assign "b" (.load (fld "o" "p.Leaf" "b")), ret (get "b")] .I classes) (some (.int (-1)))
  expect "zero reference field despite nullable false" (runBody [
    .assign "o" (.new "p.Leaf"), .assign "a" (.load (fld "o" "p.Leaf" "a")),
    .ite (.nullcmp "isnull" (get "a")) [ret (i 1)] [ret (i 0)]] .I classes) (some (.int 1))
  expect "Record allocation" (runBody [
    .assign "o" (.new "p.Record"), .assign "x" (.load (fld "o" "p.Record" "x")), ret (get "x")] .I classes) (some (.int 0))
  expect "test node" (runBody [.assign "o" (.new "p.Leaf"), ret (.test "p.Base" (get "o"))] .I classes) (some (.int 1))
  expect "test variant false" (runBody [.assign "o" (.new "p.Leaf"), ret (.test "p.Other" (get "o"))] .I classes) (some (.int 0))
  expect "test null" (runBody [ret (.test "p.Base" (.const (.cls "p.Base") "null"))] .I classes) (some (.int 0))
  expect "narrow and injection preserve identity" (runBody [
    .assign "leaf" (.new "p.Leaf"), .assign "node" (get "leaf"),
    .assign "narrowed" (get "node") true, .store (fld "narrowed" "p.Leaf" "x") (i 31),
    .assign "x" (.load (fld "leaf" "p.Leaf" "x")), ret (get "x")] .I classes) (some (.int 31))
  expectStuck "new abstract class" (runBody [.assign "o" (.new "p.Base"), ret (i 0)] .I classes)
  expectStuck "missing field record" (runBody [.assign "o" (.new "p.Leaf"),
    .assign "x" (.load (fld "o" "p.Leaf" "absent")), ret (i 0)] .I classes)
  expectStuck "unsupported field descriptor" (runBody [.assign "o" (.new "p.Float"), ret (i 0)] .I
    [{ name := "p.Float", fields := [⟨"x", .other "F", false, false, false⟩] }])
  expectStuck "cyclic super chain" (runBody [.assign "o" (.new "p.Cycle"), ret (i 0)] .I
    [{ name := "p.Cycle", super := "p.Cycle" }])
  let staticMethod : Method := {
    id := "p.A#static()I", ret := { ty := .I }, body := [
    .assign "a" (.load (.static "p.A" "A" (.arr .I))),
    .assign "b" (.load (.static "p.A" "A" (.arr .I))),
    .store (elt "a" 0) (i 41), .assign "x" (.load (elt "b" 0)), ret (get "x")] }
  let h : Heap := { next := 1, objs := [(0, .arr .I (.i (JArray.filled 1 0)))] }
  expect "raw static aliases" (run { methods := [.lifted staticMethod] } staticMethod.id [] h
    [(⟨"p.A", "A", .arr .I⟩, .ref (some 0))]) (some (.int 41))
  let narrowStatic : Method := {
    id := "p.A#staticB()I", ret := { ty := .I },
    body := [.assign "b" (.load (.static "p.A" "B" .B)), ret (get "b")] }
  expect "static narrow read" (run { methods := [.lifted narrowStatic] } narrowStatic.id [] {}
    [(⟨"p.A", "B", .B⟩, .byte 255)]) (some (.int (-1)))

#eval show IO Unit from do
  runControlTests
  runHeapTests
  IO.println "SemTest.Basic: ok"
end SemTest
