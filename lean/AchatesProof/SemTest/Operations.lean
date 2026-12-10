import AchatesProof.SemTest.Basic

namespace SemTest
open Sem Sem.Ir

def runOperationTests : IO Unit := do
  expr "iadd" (.binop "iadd" (i 2147483647) (i 1)) (.int (-2147483648))
  expr "isub" (.binop "isub" (i (-2147483648)) (i 1)) (.int 2147483647)
  expr "imul" (.binop "imul" (i 1073741824) (i 4)) (.int 0)
  expr "idiv" (.binop "idiv" (i (-7)) (i 3)) (.int (-2))
  expr "irem" (.binop "irem" (i (-7)) (i 3)) (.int (-1))
  expr "iand" (.binop "iand" (i (-1)) (i 5)) (.int 5)
  expr "ior" (.binop "ior" (i 2) (i 4)) (.int 6)
  expr "ixor" (.binop "ixor" (i 7) (i 3)) (.int 4)
  expr "ishl" (.binop "ishl" (i 1) (i 33)) (.int 2)
  expr "ishr" (.binop "ishr" (i (-8)) (i 33)) (.int (-4))
  expr "iushr" (.binop "iushr" (i (-1)) (i 1)) (.int 2147483647)
  expr "ladd" (.binop "ladd" (j 9223372036854775807) (j 1)) (.long (-9223372036854775808))
  expr "lsub" (.binop "lsub" (j (-9223372036854775808)) (j 1)) (.long 9223372036854775807)
  expr "lmul" (.binop "lmul" (j 4611686018427387904) (j 4)) (.long 0)
  expr "ldiv" (.binop "ldiv" (j (-7)) (j 3)) (.long (-2))
  expr "lrem" (.binop "lrem" (j (-7)) (j 3)) (.long (-1))
  expr "land" (.binop "land" (j (-1)) (j 5)) (.long 5)
  expr "lor" (.binop "lor" (j 2) (j 4)) (.long 6)
  expr "lxor" (.binop "lxor" (j 7) (j 3)) (.long 4)
  expr "lshl" (.binop "lshl" (j 1) (i 65)) (.long 2)
  expr "lshr" (.binop "lshr" (j (-8)) (i 65)) (.long (-4))
  expr "lushr" (.binop "lushr" (j (-1)) (i 1)) (.long 9223372036854775807)
  expr "lcmp" (.binop "lcmp" (j (-9223372036854775808)) (j 9223372036854775807)) (.int (-1))
  expr "ineg" (.unop "ineg" (i (-2147483648))) (.int (-2147483648))
  expr "lneg" (.unop "lneg" (j (-9223372036854775808))) (.long (-9223372036854775808))
  expr "MIN div minus one" (.binop "idiv" (i (-2147483648)) (i (-1))) (.int (-2147483648))
  expr "MIN rem minus one" (.binop "lrem" (j (-9223372036854775808)) (j (-1))) (.long 0)
  expr "i2l" (.conv "i2l" (i (-1))) (.long (-1))
  expr "l2i" (.conv "l2i" (j 4294967297)) (.int 1)
  expr "i2b" (.conv "i2b" (i 255)) (.int (-1))
  expr "i2s" (.conv "i2s" (i 65535)) (.int (-1))
  expr "i2c" (.conv "i2c" (i (-1))) (.int 65535)
  expr "toBool" (.conv "toBool" (i 2)) (.bool false)
  expr "toByte" (.conv "toByte" (i 255)) (.byte 255)
  expr "toShort" (.conv "toShort" (i 65535)) (.short 65535)
  expr "toChar" (.conv "toChar" (i (-1))) (.char 65535)
  for (op, value, expected) in [
      ("ofBool", Val.bool true, Val.int 1),
      ("ofByte", Val.byte 255, Val.int (-1)),
      ("ofShort", Val.short 65535, Val.int (-1)),
      ("ofChar", Val.char 65535, Val.int 65535)] do
    let got := evalE {} { locals := [("v", value)] } (.conv op (get "v"))
    unless got == some expected do throw (IO.userError s!"{op}: {reprStr got}")
  for (op, expected) in [("icmpeq", false), ("icmpne", true), ("icmplt", true),
      ("icmpge", false), ("icmpgt", false), ("icmple", true)] do
    unless evalC {} {} (.cmp op (i (-1)) (i 2)) == some expected do throw (IO.userError op)
  unless evalC {} { locals := [("r", .ref (some 99))] } (.nullcmp "notnull" (get "r")) == some true do
    throw (IO.userError "nullcmp must not read the heap")
  unless evalE {} {} (.binop "lshl" (j 1) (j 1)) == none do throw (IO.userError "long shift count kind")
  for bad in ["01", "-0", "+1", "2147483648", "-2147483649"] do
    unless evalE {} {} (.const .I bad) == none do throw (IO.userError s!"bad literal {bad}")
  unless evalE {} {} (.binop "not-an-op" (i 1) (i 2)) == none do throw (IO.userError "unknown operation")

#eval show IO Unit from do
  runOperationTests
  IO.println "SemTest.Operations: ok"
end SemTest
