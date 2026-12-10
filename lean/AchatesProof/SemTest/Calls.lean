import AchatesProof.SemTest.Basic

namespace SemTest
open Sem Sem.Ir

def runCallTests : IO Unit := do
  let factorial : Method := {
    id := "p.A#factorial(I)I", params := [{ name := "n", ty := .I }],
    ret := { ty := .I }, body := [
      .ite (.cmp "icmple" (get "n") (i 0)) [ret (i 1)] [
        .assign "m" (.binop "isub" (get "n") (i 1)),
        .assign "r" (.call "p.A#factorial(I)I" [get "m"]),
        ret (.binop "imul" (get "n") (get "r"))]] }
  expect "recursive call" (run { methods := [.lifted factorial] } factorial.id [.int 5]) (some (.int 120))
  expectStuck "wrong argument count" (run { methods := [.lifted factorial] } factorial.id [])
  expectStuck "wrong argument kind" (run { methods := [.lifted factorial] } factorial.id [.long 5])
  let setter : Method := {
    id := "p.A#set([II)V", params := [
    { name := "a", ty := .arr .I }, { name := "v", ty := .I }], body := [
      .store (elt "a" 0) (get "v"), .assign "callerLocal" (i 777), .ret none] }
  let caller : Method := {
    id := "p.A#caller()I", ret := { ty := .I }, body := [
    .assign "a" (.newarray (.arr .I) (i 1)), .assign "alias" (get "a"),
    .assign "callerLocal" (i 9), .call setter.id [get "a", i 7],
    .assign "x" (.load (elt "alias" 0)), ret (.binop "iadd" (get "x") (get "callerLocal"))] }
  expect "call shares heap and keeps caller locals" (run { methods := [.lifted caller, .lifted setter] } caller.id []) (some (.int 16))
  for (ty, conversion, reverse, value, expected) in [
      (Ty.Z, "ofBool", "toBool", 1, Val.int 1),
      (Ty.B, "ofByte", "toByte", -7, Val.int (-7)),
      (Ty.S, "ofShort", "toShort", -9, Val.int (-9)),
      (Ty.C, "ofChar", "toChar", 65535, Val.int 65535)] do
    let narrow : Method := {
      id := "p.A#narrow(" ++ ty.descriptor ++ ")" ++ ty.descriptor,
      params := [{ name := "v", ty, unsigned := ty == .B || ty == .S }],
      ret := { ty, unsigned := ty == .B || ty == .S },
      body := [ret (.conv reverse (.conv conversion (get "v")))] }
    let caller : Method := {
      id := "p.A#caller()I", ret := { ty := .I }, body := [
      .assign "r" (.call narrow.id [i value]), ret (get "r")] }
    expect s!"call boundary {ty.descriptor}" (run { methods := [.lifted caller, .lifted narrow] } caller.id []) (some expected)
  let signedInt : Method := {
    id := "p.A#signed(I)I", params := [{ name := "n", ty := .I, unsigned := true }],
    ret := { ty := .I, unsigned := true }, body := [
      .ite (.cmp "icmplt" (get "n") (i 0)) [ret (i 1)] [ret (i 0)]] }
  expect "unsigned int flag retains signed branch" (run { methods := [.lifted signedInt] } signedInt.id [.int (-1)]) (some (.int 1))
  let signedLong : Method := {
    id := "p.A#signed(J)I", params := [{ name := "n", ty := .J, unsigned := true }],
    ret := { ty := .I }, body := [ret (.binop "lcmp" (get "n") (j 0))] }
  expect "unsigned long flag retains signed lcmp" (run { methods := [.lifted signedLong] } signedLong.id [.long (-1)]) (some (.int (-1)))
  let marker : Method := {
    id := "p.A#marked(ILjava/lang/Object;)I", params := [
    { name := "this", ty := .I }, { name := "marker", ty := .cls "java.lang.Object", kind := .marker }],
    ret := { ty := .I }, body := [ret (get "this")] }
  let caller : Method := {
    id := "p.A#caller()I", ret := { ty := .I }, body := [
    .assign "r" (.call marker.id [i 19]), ret (get "r")] }
  expect "marker omitted; static parameter named this" (run { methods := [.lifted caller, .lifted marker] } caller.id []) (some (.int 19))
  expect "marker absent at direct entry" (run { methods := [.lifted marker] } marker.id [.int 23]) (some (.int 23))
  let badMarker := { marker with body := [ret (get "marker")] }
  expectStuck "marker has no binding" (run { methods := [.lifted badMarker] } badMarker.id [.int 23])
  let box : Class := { name := "p.Box", fields := [⟨"value", .I, false, false, false⟩] }
  let ctor : Method := {
    id := "p.Box#<init>()V", params := [{ name := "receiver", ty := .cls "p.Box" }],
    body := [.store (fld "receiver" "p.Box" "value") (i 13), .ret none] }
  let getter : Method := {
    id := "p.Box#get()I", params := [{ name := "receiver", ty := .cls "p.Box" }],
    ret := { ty := .I }, body := [.assign "x" (.load (fld "receiver" "p.Box" "value")), ret (get "x")] }
  for dispatch in ["exact", "cha"] do
    let caller : Method := {
      id := "p.A#caller()I", ret := { ty := .I }, body := [
      .assign "o" (.new "p.Box"), .call ctor.id [get "o"] (some "exact"),
      .assign "r" (.call getter.id [get "o"] (some dispatch)), ret (get "r")] }
    expect s!"constructor then {dispatch}" (run { methods := [.lifted caller, .lifted ctor, .lifted getter], classes := [box] }
      caller.id []) (some (.int 13))
  let nullCaller : Method := {
    id := "p.A#caller()I", ret := { ty := .I }, body := [
    .assign "o" (.const (.cls "p.Box") "null"), .assign "r" (.call getter.id [get "o"] (some "exact")), ret (get "r")] }
  expectStuck "null instance receiver by count, not name" (run { methods := [.lifted nullCaller, .lifted getter], classes := [box] }
    nullCaller.id [])
  let throwing : Method := {
    id := "p.A#throws()I", ret := { ty := .I }, body := [.throw "java.lang.IllegalArgumentException"] }
  let caller : Method := {
    id := "p.A#caller()I", ret := { ty := .I }, body := [
    .call throwing.id [], ret (i 99)] }
  expectThrow "callee throw ends caller" "java.lang.IllegalArgumentException"
    (run { methods := [.lifted caller, .lifted throwing] } caller.id [])
  let rowCaller : Method := {
    id := "p.A#caller()I", ret := { ty := .I }, body := [
    .assign "r" (.call "java.lang.Math#abs(I)I" [i (-7)]), ret (get "r")] }
  expectStuck "refused method shadows external row" (run { methods := [.lifted rowCaller,
    .refused "java.lang.Math#abs(I)I" [⟨"UNKNOWN_EXTERNAL", none⟩]] } rowCaller.id [])
  let override : Method := {
    id := "java.lang.Math#abs(I)I", params := [{ name := "n", ty := .I }],
    ret := { ty := .I }, body := [ret (i 77)] }
  expect "lifted method shadows external row" (run { methods := [.lifted rowCaller, .lifted override] } rowCaller.id []) (some (.int 77))
  let target : Method := {
    id := "p.Base#get()I", params := [{ name := "receiver", ty := .cls "p.Base" }],
    ret := { ty := .I }, body := [ret (i 17)] }
  let other : Method := {
    id := "p.Leaf#get()I", params := [{ name := "receiver", ty := .cls "p.Leaf" }],
    ret := { ty := .I }, body := [ret (i 99)] }
  let caller : Method := {
    id := "p.A#caller()I", ret := { ty := .I }, body := [
      .assign "o" (.new "p.Leaf"), .assign "r" (.call target.id [get "o"] (some "cha")), ret (get "r")] }
  expect "dispatch runs the recorded target" (run {
    methods := [.lifted caller, .lifted target, .lifted other],
    classes := [{ name := "p.Base", kind := "abstract", «sealed» := some ["p.Leaf"] },
      { name := "p.Leaf", super := "p.Base" }] } caller.id []) (some (.int 17))
  expectStuck "missing method has no execution" (run {} "p.A#missing()I" [])
  expectStuck "refused method has no execution" (run {
    methods := [.refused "p.A#refused()I" [⟨"FLOAT", none⟩]] } "p.A#refused()I" [])

#eval show IO Unit from do
  runCallTests
  IO.println "SemTest.Calls: ok"
end SemTest
