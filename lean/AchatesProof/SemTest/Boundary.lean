import AchatesExec.Sem
import AchatesProof.SemTest.Basic

namespace SemTest.Boundary
open Sem Sem.Ir

achates_class "p.Value" Value ("n" : JInt)
achates_class "p.Box" Box ("value" : Option Value) ("a" : JArrayRef JInt, true, false)
achates_class "p.Other" Other ("n" : JInt)
achates_node "p.Root" Root ("p.Value" Value) ("p.Other" Other)
-- A mismatched binder must fail sigOk, rather than make abstraction undefined everywhere.
achates_node "p.Root" BadRoot ("p.Value" Other) ("p.Other" Other)

private def records : List Class := [
  { name := "p.Value", super := "p.Root", fields := [⟨"n", .I, true, false, false⟩] },
  { name := "p.Other", super := "p.Root", fields := [⟨"n", .I, true, false, false⟩] },
  { name := "p.Root", kind := "abstract", «sealed» := some ["p.Value", "p.Other"] },
  { name := "p.Box", fields := [⟨"value", .cls "p.Value", false, false, false⟩,
                                ⟨"a", .arr .I, false, true, false⟩] }]
private def heap : Heap := ⟨3, [
  (0, .obj "p.Value" [(("p.Value", "n"), .int 7)]),
  (1, .obj "p.Box" [(("p.Box", "value"), .ref (some 0)), (("p.Box", "a"), .ref none)]),
  (2, .arr .I (.i ⟨[1,2], by decide⟩))]⟩
private def doc : Doc := { classes := records }

#guard ((Abs.abs doc heap (.ref (some 0)) : Option (Option Value)).bind id).map (·.«#n») == some 7
#guard ((Abs.abs doc heap (.ref (some 1)) : Option (Option Box)).bind id).isSome
#guard (abstract (α := JArrayRef JInt) doc heap true (.ref none)) == some none
#guard (abstract (α := JArrayRef JInt) doc heap false (.ref none)) == none
#guard (Abs.abs doc heap (.ref (some 2)) : Option (JArrayRef JInt)).isSome
#guard (Abs.abs doc heap (.ref (some 0)) : Option (Option Other)).isNone
#guard (Abs.abs doc heap (.ref (some 0)) : Option (Option Root)).isSome
#guard valueClass doc "p.Value"
#guard valueClass doc "p.Other"
#guard !valueClass doc "p.Box"
#guard leanField "n" == "#n"
#guard leanField "getUn\x73afe" == "#getUn_safe"

private def identity : Method := {
  id := "p.Test#id(Lp/Root;)Lp/Root;"
  params := [⟨"x", .cls "p.Root", false, false, .ordinary⟩]
  ret := ⟨.cls "p.Root", false, false⟩
  body := [.ret (some (.load (.local "x")))] }
private def idDoc : Doc := { doc with methods := [.lifted identity] }
private def model (r : Option Root) : JResult (Option Root) := .ok r
private def badModel (r : Option BadRoot) : JResult (Option BadRoot) := .ok r
#guard sigOk idDoc identity.id [] (expectedWords idDoc identity.id) (sigOfFn (Option Root → JResult (Option Root)))
#guard !sigOk idDoc identity.id [] (expectedWords idDoc identity.id) (sigOfFn (Option BadRoot → JResult (Option BadRoot)))
#guard !sigOk idDoc identity.id [] (expectedWords idDoc identity.id) (sigOfFn (JInt → JResult JInt))
#guard !sigOk idDoc identity.id [0,0] (expectedWords idDoc identity.id) (sigOfFn (Option Root → JResult (Option Root)))
#guard !sigOk idDoc identity.id [] [.inRange 0] (sigOfFn (Option Root → JResult (Option Root)))
#guard !sigOk idDoc identity.id [] [.nonnull 1] (sigOfFn (Option Root → JResult (Option Root)))
#guard !sigOk idDoc identity.id [] [.disjoint 0 0] (sigOfFn (Option Root → JResult (Option Root)))


