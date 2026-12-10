import AchatesProof.SemTest.Basic

namespace SemTest
open Sem Sem.Ir

def external (target : String) (args : List Expr) (ty : Ty := .I) :
    JResult (Out (Heap × Statics × Option Val)) :=
  runBody [.assign "result" (.call target args), ret (get "result")] ty

def runScalarRows : IO Unit := do
  expect "java.lang.Math.abs(I)I" (external "java.lang.Math#abs(I)I" [(i (-7))] .I) (some (.int 7))
  expect "java.lang.Math.min(II)I" (external "java.lang.Math#min(II)I" [(i (-7)), (i 3)] .I) (some (.int (-7)))
  expect "java.lang.Math.max(II)I" (external "java.lang.Math#max(II)I" [(i (-7)), (i 3)] .I) (some (.int 3))
  expect "java.lang.Math.abs(J)J" (external "java.lang.Math#abs(J)J" [(j (-7))] .J) (some (.long 7))
  expect "java.lang.Math.min(JJ)J" (external "java.lang.Math#min(JJ)J" [(j (-7)), (j 3)] .J) (some (.long (-7)))
  expect "java.lang.Math.max(JJ)J" (external "java.lang.Math#max(JJ)J" [(j (-7)), (j 3)] .J) (some (.long 3))
  expect "java.lang.Integer.numberOfLeadingZeros(I)I" (external "java.lang.Integer#numberOfLeadingZeros(I)I" [(i 1)] .I) (some (.int 31))
  expect "java.lang.Integer.numberOfTrailingZeros(I)I" (external "java.lang.Integer#numberOfTrailingZeros(I)I" [(i 8)] .I) (some (.int 3))
  expect "java.lang.Integer.bitCount(I)I" (external "java.lang.Integer#bitCount(I)I" [(i (-1))] .I) (some (.int 32))
  expect "java.lang.Integer.rotateLeft(II)I" (external "java.lang.Integer#rotateLeft(II)I" [(i (-2147483648)), (i 1)] .I) (some (.int 1))
  expect "java.lang.Integer.rotateRight(II)I" (external "java.lang.Integer#rotateRight(II)I" [(i 1), (i 1)] .I) (some (.int (-2147483648)))
  expect "java.lang.Integer.divideUnsigned(II)I" (external "java.lang.Integer#divideUnsigned(II)I" [(i (-1)), (i 2)] .I) (some (.int 2147483647))
  expect "java.lang.Integer.remainderUnsigned(II)I" (external "java.lang.Integer#remainderUnsigned(II)I" [(i (-1)), (i 2)] .I) (some (.int 1))
  expect "java.lang.Integer.compareUnsigned(II)I" (external "java.lang.Integer#compareUnsigned(II)I" [(i (-1)), (i 1)] .I) (some (.int 1))
  expect "java.lang.Long.numberOfLeadingZeros(J)I" (external "java.lang.Long#numberOfLeadingZeros(J)I" [(j 1)] .I) (some (.int 63))
  expect "java.lang.Long.numberOfTrailingZeros(J)I" (external "java.lang.Long#numberOfTrailingZeros(J)I" [(j 8)] .I) (some (.int 3))
  expect "java.lang.Long.bitCount(J)I" (external "java.lang.Long#bitCount(J)I" [(j (-1))] .I) (some (.int 64))
  expect "java.lang.Long.rotateLeft(JI)J" (external "java.lang.Long#rotateLeft(JI)J" [(j (-9223372036854775808)), (i 1)] .J) (some (.long 1))
  expect "java.lang.Long.rotateRight(JI)J" (external "java.lang.Long#rotateRight(JI)J" [(j 1), (i 1)] .J) (some (.long (-9223372036854775808)))
  expect "java.lang.Long.divideUnsigned(JJ)J" (external "java.lang.Long#divideUnsigned(JJ)J" [(j (-1)), (j 2)] .J) (some (.long 9223372036854775807))
  expect "java.lang.Long.remainderUnsigned(JJ)J" (external "java.lang.Long#remainderUnsigned(JJ)J" [(j (-1)), (j 2)] .J) (some (.long 1))
  expect "java.lang.Long.compareUnsigned(JJ)I" (external "java.lang.Long#compareUnsigned(JJ)I" [(j (-1)), (j 1)] .I) (some (.int 1))
  expect "java.lang.Integer.toUnsignedLong(I)J" (external "java.lang.Integer#toUnsignedLong(I)J" [(i (-1))] .J) (some (.long 4294967295))
  expect "kotlin.UInt.constructor-impl(I)I" (external "kotlin.UInt#constructor-impl(I)I" [(i (-7))] .I) (some (.int (-7)))
  expect "kotlin.ULong.constructor-impl(J)J" (external "kotlin.ULong#constructor-impl(J)J" [(j (-7))] .J) (some (.long (-7)))
  expect "kotlin.UByte.constructor-impl(B)B" (external "kotlin.UByte#constructor-impl(B)B" [(i (-7))] .I) (some (.int (-7)))
  expect "kotlin.UShort.constructor-impl(S)S" (external "kotlin.UShort#constructor-impl(S)S" [(i (-7))] .I) (some (.int (-7)))
  expect "kotlin.jvm.internal.Intrinsics.compare(II)I" (external "kotlin.jvm.internal.Intrinsics#compare(II)I" [(i (-1)), (i 1)] .I) (some (.int (-1)))
  expect "kotlin.UnsignedKt.uintCompare(II)I" (external "kotlin.UnsignedKt#uintCompare(II)I" [(i (-1)), (i 1)] .I) (some (.int 1))
  expect "kotlin.UnsignedKt.ulongCompare(JJ)I" (external "kotlin.UnsignedKt#ulongCompare(JJ)I" [(j (-1)), (j 1)] .I) (some (.int 1))
  expectThrow "unsigned divide by zero" "java.lang.ArithmeticException"
    (external "java.lang.Integer#divideUnsigned(II)I" [i 1, i 0])
  expectThrow "unsigned remainder by zero" "java.lang.ArithmeticException"
    (external "java.lang.Long#remainderUnsigned(JJ)J" [j 1, j 0] .J)
  expectStuck "wrong scalar row kind" (external "java.lang.Math#abs(I)I" [j 1])
  expectStuck "row with no model" (external "java.lang.Long#notARow(J)J" [j 1] .J)

