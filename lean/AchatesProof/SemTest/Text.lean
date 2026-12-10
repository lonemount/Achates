import AchatesExec.Sem

namespace SemTest.Text
open Sem Sem.Ir

-- Preserve the former core-string readings, including malformed and Unicode inputs.
private def oldLiteral (s : String) (lo hi : Int) : Option Int := do
  let n ← s.toInt?
  if toString n == s && lo ≤ n && n ≤ hi then some n else none

private def oldArity (id : String) : Option Nat := do
  let [_, desc] := id.splitOn "(" | none
  go (desc.toList.length + 1) desc.toList
where
  go : Nat → List Char → Option Nat
    | 0, _ => none
    | _ + 1, ')' :: _ => some 0
    | n + 1, cs => do
      let rest ← skipDescriptor cs
      let count ← go n rest
      return count + 1

#eval do
  for s in ["", "0", "-0", "00", "01", "-01", "+1", "-", "1_000", "_1", "1_", " 1", "1 ",
      "١", "５", "1x", "--1", "7", "-128", "127", "-2147483648", "2147483647", "2147483648",
      "-9223372036854775808", "9223372036854775807", "9223372036854775808"] do
    for (lo, hi) in [(-128, 127), (-2147483648, 2147483647), (-9223372036854775808, 9223372036854775807)] do
      unless literal s lo hi == oldLiteral s lo hi do
        throw (IO.userError s!"literal changed: {s}")
  for id in ["", "p.A#f()V", "p.A#f(IJ[[I[Ljava/lang/Object;)I", "p.P#<init>(I)V",
      "#<init>(", "##<init>(", "p.P#<init>x(I)V", "a#b#c", "#", "a#", "p.Ü#<init>()V",
      "()", "a((I)V", "a(I", "a(Lx)V", "a(V)V", "a([)V", "a(FD)I"] do
    let m : Method := { id }
    unless isCtor m == id.contains "#<init>(" && methodClass m == (id.splitOn "#").head! &&
        descriptorArity id == oldArity id do
      throw (IO.userError s!"method string reading changed: {id}")
  for s in ["", ".", "p.A", "A", "_$.$0", "p.Outer$Inner", ".A", "A.", "a..b", "0A", "a.0B",
      "p.A-", "p.A/B", "p.Hö", "a.é", "a.５", "a\n", "java.lang.Object"] do
    unless className s == Bridge.isClassName s do
      throw (IO.userError s!"class-name reading changed: {s}")
  for (s, pat) in ([("", ""), ("abc", ""), ("", "a"), ("ababa", "aba"), ("aaba", "aba"),
      ("aab", "aba"), ("xÜy", "Ü"), ("abc", "abcd")] : List (String × String)) do
    unless textContains (String.toList pat) (String.toList s) == String.contains s pat do
      throw (IO.userError s!"infix reading changed: {s}, {pat}")
  for s in ["", "a", "#", "##", "#a#", "a##b", "é#Ü"] do
    unless (textSplit '#' (String.toList s)).map String.ofList == String.splitOn s "#" do
      throw (IO.userError s!"split reading changed: {s}")

achates_class "p.P" P ("x" : JInt)
private def f : Method := { id := "p.A#f(I)I", params := [⟨"x", .I, false, false, .ordinary⟩], ret := ⟨.I, false, false⟩ }
private def ctor : Method := { id := "p.P#<init>(I)V", params := [⟨"this", .cls "p.P", false, false, .ordinary⟩, ⟨"x", .I, false, false, .ordinary⟩] }
private def doc : Doc := { methods := [.lifted f, .lifted ctor], classes := [{ name := "p.P", fields := [⟨"x", .I, true, false, false⟩] }] }
private def heap : Heap := ⟨1, [(0, .obj "p.P" [(("p.P", "x"), .int 0)])]⟩

example : sigOk doc f.id [] (expectedWords doc f.id) (sigOfFn (JInt → JResult JInt)) = true := by decide
example : sigOk doc ctor.id [] (expectedWords doc ctor.id) (sigOfFn (Option P → JInt → JResult (Option P))) = true := by decide
example : evalE doc {} (.const .I "5") = some (.int 5) := by decide
example : (callEntry doc {} f [.int 5]).map (·.locals) = some [("x", .int 5)] := by decide
example : (callEntry doc { heap } ctor [.ref (some 0), .int 5]).map (·.locals) =
    some [("this", .ref (some 0)), ("x", .int 5)] := by decide
example : callEntry doc { heap } ctor [.ref none, .int 5] = none := by decide
example : valueClass doc "p.P" = true := by decide
example : (selectCase 5 [] [(["5"], [.brk 0])]).isSome = true := by decide
example : literal "-0" (-128) 127 = none := by decide
example : literal "01" (-128) 127 = none := by decide

end SemTest.Text