achates_class "p.Empty" Empty
achates_class "p.Box" WrongFlags ("value" : Option Value) ("a" : JArrayRef JInt)
achates_class "p.Box" WrongOrder ("a" : JArrayRef JInt, true, false) ("value" : Option Value)
private def boxM : Method := { id := "p.A#box(Lp/Box;)Lp/Box;", params := [⟨"b", .cls "p.Box", false,false,.ordinary⟩], ret := ⟨.cls "p.Box",false,false⟩ }
private def boxDoc : Doc := { doc with methods := [.lifted boxM] }
#guard sigOk boxDoc boxM.id [] (expectedWords boxDoc boxM.id) (sigOfFn (Option Box → JResult (Option Box)))
#guard !sigOk boxDoc boxM.id [] (expectedWords boxDoc boxM.id) (sigOfFn (Option WrongFlags → JResult (Option WrongFlags)))
#guard !sigOk boxDoc boxM.id [] (expectedWords boxDoc boxM.id) (sigOfFn (Option WrongOrder → JResult (Option WrongOrder)))
#guard (Abs.abs { classes := [{ name := "p.Empty" }] } ⟨1,[(0,.obj "p.Empty" [])]⟩ (.ref (some 0)) : Option (Option Empty)).isSome

-- A final variant remains a value even when a sibling has a cyclic field type.
private def unsupported : Doc := { classes := [
  { name := "p.N", kind := "abstract", «sealed» := some ["p.Nil", "p.Cycle"] },
  { name := "p.Nil", super := "p.N" },
  { name := "p.Cycle", super := "p.N", fields := [⟨"x", .cls "p.Cycle", true, false, false⟩] },
  { name := "p.Mutable", fields := [⟨"x", .I, false, false, false⟩] },
  { name := "p.Array", fields := [⟨"x", .arr .I, true, false, false⟩] },
  { name := "p.Hö" }] }
#guard valueClass unsupported "p.Nil"
#guard !classTypeAt unsupported (unsupported.classes.length + 1) false "p.N"
#guard !valueClass unsupported "p.Cycle"
#guard !valueClass unsupported "p.Mutable"
#guard !valueClass unsupported "p.Array"
#guard !valueClass unsupported "p.Hö"
private def badChain : Doc := { classes := [
  { name := "p.N", kind := "abstract", «sealed» := some ["p.V"], fields := [⟨"n", .I, true, false, false⟩] },
  { name := "p.V", super := "p.N" }] }
#guard !valueClass badChain "p.V"

achates_class "p.Zero" Zero ("a" : JArrayRef JInt) ("v" : Option Value)
private def zeroDoc : Doc := { classes := records ++ [
  { name := "p.Zero", fields := [⟨"a", .arr .I, false, false, false⟩,
                                 ⟨"v", .cls "p.Value", false, false, false⟩] }] }
private def zeroHeap : Heap := ⟨1, [(0, .obj "p.Zero" [
  (("p.Zero", "a"), .ref none), (("p.Zero", "v"), .ref none)])]⟩
#guard (Abs.abs zeroDoc zeroHeap (.ref (some 0)) : Option (Option Zero)).isNone
#guard (Abs.ctorAbs zeroDoc zeroHeap (.ref (some 0)) : Option (Option Zero)).isSome
#guard (((Abs.ctorAbs zeroDoc zeroHeap (.ref (some 0)) : Option (Option Zero)).bind id).bind (·.«#a»)).isNone

private def shortM : Method := { id := "p.A#s(S)S", params := [⟨"x", .S, false, false, .ordinary⟩], ret := ⟨.S,false,false⟩ }
private def charM : Method := { shortM with id := "p.A#c(C)C", params := [⟨"x", .C, false, false, .ordinary⟩], ret := ⟨.C,false,false⟩ }
private def narrowDoc : Doc := { methods := [.lifted shortM, .lifted charM] }
#guard sigOk narrowDoc shortM.id [] (expectedWords narrowDoc shortM.id) (sigOfFn (JShort → JResult JShort))
#guard sigOk narrowDoc charM.id [] (expectedWords narrowDoc charM.id) (sigOfFn (JChar → JResult JChar))
#guard (Fn.apply (fun (x : JShort) => JResult.ok x) narrowDoc shortM.id ⟨[.char 1], {}, []⟩).isNone
#guard (Fn.apply (fun (x : JChar) => JResult.ok x) narrowDoc charM.id ⟨[.char 65535], {}, []⟩).isSome

