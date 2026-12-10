import AchatesExec.Java.Prim

/-!
# Conversions (JVMS §6.5)

`i2l` and `l2i` are the two conversions of M1; M3 adds the three narrowing conversions `i2b`, `i2s`
and `i2c` and the six conversions at a descriptor boundary of a narrow type (`ofByte`, `ofShort`,
`ofChar`, `toByte`, `toShort`, `toChar`; `docs/ir-spec.md` 3.2.1, as `ofBool` and `toBool` are for
`boolean`, D10). Each conversion is a composition of core functions that match the JVMS as they are
(`docs/notes/lean-bitvec.md`).

Inside a method body a `byte`, a `short` and a `char` are an `int` (`JInt`); `JByte`, `JShort` and
`JChar` are the types of a parameter, a result and an array element. The JVMS narrows a value when it
leaves the body (`ireturn`), so `toByte` and its two siblings are what `ireturn` does, and `ofByte` and
its siblings are the entry of an argument that is a value of its type (assumption A1 of
`docs/ir-spec.md`).
-/

namespace Java

/-- `i2l`: sign-extend an int to a long. -/
sealed def i2l (a : JInt) : JLong := a.signExtend 64

/-- `l2i`: the low-order 32 bits of the long. `setWidth` to a narrower type truncates. -/
sealed def l2i (a : JLong) : JInt := a.setWidth 32

/-! ## Narrowing inside a body (JVMS §6.5 `i2b`, `i2s`, `i2c`)

The result is an `int` again: the value is "truncated to a byte (short, char), then sign-extended
(sign-extended, zero-extended) to an int". -/

/-- `i2b`: the low 8 bits, sign-extended: -128 … 127. -/
sealed def i2b (a : JInt) : JInt := (a.setWidth 8).signExtend 32

/-- `i2s`: the low 16 bits, sign-extended: -32768 … 32767. -/
sealed def i2s (a : JInt) : JInt := (a.setWidth 16).signExtend 32

/-- `i2c`: the low 16 bits, zero-extended: 0 … 65535. -/
sealed def i2c (a : JInt) : JInt := (a.setWidth 16).setWidth 32

/-! ## The boundary of a narrow type (`docs/ir-spec.md` 3.2.1)

`ofByte`, `ofShort` and `ofChar` take the value of a parameter into the body (the value is preserved:
sign-extended, or zero-extended for a `char`); `toByte`, `toShort` and `toChar` narrow the `int`
that `ireturn` returns. -/

/-- `ofByte`: a `byte` parameter entering the body, sign-extended. -/
sealed def ofByte (b : JByte) : JInt := b.signExtend 32

/-- `ofShort`: a `short` parameter entering the body, sign-extended. -/
sealed def ofShort (s : JShort) : JInt := s.signExtend 32

/-- `ofChar`: a `char` parameter entering the body, zero-extended. -/
sealed def ofChar (c : JChar) : JInt := c.setWidth 32

/-- `toByte`: an `int` leaving the body as a `byte`: the low 8 bits. -/
sealed def toByte (a : JInt) : JByte := a.setWidth 8

/-- `toShort`: an `int` leaving the body as a `short`: the low 16 bits. -/
sealed def toShort (a : JInt) : JShort := a.setWidth 16

/-- `toChar`: an `int` leaving the body as a `char`: the low 16 bits. -/
sealed def toChar (a : JInt) : JChar := a.setWidth 16

end Java
