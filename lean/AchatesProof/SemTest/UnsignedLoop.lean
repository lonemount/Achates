import AchatesProof.SemTest.Basic

/-! The UShort range shape that must finish within sem-diff's ordinary row
timeout: `toS(1, -1)` visits unsigned 1 through 65535 and returns 65535.
The invariant bound must remain cheap to read after every local assignment. -/
namespace SemTest.UnsignedLoop
open Sem Sem.Ir

def method : Method := {
  id := "p.Unsigned#toS(SS)I"
  params := [{ name := "a", ty := .S, unsigned := true },
             { name := "b", ty := .S, unsigned := true }]
  ret := { ty := .I, unsigned := true }
  locals := [⟨"a_1", .I⟩, ⟨"b_1", .I⟩, ⟨"s", .I⟩, ⟨"l3", .I⟩,
             ⟨"l4", .I⟩, ⟨"t1", .I⟩, ⟨"i", .I⟩, ⟨"t2", .I⟩]
  body := [
    .assign "a_1" (.conv "ofShort" (get "a")),
    .assign "b_1" (.conv "ofShort" (get "b")),
    .block 0 [
      .assign "s" (i 0),
      .assign "l3" (.binop "iand" (get "a_1") (i 65535)),
      .assign "l4" (.binop "iand" (get "b_1") (i 65535)),
      .assign "t1" (.call "kotlin.UnsignedKt#uintCompare(II)I" [get "l3", get "l4"]),
      .ite (.cmp "icmple" (get "t1") (i 0)) [
        .loop 1 [
          .assign "i" (get "l3"),
          .assign "t2" (.call "kotlin.UInt#constructor-impl(I)I"
            [.binop "iadd" (get "s") (i 1)]),
          .assign "s" (get "t2"),
          .ite (.cmp "icmpeq" (get "i") (get "l4")) [.brk 0] [],
          .assign "l3" (.binop "iadd" (get "l3") (i 1))]] []],
    ret (get "s")] }

#eval expect "UShort toS(1,-1): 65535 iterations"
  (run { methods := [.lifted method] } method.id [.short 1, .short 65535])
  (some (.int 65535))

end SemTest.UnsignedLoop