private def shared : Heap := ⟨2, [(0, .arr (.arr .I) (.refs ⟨[some 1, some 1], by decide⟩)),
                                   (1, .arr .I (.i ⟨[7], by decide⟩))]⟩
private theorem sharedRoot : fp {} shared (.ref (some 0)) 0 := ⟨.refl, trivial⟩
private theorem sharedChild : fp {} shared (.ref (some 0)) 1 :=
  ⟨.step .refl (.elem 0) (by rfl), trivial⟩
example : ¬ Tree {} shared (.ref (some 0)) := by
  intro h
  have clash := (h.1 0 0 1 (.elem 0) (.elem 1) sharedRoot sharedRoot sharedChild (by rfl) (by rfl)).2
  cases clash

private def cyclic : Heap := ⟨1, [(0, .arr (.arr .I) (.refs ⟨[some 0], by decide⟩))]⟩
example : ¬ Tree {} cyclic (.ref (some 0)) := by
  intro h
  exact h.2 0 (.elem 0) 0 rfl ⟨.refl, trivial⟩ (by rfl)

-- Value sharing contributes no footprint; a mutable object's own identity does.
example : ¬ fp doc heap (.ref (some 0)) 0 := by
  intro h
  have impossible := h.2
  change valueClass doc "p.Value" = false at impossible
  have yes : valueClass doc "p.Value" = true := by decide
  rw [yes] at impossible
  cases impossible
example : fp doc heap (.ref (some 1)) 1 := ⟨.refl, by change valueClass doc "p.Box" = false; decide⟩

-- Non-nullness reaches reference elements even when the parameter itself is nullable.
private def nullRows : Heap := ⟨1, [(0, .arr (.arr .I) (.refs ⟨[none], by decide⟩))]⟩
example : ¬ nonnullReach {} nullRows (.ref (some 0)) := by
  intro h
  have bad := h 0 .refl
  exact bad none (by simp) rfl
example : read narrowDoc charM.id (.inRange 0) ⟨[.char 1], {}, []⟩ := by
  refine ⟨charM, .char 1, ⟨"x", .C, false, false, .ordinary⟩, rfl, rfl, rfl, trivial⟩
example : read {} "missing" .clinitOk {} := trivial
example : read {} "missing" .closedWorld {} := trivial
example : read {} "missing" .noStackOverflow {} := trivial
example : read {} "missing" .noOom {} := trivial

private def slot : FieldKey := ⟨"p.A", "T", .arr .I⟩
private def constDoc : Doc := {
  methods := [.lifted { id := "p.A#a()I", body := [.call "p.A#b()I" [], .ret (some (i 1))] },
    .lifted {
      id := "p.A#b()I"
      body := [.call "p.A#a()I" [], .ret (some (i 2))]
      outlines := [⟨0, [.assign "unused" (.load (.static "p.A" "T" (.arr .I))) ]⟩] }]
  constants := [.array "p.A" "T" (.arr .I) 0 [⟨0, .arr .I, [.scalar "1", .scalar "2"]⟩]] }
#guard reads constDoc "p.A#a()I" == [slot]
#guard activation constDoc "p.A#a()I" |>.contains "p.A#b()I"

private def ctorM : Method := { id := "p.Zero#<init>()V", params := [⟨"this", .cls "p.Zero", false, false, .ordinary⟩] }
private def ctorDoc : Doc := { zeroDoc with methods := [.lifted ctorM] }
#guard sigOk ctorDoc ctorM.id [] (expectedWords ctorDoc ctorM.id) (sigOfFn (Option Zero → JResult (Option Zero)))
#guard !sigOk ctorDoc ctorM.id [0] (expectedWords ctorDoc ctorM.id) (sigOfFn (Option Zero → JResult (Option Zero × Option Zero)))
#guard (Fn.apply (fun (x : Option Zero) => JResult.ok x) ctorDoc ctorM.id ⟨[.ref (some 0)], zeroHeap, []⟩).isSome