def runBulkRows : IO Unit := do
  for (ty, fill, copy, stored, expected) in [
      (Ty.I, "java.util.Arrays#fill([II)V", "java.util.Arrays#copyOf([II)[I", i 17, Val.int 17),
      (Ty.J, "java.util.Arrays#fill([JJ)V", "java.util.Arrays#copyOf([JI)[J", j 17, Val.long 17),
      (Ty.Z, "java.util.Arrays#fill([ZZ)V", "java.util.Arrays#copyOf([ZI)[Z", i 1, Val.int 1),
      (Ty.B, "java.util.Arrays#fill([BB)V", "java.util.Arrays#copyOf([BI)[B", i (-7), Val.int (-7)),
      (Ty.S, "java.util.Arrays#fill([SS)V", "java.util.Arrays#copyOf([SI)[S", i (-9), Val.int (-9)),
      (Ty.C, "java.util.Arrays#fill([CC)V", "java.util.Arrays#copyOf([CI)[C", i 65535, Val.int 65535)] do
    let retTy := if ty == .J then Ty.J else Ty.I
    expect s!"fill {ty.descriptor}" (runBody [
      .assign "a" (.newarray (.arr ty) (i 2)), .assign "alias" (get "a"),
      .call fill [get "a", stored], .assign "x" (.load (elt "alias" 1)), ret (get "x")] retTy) (some expected)
    expect s!"copyOf {ty.descriptor}" (runBody [
      .assign "a" (.newarray (.arr ty) (i 2)), .call fill [get "a", stored],
      .assign "b" (.call copy [get "a", i 3]), .store (elt "a" 0) (if ty == .J then j 0 else i 0),
      .assign "x" (.load (elt "b" 0)), ret (get "x")] retTy) (some expected)
    expect s!"copyOf zero padding {ty.descriptor}" (runBody [
      .assign "a" (.newarray (.arr ty) (i 2)), .call fill [get "a", stored],
      .assign "b" (.call copy [get "a", i 3]), .assign "x" (.load (elt "b" 2)), ret (get "x")] retTy)
      (some (if ty == .J then .long 0 else .int 0))
    let two := if ty == .Z then 0 else 2
    expect s!"overlapping arraycopy {ty.descriptor}" (runBody [
      .assign "a" (.newarray (.arr ty) (i 3)),
      .store (elt "a" 0) (if ty == .J then j 1 else i 1),
      .store (elt "a" 1) (if ty == .J then j two else i two),
      .call "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V" [get "a", i 0, get "a", i 1, i 2],
      .assign "x" (.load (elt "a" 2)), ret (get "x")] retTy)
      (some (if ty == .J then .long (BitVec.ofInt 64 two) else .int (BitVec.ofInt 32 two)))
    expectThrow s!"null fill {ty.descriptor}" "java.lang.NullPointerException"
      (runBody [.assign "a" (.const (.arr ty) "null"), .call fill [get "a", stored], ret (i 0)])
    expectThrow s!"copyOf null before negative length {ty.descriptor}" "java.lang.NullPointerException"
      (runBody [.assign "a" (.const (.arr ty) "null"), .assign "b" (.call copy [get "a", i (-1)]), ret (i 0)])
    expectThrow s!"copyOf negative length {ty.descriptor}" "java.lang.NegativeArraySizeException"
      (runBody [.assign "a" (.newarray (.arr ty) (i 1)), .assign "b" (.call copy [get "a", i (-1)]), ret (i 0)])
  expectThrow "arraycopy null before bounds" "java.lang.NullPointerException" (runBody [
    .assign "a" (.const (.arr .I) "null"),
    .call "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V" [get "a", i (-1), get "a", i (-1), i (-1)], ret (i 0)])
  expectThrow "arraycopy range" "java.lang.ArrayIndexOutOfBoundsException" (runBody [
    .assign "a" (.newarray (.arr .I) (i 1)),
    .call "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V" [get "a", i 0, get "a", i 1, i 1], ret (i 0)])
  expectStuck "arraycopy descriptor adaptation" (runBody [
    .assign "a" (.newarray (.arr .I) (i 1)), .assign "b" (.newarray (.arr .J) (i 1)),
    .call "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V" [get "a", i 0, get "b", i 0, i 1], ret (i 0)])
  expectStuck "blocked range fill" (runBody [
    .assign "a" (.newarray (.arr .I) (i 1)), .call "java.util.Arrays#fill([IIII)V" [get "a", i 0, i 1, i 0], ret (i 0)])
  for (ty, value, expected) in [
      (Ty.Z, i 3, Val.int 1), (Ty.B, i 255, Val.int (-1)),
      (Ty.S, i 65535, Val.int (-1)), (Ty.C, i (-1), Val.int 65535),
      (Ty.I, i 17, Val.int 17), (Ty.J, j 17, Val.long 17)] do
    let retTy := if ty == .J then Ty.J else Ty.I
    expect s!"array store narrowing {ty.descriptor}" (runBody [
      .assign "a" (.newarray (.arr ty) (i 1)), .store (elt "a" 0) value,
      .assign "x" (.load (elt "a" 0)), ret (get "x")] retTy) (some expected)
    expect s!"field store narrowing {ty.descriptor}" (runBody [
      .assign "o" (.new "p.Box"), .store (fld "o" "p.Box" "value") value,
      .assign "x" (.load (fld "o" "p.Box" "value")), ret (get "x")] retTy
      [{ name := "p.Box", fields := [⟨"value", ty, false, false, false⟩] }]) (some expected)

#eval show IO Unit from do
  runScalarRows
  runBulkRows
  IO.println "SemTest.JdkRows: ok (43 admitted rows)"
end SemTest
