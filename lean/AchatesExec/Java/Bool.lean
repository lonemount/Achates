import AchatesExec.Java.Prim

/-!
# Booleans at descriptor boundaries (PLAN D10)

Inside a method body a boolean is a `JInt` holding 0 or 1, as on the JVM. At a descriptor
boundary (a `Z` parameter or return, later a field or a `boolean[]` element) it is a Lean `Bool`.
The lifter inserts `Java.ofBool` where a `Z` value enters the body and `Java.toBool` where one
leaves it.

`Java.toBool` keeps the low bit of the int. That is what the JVM does when an int is narrowed to
`boolean`: JVMS §6.5 `ireturn` in a method returning `boolean` (and `bastore` into a `boolean[]`)
takes the value and 1. So a value other than 0 or 1, which a hand-written class file can leave on
the stack, is not "non-zero means true".
-/

/-- Java `boolean` at a descriptor boundary. -/
abbrev JBool := Bool

namespace Java

/-- A `boolean` entering a method body: 1 for `true`, 0 for `false`. -/
sealed def ofBool (b : Bool) : JInt := if b then 1#32 else 0#32

/-- An int leaving a method body as a `boolean`: the low bit (the int and 1). -/
sealed def toBool (a : JInt) : Bool := (a &&& 1#32) == 1#32

end Java