-- Constructor receiver is the result, and written roots retain entry references.
#guard (components ctorM [] ⟨[.ref (some 0)], zeroHeap, []⟩ none).map (·.map (·.2.2)) == some [.ref (some 0)]
example : Agree (F := JResult Unit) {} "x" [] {} (.ok .stuck) (.ok ()) = False := rfl
example : Agree (F := JResult Unit) {} "x" [] {} .div .div := trivial
example : Agree (F := JResult Unit) {} "x" [] {} (.throw JExn.arithmeticException) (.throw JExn.arithmeticException) := rfl
example : ¬ Agree (F := JResult Unit) {} "x" [] {} (.throw JExn.arithmeticException) (.throw JExn.nullPointerException) := by unfold Agree; decide
example : ¬ tv idDoc identity.id (fun (x : JInt) => JResult.ok x) [] (expectedWords idDoc identity.id) := by
  intro h
  have bad : sigOk idDoc identity.id [] (expectedWords idDoc identity.id) (sigOfFn (JInt → JResult JInt)) = false := by decide
  have hs := h.1
  rw [bad] at hs
  cases hs

#eval do
  let some bt := bridgeTy doc (.cls "p.Root") | throw (IO.userError "node schema")
  let some value := toVal doc heap bt (.ref (some 0)) | throw (IO.userError "node encoding")
  let some (back, h) := (ofVal doc bt value).run {} | throw (IO.userError "node allocation")
  unless toVal doc h bt back == some value do throw (IO.userError "node roundtrip")
  let nested : Bridge.Val := .arr (.arr .int) [.arr .int [.int 1], .arr .int [.int 1]]
  let some (root, h) := (ofVal {} (.arr (.arr .int)) nested).run {} | throw (IO.userError "nested forest")
  unless h.next == 3 && toVal {} h (.arr (.arr .int)) root == some nested do
    throw (IO.userError "separate identities and nested roundtrip")
  let some (.ref (some r)) := some root | throw (IO.userError "root identity")
  let some (.arr _ (.refs children)) := h.get r | throw (IO.userError "reference children")
  unless children.val[0]? != children.val[1]? do throw (IO.userError "forest aliases")
  let some (_, h) := (constantSlots constDoc).run {} | throw (IO.userError "constant forest")
  unless h.next == 1 do throw (IO.userError "constant count")
  let good : Method := {
    id := "p.A#good(I)I"
    params := [⟨"x", .I,false,false,.ordinary⟩]
    ret := ⟨.I,false,false⟩
    body := [.ret (some (.load (.local "x")))] }
  let bad : Method := { id := "p.A#bad()I", ret := ⟨.I,false,false⟩, body := [.ret (some (.load (.local "missing")))] }
  let throwing : Method := { id := "p.A#throwing()V", body := [.throw "java.lang.ArithmeticException"] }
  let adapterDoc : Doc := { methods := [.lifted good, .lifted bad, .lifted throwing] }
  let .ok line := entry adapterDoc good.id [] (Bridge.encodeInput [.int 13]) | throw (IO.userError "adapter call")
  if (Bridge.decodeOutcome (some .int) [] line).toOption ≠ some (Bridge.Outcome.ok (some (.int 13)) []) then
    throw (IO.userError "adapter result")
  let .ok badLine := entry adapterDoc bad.id [] (Bridge.encodeInput []) | throw (IO.userError "stuck adapter")
  if (Bridge.decodeOutcome (some .int) [] badLine).toOption ≠ some (Bridge.Outcome.fail .crash) then throw (IO.userError "stuck crash")
  let .ok exLine := entry adapterDoc throwing.id [] (Bridge.encodeInput []) | throw (IO.userError "throw adapter")
  if (Bridge.decodeOutcome none [] exLine).toOption ≠ some (Bridge.Outcome.throw "java.lang.ArithmeticException") then throw (IO.userError "throw class")
  IO.println "SemTest.Boundary: ok (abstraction, signatures, words, forests, adapter)"

-- Every scalar row, including the unsigned carriers, keeps exactly the bits.
#guard (Abs.abs {} {} (.bool true) : Option Bool) == some true
#guard (Abs.abs {} {} (.byte 255) : Option JByte) == some 255
#guard (Abs.abs {} {} (.short 65535) : Option JShort) == some 65535
#guard (Abs.abs {} {} (.char 65535) : Option JChar) == some 65535
#guard (Abs.abs {} {} (.int 4294967295) : Option JInt) == some 4294967295
#guard (Abs.abs {} {} (.long 18446744073709551615) : Option JLong) == some 18446744073709551615
#guard (Abs.abs {} {} (.int 255) : Option JByte).isNone
#guard (AbsRes.descrs (R := Unit)).isEmpty
#guard (AbsRes.descrs (R := JInt × JArrayRef JInt × Option Value)).length == 3

example : ¬ read {} "m" (.unshared 0) ⟨[.ref (some 0)], shared, []⟩ := by
  rintro ⟨v, hv, tree, _⟩
  have eq : v = .ref (some 0) := (Option.some.inj hv).symm
  subst v
  have clash := (tree.1 0 0 1 (.elem 0) (.elem 1) sharedRoot sharedRoot sharedChild (by rfl) (by rfl)).2
  cases clash
example : ¬ read {} "m" (.disjoint 0 1) ⟨[.ref (some 0), .ref (some 0)], shared, []⟩ := by
  rintro ⟨a,b,ha,hb,disjoint⟩
  have ea : a = .ref (some 0) := (Option.some.inj ha).symm
  have eb : b = .ref (some 0) := (Option.some.inj hb).symm
  subst a
  subst b
  exact disjoint 0 sharedRoot sharedRoot

-- The preservation conjunct protects value objects even when no argument reaches them.
example : ¬ keepsReads idDoc identity.id ⟨[], heap, []⟩
    (.ok (.fine (heap.set 0 (.obj "p.Value" [(("p.Value", "n"), .int 8)]), [], none))) := by
  intro h
  have changed := h.2 0 "p.Value" [(("p.Value", "n"), .int 7)] rfl (by decide) (by intros; simp)
  have different : ((heap.set 0 (.obj "p.Value" [(("p.Value", "n"), .int 8)])).get 0 == heap.get 0) = false := by decide
  rw [changed] at different
  have same : (heap.get 0 == heap.get 0) = true := by decide
  rw [same] at different
  cases different


private def nullableM : Method := { id := "p.A#nullable([I)V", params := [⟨"a", .arr .I, true,false,.ordinary⟩] }
private def nullableDoc : Doc := { methods := [.lifted nullableM] }
example : read nullableDoc nullableM.id (.nonnull 0) ⟨[.ref none], {}, []⟩ := by
  refine ⟨nullableM, .ref none, ⟨"a", .arr .I, true,false,.ordinary⟩, rfl, rfl, rfl, Or.inl rfl, ?_⟩
  simp [nonnullReach, reach]

example : ¬ read constDoc "p.A#a()I" (.unshared 0)
    ⟨[.ref (some 0)], shared, [(slot, .ref (some 0))]⟩ := by
  rintro ⟨v, hv, _, noStatic⟩
  have eq : v = .ref (some 0) := (Option.some.inj hv).symm
  subst v
  apply noStatic 0 ⟨.refl, trivial⟩
  exact ⟨slot, (show slot ∈ reads constDoc "p.A#a()I" from by
    have h : reads constDoc "p.A#a()I" = [slot] := by decide
    rw [h]
    exact List.mem_cons_self), .ref (some 0), rfl, .refl⟩

private def scalarConstDoc : Doc := {
  methods := [.lifted { id := "p.A#scalar()I", body := [.ret (some (.load (.static "p.A" "n" .I)))] }]
  constants := [.scalar "p.A" "n" .I "7"] }
example : read scalarConstDoc "p.A#scalar()I" .extractedConstants
    ⟨[], {}, [(⟨"p.A", "n", .I⟩, .int 7)]⟩ := by
  intro c hc
  have same : c = Constant.scalar "p.A" "n" .I "7" := by simpa [scalarConstDoc] using hc
  subst c
  dsimp only
  intro _
  constructor
  · decide
  · exact ⟨.int 7, by decide, rfl⟩

end SemTest.Boundary
