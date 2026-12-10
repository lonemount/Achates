import AchatesExec

/-!
Review M3-D2spike: what the compiled code of a model runs. A wrapper for each of the sealed operations (36 at the spike, 77 at M3-T2, 87 at M4-T1e,
116 at M5-T2b: the 29 JDK models, `Jdk.System.arraycopy` at its six element types; 130 at M6-T2b: the 14 models of the M6 rows, seven of
them in `Jdk.Kotlin`), compiled with
the IR trace on: `run.sh` requires every trace to call `Java.<f>.real` or `Jdk.<Class>.<f>.real` and none to mention a holder or to
call `Java.<f>` or `Jdk.<Class>.<f>` itself (the `csimp` theorem is read where the model is compiled, here as in a generated package). The `#guard`s below run
through the same compiled code (the interpreter of `#eval`/`#guard`), on the values the JVMS fixes: the wrapped `MIN / -1`,
a zero divisor, the shift count masked, the long shift of a negative constant, the low bit of a boolean, the conversions.
-/

set_option trace.compiler.ir.result true

def w_iadd (a b : JInt) : JInt := Java.iadd a b
def w_isub (a b : JInt) : JInt := Java.isub a b
def w_imul (a b : JInt) : JInt := Java.imul a b
def w_ineg (a : JInt) : JInt := Java.ineg a
def w_idiv (a b : JInt) : JResult JInt := Java.idiv a b
def w_irem (a b : JInt) : JResult JInt := Java.irem a b
def w_iand (a b : JInt) : JInt := Java.iand a b
def w_ior (a b : JInt) : JInt := Java.ior a b
def w_ixor (a b : JInt) : JInt := Java.ixor a b
def w_ishl (a b : JInt) : JInt := Java.ishl a b
def w_ishr (a b : JInt) : JInt := Java.ishr a b
def w_iushr (a b : JInt) : JInt := Java.iushr a b
def w_ladd (a b : JLong) : JLong := Java.ladd a b
def w_lsub (a b : JLong) : JLong := Java.lsub a b
def w_lmul (a b : JLong) : JLong := Java.lmul a b
def w_lneg (a : JLong) : JLong := Java.lneg a
def w_ldiv (a b : JLong) : JResult JLong := Java.ldiv a b
def w_lrem (a b : JLong) : JResult JLong := Java.lrem a b
def w_land (a b : JLong) : JLong := Java.land a b
def w_lor (a b : JLong) : JLong := Java.lor a b
def w_lxor (a b : JLong) : JLong := Java.lxor a b
def w_lshl (a : JLong) (b : JInt) : JLong := Java.lshl a b
def w_lshr (a : JLong) (b : JInt) : JLong := Java.lshr a b
def w_lushr (a : JLong) (b : JInt) : JLong := Java.lushr a b
def w_checkDivisor (d : JInt) : JResult Unit := Java.checkDivisor d
def w_checkDivisorL (d : JLong) : JResult Unit := Java.checkDivisor d
def w_i2l (a : JInt) : JLong := Java.i2l a
def w_l2i (a : JLong) : JInt := Java.l2i a
def w_ofBool (b : Bool) : JInt := Java.ofBool b
def w_toBool (a : JInt) : Bool := Java.toBool a
def w_lcmp (a b : JLong) : JInt := Java.lcmp a b
def w_icmpeq (a b : JInt) : Bool := Java.icmpeq a b
def w_icmpne (a b : JInt) : Bool := Java.icmpne a b
def w_icmplt (a b : JInt) : Bool := Java.icmplt a b
def w_icmpge (a b : JInt) : Bool := Java.icmpge a b
def w_icmpgt (a b : JInt) : Bool := Java.icmpgt a b
def w_icmple (a b : JInt) : Bool := Java.icmple a b
-- the 41 operations of M3-T2 (docs/naming.md, "Arrays (M3)" and "Conversions")
def w_iaload (a : JArrayRef JInt) (i : JInt) : JResult JInt := Java.iaload a i
def w_laload (a : JArrayRef JLong) (i : JInt) : JResult JLong := Java.laload a i
def w_baload (a : JArrayRef JByte) (i : JInt) : JResult JInt := Java.baload a i
def w_zaload (a : JArrayRef Bool) (i : JInt) : JResult JInt := Java.zaload a i
def w_caload (a : JArrayRef JChar) (i : JInt) : JResult JInt := Java.caload a i
def w_saload (a : JArrayRef JShort) (i : JInt) : JResult JInt := Java.saload a i
def w_aaload (a : JArrayRef (JArrayRef JInt)) (i : JInt) : JResult (JArrayRef JInt) := Java.aaload a i
def w_aaload3 (a : JArrayRef (JArrayRef (JArrayRef JLong))) (i : JInt) : JResult (JArrayRef (JArrayRef JLong)) := Java.aaload a i
def w_iastore (a : JArrayRef JInt) (i v : JInt) : JResult (JArray JInt) := Java.iastore a i v
def w_lastore (a : JArrayRef JLong) (i : JInt) (v : JLong) : JResult (JArray JLong) := Java.lastore a i v
def w_bastore (a : JArrayRef JByte) (i v : JInt) : JResult (JArray JByte) := Java.bastore a i v
def w_zastore (a : JArrayRef Bool) (i v : JInt) : JResult (JArray Bool) := Java.zastore a i v
def w_castore (a : JArrayRef JChar) (i v : JInt) : JResult (JArray JChar) := Java.castore a i v
def w_sastore (a : JArrayRef JShort) (i v : JInt) : JResult (JArray JShort) := Java.sastore a i v
def w_aastore (a : JArrayRef (JArrayRef JInt)) (i : JInt) (v : JArrayRef JInt) : JResult (JArray (JArrayRef JInt)) := Java.aastore a i v
def w_arraylength (a : JArrayRef JInt) : JResult JInt := Java.arraylength a
def w_arraylengthZ (a : JArrayRef Bool) : JResult JInt := Java.arraylength a
def w_arraylength2 (a : JArrayRef (JArrayRef JByte)) : JResult JInt := Java.arraylength a
def w_newarrayZ (n : JInt) : JResult (JArray Bool) := Java.newarrayZ n
def w_newarrayB (n : JInt) : JResult (JArray JByte) := Java.newarrayB n
def w_newarrayC (n : JInt) : JResult (JArray JChar) := Java.newarrayC n
def w_newarrayS (n : JInt) : JResult (JArray JShort) := Java.newarrayS n
def w_newarrayI (n : JInt) : JResult (JArray JInt) := Java.newarrayI n
def w_newarrayJ (n : JInt) : JResult (JArray JLong) := Java.newarrayJ n
def w_multianewarrayZ (n : JInt) (rest : List JInt) : JResult (JArray (JArrayRefN Bool rest.length)) := Java.multianewarrayZ n rest
def w_multianewarrayB (n : JInt) (rest : List JInt) : JResult (JArray (JArrayRefN JByte rest.length)) := Java.multianewarrayB n rest
def w_multianewarrayC (n : JInt) (rest : List JInt) : JResult (JArray (JArrayRefN JChar rest.length)) := Java.multianewarrayC n rest
def w_multianewarrayS (n : JInt) (rest : List JInt) : JResult (JArray (JArrayRefN JShort rest.length)) := Java.multianewarrayS n rest
def w_multianewarrayI (n : JInt) (rest : List JInt) : JResult (JArray (JArrayRefN JInt rest.length)) := Java.multianewarrayI n rest
def w_multianewarrayJ (n : JInt) (rest : List JInt) : JResult (JArray (JArrayRefN JLong rest.length)) := Java.multianewarrayJ n rest
-- the two counts of an IR node, as the emitter will write them
def w_multianewarrayI2 (n m : JInt) : JResult (JArray (JArrayRef JInt)) := Java.multianewarrayI n [m]
def w_checkNewsize (n : JInt) : JResult Unit := Java.checkNewsize n
def w_checkNonnull (a : JArrayRef JInt) : JResult Unit := Java.checkNonnull a
def w_checkNonnull2 (a : JArrayRef (JArrayRef JInt)) : JResult Unit := Java.checkNonnull a
def w_checkIndex (a : JArrayRef JInt) (i : JInt) : JResult Unit := Java.checkIndex a i
def w_checkIndexJ (a : JArrayRef JLong) (i : JInt) : JResult Unit := Java.checkIndex a i
def w_isnull (a : JArrayRef JInt) : Bool := Java.isnull a
def w_notnull (a : JArrayRef JInt) : Bool := Java.notnull a
def w_isnull2 (a : JArrayRef (JArrayRef Bool)) : Bool := Java.isnull a
def w_i2b (a : JInt) : JInt := Java.i2b a
def w_i2s (a : JInt) : JInt := Java.i2s a
def w_i2c (a : JInt) : JInt := Java.i2c a
def w_ofByte (b : JByte) : JInt := Java.ofByte b
def w_ofShort (s : JShort) : JInt := Java.ofShort s
def w_ofChar (c : JChar) : JInt := Java.ofChar c
def w_toByte (a : JInt) : JByte := Java.toByte a
def w_toShort (a : JInt) : JShort := Java.toShort a
def w_toChar (a : JInt) : JChar := Java.toChar a
-- a loop over an array in the form the emitter will write (M3-T4b): the checks as steps, the load, a store that rebinds, a 2-d
-- allocation with constant counts before the loop; the index moves by a large constant, the kernel's bad case (shapes/)
def w_loopArr (a : JArrayRef JInt) (i s : JInt) : JResult JInt := do
  if Java.icmpge i (Java.iadd 1000000#32 3#32) then
    let m ← Java.multianewarrayI 2#32 [3#32]
    let row ← Java.aaload (some m) 1#32
    Java.checkNonnull row
    Java.checkIndex row 2#32
    let row' ← Java.iastore row 2#32 s
    let t ← Java.iaload (some row') 2#32
    .ok t
  else
    Java.checkNonnull a
    Java.checkIndex a (Java.isub i 1000000#32)
    let t ← Java.iaload a (Java.isub i 1000000#32)
    let a' ← Java.iastore a (Java.isub i 1000000#32) (Java.iadd t s)
    w_loopArr (some a') (Java.iadd i 1#32) (Java.iadd s t)
partial_fixpoint
-- the 10 field operations of M4-T1e (docs/naming.md, "Fields (M4)"): a structure as the emitter declares one, its projections
-- and updates as the emitter writes them (`fun c => c.w`, `fun c v => { c with w := v }`); the two polymorphic ones at three types
structure Cell where
  z : Bool := false
  b : JByte := 0#8
  s : JShort := 0#16
  c : JChar := 0#16
  i : JInt := 0#32
  l : JLong := 0#64
  a : JArrayRef JInt := none
  deriving DecidableEq, Repr
def w_getfield (o : Option Cell) : JResult JInt := Java.getfield o (fun c => c.i)
def w_getfieldL (o : Option Cell) : JResult JLong := Java.getfield o (fun c => c.l)
def w_getfieldA (o : Option Cell) : JResult (JArrayRef JInt) := Java.getfield o (fun c => c.a)
def w_getfieldZ (o : Option Cell) : JResult JInt := Java.getfieldZ o (fun c => c.z)
def w_getfieldB (o : Option Cell) : JResult JInt := Java.getfieldB o (fun c => c.b)
def w_getfieldS (o : Option Cell) : JResult JInt := Java.getfieldS o (fun c => c.s)
def w_getfieldC (o : Option Cell) : JResult JInt := Java.getfieldC o (fun c => c.c)
def w_putfield (o : Option Cell) (v : JInt) : JResult Cell := Java.putfield o (fun c v => { c with i := v }) v
def w_putfieldL (o : Option Cell) (v : JLong) : JResult Cell := Java.putfield o (fun c v => { c with l := v }) v
def w_putfieldA (o : Option Cell) (v : JArrayRef JInt) : JResult Cell := Java.putfield o (fun c v => { c with a := v }) v
def w_putfieldZ (o : Option Cell) (v : JInt) : JResult Cell := Java.putfieldZ o (fun c v => { c with z := v }) v
def w_putfieldB (o : Option Cell) (v : JInt) : JResult Cell := Java.putfieldB o (fun c v => { c with b := v }) v
def w_putfieldS (o : Option Cell) (v : JInt) : JResult Cell := Java.putfieldS o (fun c v => { c with s := v }) v
def w_putfieldC (o : Option Cell) (v : JInt) : JResult Cell := Java.putfieldC o (fun c v => { c with c := v }) v
-- a loop over an object in the form the emitter will write (M4-T4b): the check as a step, a read, two writes that rebind the
-- object, the value moved by a large constant (the kernel's bad case for a transparent operation), the object read back
def w_loopObj (o : Option Cell) (n : JInt) : JResult JInt := do
  Java.checkNonnull o
  let i ← Java.getfield o (fun c => c.i)
  if Java.icmpge i n then
    let b ← Java.getfieldB o (fun c => c.b)
    .ok (Java.iadd i b)
  else
    let o' ← Java.putfield o (fun c v => { c with i := v }) (Java.iadd i 1000000#32)
    let o'' ← Java.putfieldB (some o') (fun c v => { c with b := v }) (Java.imul i 1000000007#32)
    w_loopObj (some o'') n
partial_fixpoint
-- an operation with a projection passed as a value
def w_mapObj (xs : List (Option Cell)) : List (JResult JInt) := xs.map (fun o => Java.getfieldB o (fun c => c.b))
-- an operation passed as a value, and a loop in the form the emitter writes
def w_map (xs : List JInt) : List JInt := xs.map (Java.iadd 1#32)
def w_loop (p y : JInt) : JResult JInt := do
  let r ← Java.idiv 7#32 (Java.iadd p (-1#32))
  if Java.icmpge r y then .ok r else w_loop p r
partial_fixpoint

-- the 29 JDK models of M5-T2b (docs/naming.md, "JDK models (M5)"): the polymorphic arraycopy at its six element types (E2), the
-- whole-array fill and copyOf at each, the sixteen scalar models
def w_jdk_arraycopy_i (s : JArrayRef JInt) (sp : JInt) (d : JArrayRef JInt) (dp n : JInt) : JResult (JArrayRef JInt) := Jdk.System.arraycopy s sp d dp n
def w_jdk_arraycopy_j (s : JArrayRef JLong) (sp : JInt) (d : JArrayRef JLong) (dp n : JInt) : JResult (JArrayRef JLong) := Jdk.System.arraycopy s sp d dp n
def w_jdk_arraycopy_b (s : JArrayRef JByte) (sp : JInt) (d : JArrayRef JByte) (dp n : JInt) : JResult (JArrayRef JByte) := Jdk.System.arraycopy s sp d dp n
def w_jdk_arraycopy_s (s : JArrayRef JShort) (sp : JInt) (d : JArrayRef JShort) (dp n : JInt) : JResult (JArrayRef JShort) := Jdk.System.arraycopy s sp d dp n
def w_jdk_arraycopy_c (s : JArrayRef JChar) (sp : JInt) (d : JArrayRef JChar) (dp n : JInt) : JResult (JArrayRef JChar) := Jdk.System.arraycopy s sp d dp n
def w_jdk_arraycopy_z (s : JArrayRef Bool) (sp : JInt) (d : JArrayRef Bool) (dp n : JInt) : JResult (JArrayRef Bool) := Jdk.System.arraycopy s sp d dp n
def w_jdk_abs_i (a : JInt) : JResult JInt := Jdk.Math.abs_i a
def w_jdk_abs_j (a : JLong) : JResult JLong := Jdk.Math.abs_j a
def w_jdk_min_i (a b : JInt) : JResult JInt := Jdk.Math.min_i a b
def w_jdk_min_j (a b : JLong) : JResult JLong := Jdk.Math.min_j a b
def w_jdk_max_i (a b : JInt) : JResult JInt := Jdk.Math.max_i a b
def w_jdk_max_j (a b : JLong) : JResult JLong := Jdk.Math.max_j a b
def w_jdk_integer_nlz (a : JInt) : JResult JInt := Jdk.Integer.numberOfLeadingZeros a
def w_jdk_integer_ntz (a : JInt) : JResult JInt := Jdk.Integer.numberOfTrailingZeros a
def w_jdk_integer_bitcount (a : JInt) : JResult JInt := Jdk.Integer.bitCount a
def w_jdk_integer_rotl (a d : JInt) : JResult JInt := Jdk.Integer.rotateLeft a d
def w_jdk_integer_rotr (a d : JInt) : JResult JInt := Jdk.Integer.rotateRight a d
def w_jdk_long_nlz (a : JLong) : JResult JInt := Jdk.Long.numberOfLeadingZeros a
def w_jdk_long_ntz (a : JLong) : JResult JInt := Jdk.Long.numberOfTrailingZeros a
def w_jdk_long_bitcount (a : JLong) : JResult JInt := Jdk.Long.bitCount a
def w_jdk_long_rotl (a : JLong) (d : JInt) : JResult JLong := Jdk.Long.rotateLeft a d
def w_jdk_long_rotr (a : JLong) (d : JInt) : JResult JLong := Jdk.Long.rotateRight a d
def w_jdk_fill_i (a : JArrayRef JInt) (v : JInt) : JResult (JArrayRef JInt) := Jdk.Arrays.fill_i a v
def w_jdk_fill_j (a : JArrayRef JLong) (v : JLong) : JResult (JArrayRef JLong) := Jdk.Arrays.fill_j a v
def w_jdk_fill_b (a : JArrayRef JByte) (v : JByte) : JResult (JArrayRef JByte) := Jdk.Arrays.fill_b a v
def w_jdk_fill_s (a : JArrayRef JShort) (v : JShort) : JResult (JArrayRef JShort) := Jdk.Arrays.fill_s a v
def w_jdk_fill_c (a : JArrayRef JChar) (v : JChar) : JResult (JArrayRef JChar) := Jdk.Arrays.fill_c a v
def w_jdk_fill_z (a : JArrayRef Bool) (v : Bool) : JResult (JArrayRef Bool) := Jdk.Arrays.fill_z a v
def w_jdk_copyOf_i (a : JArrayRef JInt) (n : JInt) : JResult (JArrayRef JInt) := Jdk.Arrays.copyOf_i a n
def w_jdk_copyOf_j (a : JArrayRef JLong) (n : JInt) : JResult (JArrayRef JLong) := Jdk.Arrays.copyOf_j a n
def w_jdk_copyOf_b (a : JArrayRef JByte) (n : JInt) : JResult (JArrayRef JByte) := Jdk.Arrays.copyOf_b a n
def w_jdk_copyOf_s (a : JArrayRef JShort) (n : JInt) : JResult (JArrayRef JShort) := Jdk.Arrays.copyOf_s a n
def w_jdk_copyOf_c (a : JArrayRef JChar) (n : JInt) : JResult (JArrayRef JChar) := Jdk.Arrays.copyOf_c a n
def w_jdk_copyOf_z (a : JArrayRef Bool) (n : JInt) : JResult (JArrayRef Bool) := Jdk.Arrays.copyOf_z a n
-- the 14 models of M6-T2b (docs/naming.md, "Unsigned boundaries and external rows (M6)"): Integer's four and Long's three unsigned
-- rows, and the seven Kotlin rows in the sixth namespace `Jdk.Kotlin` (module `AchatesExec.Jdk.Kotlin`)
def w_jdk_integer_divu (a b : JInt) : JResult JInt := Jdk.Integer.divideUnsigned a b
def w_jdk_integer_remu (a b : JInt) : JResult JInt := Jdk.Integer.remainderUnsigned a b
def w_jdk_integer_cmpu (a b : JInt) : JResult JInt := Jdk.Integer.compareUnsigned a b
def w_jdk_integer_tolong (a : JInt) : JResult JLong := Jdk.Integer.toUnsignedLong a
def w_jdk_long_divu (a b : JLong) : JResult JLong := Jdk.Long.divideUnsigned a b
def w_jdk_long_remu (a b : JLong) : JResult JLong := Jdk.Long.remainderUnsigned a b
def w_jdk_long_cmpu (a b : JLong) : JResult JInt := Jdk.Long.compareUnsigned a b
def w_jdk_kotlin_uint (a : JInt) : JResult JInt := Jdk.Kotlin.uintConstructor a
def w_jdk_kotlin_ulong (a : JLong) : JResult JLong := Jdk.Kotlin.ulongConstructor a
def w_jdk_kotlin_ubyte (a : JByte) : JResult JByte := Jdk.Kotlin.ubyteConstructor a
def w_jdk_kotlin_ushort (a : JShort) : JResult JShort := Jdk.Kotlin.ushortConstructor a
def w_jdk_kotlin_compare_i (a b : JInt) : JResult JInt := Jdk.Kotlin.compare_i a b
def w_jdk_kotlin_uintCompare (a b : JInt) : JResult JInt := Jdk.Kotlin.uintCompare a b
def w_jdk_kotlin_ulongCompare (a b : JLong) : JResult JInt := Jdk.Kotlin.ulongCompare a b
-- a loop with JDK calls in the form M5-T2c's emitter will write (docs/naming.md, "JDK models (M5)": `_root_.Jdk.<Class>.<model>`,
-- the IR's `check.nonnull` of each array argument as a step, the updated reference rebinding the array): an equal-path arraycopy
-- that shifts the array right by one, `Math.max` of a product with a hash-sized constant stored into the freed cell, then a copy one
-- longer and `Integer.bitCount` of a cell (the Java of it, on the pinned JVM: `loop({1, 2, 3, 4}, 0)` is 17)
def w_loopJdk (a : JArrayRef JInt) (i : JInt) : JResult JInt := do
  if Java.icmpge i 3#32 then
    let n ← Java.arraylength a
    Java.checkNonnull a
    let b ← _root_.Jdk.Arrays.copyOf_i a (Java.iadd n 1#32)
    let x ← Java.iaload b (Java.isub n 1#32)
    let y ← Java.iaload b n
    let z ← Java.iaload b 0#32
    let c ← _root_.Jdk.Integer.bitCount z
    .ok (Java.iadd (Java.iadd x y) c)
  else
    let n ← Java.arraylength a
    Java.checkNonnull a
    Java.checkNonnull a
    let a ← _root_.Jdk.System.arraycopy a 0#32 a 1#32 (Java.isub n 1#32)
    let m ← _root_.Jdk.Math.max_i (Java.imul i 1000000007#32) (Java.ineg i)
    Java.checkNonnull a
    Java.checkIndex a 0#32
    let a' ← Java.iastore a 0#32 m
    w_loopJdk (some a') (Java.iadd i 1#32)
partial_fixpoint
-- a loop with the 14 M6 models in the form the emitter will write (docs/naming.md, "Unsigned boundaries and external rows (M6)": each
-- fallible call bound once with `←`, no divisor guard of its own; `_root_.Jdk.<Class>.<model>`), with products by hash-sized constants
-- and a variable divisor as arguments; the narrow constructors take `toByte`/`toShort` of a Java int and are read back with `ofByte`/
-- `ofShort` (the Java of it, the Kotlin rows called through the pinned kotlin-stdlib 2.4.20 on Temurin 21: `loop(0, 0L)` is
-- -6344960959860003522, `loop(3, -1L)` is 998430276130972284)
def w_loopUnsigned (i : JInt) (acc : JLong) : JResult JLong := do
  if Java.icmpge i 4#32 then .ok acc
  else
    let u ← _root_.Jdk.Kotlin.uintConstructor (Java.imul i 1000000007#32)
    let q ← _root_.Jdk.Integer.divideUnsigned u (Java.iadd i 1#32)
    let r ← _root_.Jdk.Integer.remainderUnsigned (Java.ineg u) 1000000007#32
    let c ← _root_.Jdk.Kotlin.uintCompare q r
    let w ← _root_.Jdk.Integer.toUnsignedLong (Java.iadd q c)
    let v ← _root_.Jdk.Kotlin.ulongConstructor (Java.lmul w (-7046029254386353131#64))
    let d ← _root_.Jdk.Long.divideUnsigned v (Java.i2l (Java.iadd i 2#32))
    let m ← _root_.Jdk.Long.remainderUnsigned (Java.lneg d) (-1#64)
    let k ← _root_.Jdk.Long.compareUnsigned d m
    let s ← _root_.Jdk.Kotlin.compare_i c k
    let t ← _root_.Jdk.Kotlin.ulongCompare acc m
    let b ← _root_.Jdk.Kotlin.ubyteConstructor (Java.toByte (Java.iadd s t))
    let h ← _root_.Jdk.Kotlin.ushortConstructor (Java.toShort (Java.imul i 1000000007#32))
    w_loopUnsigned (Java.iadd i 1#32) (Java.ladd (Java.ladd (Java.lxor acc m) (Java.i2l (Java.ofByte b))) (Java.i2l (Java.ofShort h)))
partial_fixpoint

set_option trace.compiler.ir.result false

#guard Java.idiv (-2147483648#32) (-1#32) == .ok (-2147483648#32)
#guard Java.irem (-2147483648#32) (-1#32) == .ok 0#32
#guard Java.idiv 7#32 0#32 == .throw JExn.arithmeticException
#guard Java.lrem 7#64 0#64 == .throw JExn.arithmeticException
#guard Java.checkDivisor 0#64 == .throw JExn.arithmeticException
#guard Java.checkDivisor 5#32 == .ok ()
#guard Java.iadd 2147483647#32 1#32 == (-2147483648#32)
#guard Java.imul 1000000007#32 1000000007#32 == (-371520463#32)
#guard Java.ishl 1#32 33#32 == 2#32
#guard Java.ishr (-8#32) 33#32 == (-4#32)
#guard Java.iushr (-8#32) 28#32 == 15#32
#guard Java.lshl (-5#64) 67#32 == (-40#64)
#guard Java.lshr (-5#64) 1#32 == (-3#64)
#guard Java.lushr (-1#64) 60#32 == 15#64
#guard Java.i2l (-3#32) == (-3#64)
#guard Java.l2i 4294967299#64 == 3#32
#guard Java.toBool 3#32 == true
#guard Java.toBool 2#32 == false
#guard Java.ofBool true == 1#32
#guard Java.lcmp (-1#64) 1#64 == (-1#32)
#guard Java.icmpge (-1#32) 1#32 == false
#guard w_loop 8#32 0#32 == .ok 1#32
-- the arrays (M3-T2): the fixed points of JVMS 6.5 through the compiled code
def arr3 : JArray JInt := ⟨[10#32, 20#32, 30#32], by decide⟩
#guard Java.iaload (some arr3) 2#32 == .ok 30#32
#guard Java.iaload (some arr3) 3#32 == .throw JExn.arrayIndexOutOfBoundsException
#guard Java.iaload (some arr3) (-1#32) == .throw JExn.arrayIndexOutOfBoundsException
#guard Java.iaload (some arr3) (-2147483648#32) == .throw JExn.arrayIndexOutOfBoundsException
#guard Java.iaload none (-1#32) == .throw JExn.nullPointerException             -- the reference before the index
#guard Java.iastore none 0#32 1#32 == .throw JExn.nullPointerException
#guard Java.iastore (some arr3) 1#32 (-7#32) == .ok ⟨[10#32, -7#32, 30#32], by decide⟩
#guard Java.arraylength (some arr3) == .ok 3#32
#guard Java.arraylength (none : JArrayRef JInt) == .throw JExn.nullPointerException
#guard Java.checkIndex (some arr3) 3#32 == .throw JExn.arrayIndexOutOfBoundsException
#guard Java.checkIndex (none : JArrayRef JInt) 0#32 == .throw JExn.nullPointerException
#guard Java.checkNonnull (none : JArrayRef JInt) == .throw JExn.nullPointerException
#guard Java.isnull (none : JArrayRef JInt) == true
#guard Java.notnull (some arr3) == true
#guard (do let a ← Java.newarrayZ 1#32; let b ← Java.zastore (some a) 0#32 2#32; Java.zaload (some b) 0#32) == .ok 0#32   -- 2 & 1
#guard (do let a ← Java.newarrayZ 1#32; let b ← Java.zastore (some a) 0#32 (-1#32); Java.zaload (some b) 0#32) == .ok 1#32
#guard (do let a ← Java.newarrayB 1#32; let b ← Java.bastore (some a) 0#32 255#32; Java.baload (some b) 0#32) == .ok (-1#32)
#guard (do let a ← Java.newarrayB 1#32; let b ← Java.bastore (some a) 0#32 (-129#32); Java.baload (some b) 0#32) == .ok 127#32
#guard (do let a ← Java.newarrayC 1#32; let b ← Java.castore (some a) 0#32 (-1#32); Java.caload (some b) 0#32) == .ok 65535#32
#guard (do let a ← Java.newarrayS 1#32; let b ← Java.sastore (some a) 0#32 32768#32; Java.saload (some b) 0#32) == .ok (-32768#32)
#guard (do let a ← Java.newarrayJ 1#32; let b ← Java.lastore (some a) 0#32 (-5#64); Java.laload (some b) 0#32) == .ok (-5#64)
#guard Java.newarrayI (-1#32) == .throw JExn.negativeArraySizeException
#guard Java.newarrayI (-2147483648#32) == .throw JExn.negativeArraySizeException
#guard ((·.nElems) <$> Java.newarrayI 0#32) == .ok 0
#guard (show JResult (JArray (JArrayRef JInt)) from Java.multianewarrayI 0#32 [-1#32]) == .throw JExn.negativeArraySizeException
#guard (show JResult (JArray (JArrayRef JInt)) from Java.multianewarrayI (-1#32) [0#32]) == .throw JExn.negativeArraySizeException
#guard ((fun (m : JArray (JArrayRef JInt)) => (m.nElems, m.val.map (·.map (·.nElems)))) <$> (show JResult (JArray (JArrayRef JInt)) from Java.multianewarrayI 2#32 [3#32])) == .ok (2, [some 3, some 3])
#guard ((fun (m : JArray (JArrayRef JInt)) => m.val.map (·.map (·.nElems))) <$> (show JResult (JArray (JArrayRef JInt)) from Java.multianewarrayI 2#32 [0#32])) == .ok [some 0, some 0]
#guard (do let m ← (show JResult (JArray (JArrayRef JInt)) from Java.multianewarrayI 2#32 [3#32]); let r ← Java.aaload (some m) 1#32; Java.iaload r 2#32) == .ok 0#32
#guard (do let m ← (show JResult (JArray (JArrayRef JInt)) from Java.multianewarrayI 2#32 [3#32]); let r ← Java.aaload (some m) 1#32; Java.iaload r 3#32) == .throw JExn.arrayIndexOutOfBoundsException
#guard (do let m ← (show JResult (JArray (JArrayRef JInt)) from Java.multianewarrayI 2#32 [3#32]); let r ← Java.aaload (some m) 2#32; Java.iaload r 0#32) == .throw JExn.arrayIndexOutOfBoundsException
#guard (do let m ← (show JResult (JArray (JArrayRef JInt)) from Java.multianewarrayI 1#32 [1#32]); let m' ← Java.aastore (some m) 0#32 none; let r ← Java.aaload (some m') 0#32; Java.iaload r 0#32) == .throw JExn.nullPointerException
#guard Java.i2b 128#32 == (-128#32)
#guard Java.i2b (-129#32) == 127#32
#guard Java.i2s 32768#32 == (-32768#32)
#guard Java.i2c (-1#32) == 65535#32
#guard Java.i2c (-32768#32) == 32768#32
#guard Java.toByte 200#32 == 0xC8#8
#guard Java.ofByte 0xC8#8 == (-56#32)
#guard Java.toShort 40000#32 == 0x9C40#16
#guard Java.ofShort 0x9C40#16 == (-25536#32)
#guard Java.toChar (-1#32) == 0xFFFF#16
#guard Java.ofChar 0xFFFF#16 == 65535#32
#guard w_loopArr (some arr3) 1000000#32 1#32 == .ok 61#32   -- s = 1 + 10 + 20 + 30 after the three steps, stored into row 1 of the 2-d array and read back
#guard w_map [1#32, 2#32] == [2#32, 3#32]

-- the fields (M4-T1e): the JVMS's and the pinned JVM's fixed points through the compiled code (docs/notes/ir-spec-m4.md section 2)
#guard w_getfield none == .throw JExn.nullPointerException
#guard w_getfieldZ none == .throw JExn.nullPointerException
#guard w_putfield none 7#32 == .throw JExn.nullPointerException
#guard w_putfieldC none (-1#32) == .throw JExn.nullPointerException
#guard w_getfield (some {}) == .ok 0#32
#guard w_getfieldL (some {}) == .ok 0#64
#guard w_getfieldA (some {}) == .ok none
#guard w_getfieldZ (some {}) == .ok 0#32
#guard w_getfieldB (some { b := 0x80#8 }) == .ok (-128#32)
#guard w_getfieldS (some { s := 0xFFFF#16 }) == .ok (-1#32)
#guard w_getfieldC (some { c := 0xFFFF#16 }) == .ok 65535#32
#guard w_getfieldZ (some { z := true }) == .ok 1#32
#guard (do let o ← w_putfieldZ (some {}) 2#32; w_getfieldZ (some o)) == .ok 0#32      -- 2 & 1
#guard (do let o ← w_putfieldZ (some {}) 3#32; w_getfieldZ (some o)) == .ok 1#32
#guard (do let o ← w_putfieldZ (some {}) (-1#32); w_getfieldZ (some o)) == .ok 1#32
#guard (do let o ← w_putfieldB (some {}) 300#32; w_getfieldB (some o)) == .ok 44#32
#guard (do let o ← w_putfieldB (some {}) 128#32; w_getfieldB (some o)) == .ok (-128#32)
#guard (do let o ← w_putfieldB (some {}) (-129#32); w_getfieldB (some o)) == .ok 127#32
#guard (do let o ← w_putfieldS (some {}) 32768#32; w_getfieldS (some o)) == .ok (-32768#32)
#guard (do let o ← w_putfieldS (some {}) (-32769#32); w_getfieldS (some o)) == .ok 32767#32
#guard (do let o ← w_putfieldC (some {}) (-1#32); w_getfieldC (some o)) == .ok 65535#32
#guard (do let o ← w_putfieldC (some {}) (-129#32); w_getfieldC (some o)) == .ok 65407#32
#guard (do let o ← w_putfieldC (some {}) 65536#32; w_getfieldC (some o)) == .ok 0#32
#guard (do let o ← w_putfield (some {}) (-5#32); w_getfield (some o)) == .ok (-5#32)
#guard (do let o ← w_putfieldL (some {}) (-9223372036854775808#64); w_getfieldL (some o)) == .ok (-9223372036854775808#64)
#guard (do let o ← w_putfieldA (some {}) (some arr3); let a ← w_getfieldA (some o); Java.iaload a 2#32) == .ok 30#32
#guard (do let o ← w_putfieldB (some { s := 9#16 }) 1#32; w_getfieldS (some o)) == .ok 9#32     -- the frame: another field stays
#guard w_putfield (some { i := 3#32 }) 4#32 == .ok { i := 4#32 }
#guard w_loopObj (some {}) 3000000#32 == .ok (Java.iadd 3000000#32 (Java.i2b (Java.imul 2000000#32 1000000007#32)))
#guard w_loopObj none 0#32 == .throw JExn.nullPointerException
#guard w_mapObj [some { b := 0xFF#8 }, none] == [.ok (-1#32), .throw JExn.nullPointerException]
-- the JDK models (M5-T2b): fixed points of the API and of the pinned JVM through the compiled code (each value below is the pinned
-- JVM's, from the Java of each line run on Temurin 21; review/M5-T2b compares every model with the JVM on many more inputs)
#guard w_jdk_abs_i (-2147483648#32) == .ok (-2147483648#32)
#guard w_jdk_abs_j (-9223372036854775808#64) == .ok (-9223372036854775808#64)
#guard w_jdk_min_i (-1#32) 1#32 == .ok (-1#32)
#guard w_jdk_max_j (-1#64) 1#64 == .ok 1#64
#guard w_jdk_integer_rotl 1#32 (-1#32) == .ok (-2147483648#32)
#guard w_jdk_long_rotr 1#64 (-1#32) == .ok 2#64
#guard w_jdk_long_nlz 0#64 == .ok 64#32
#guard w_jdk_integer_ntz (-2147483648#32) == .ok 31#32
#guard w_jdk_long_bitcount (-1#64) == .ok 64#32
def arr3b : JArray JInt := ⟨[7#32, 8#32, 9#32], by decide⟩
#guard w_jdk_arraycopy_i (some arr3b) 1#32 (some arr3b) 0#32 2#32 == .ok (some ⟨[8#32, 9#32, 9#32], by decide⟩)   -- one array, left
#guard w_jdk_arraycopy_i (some arr3b) 0#32 (some arr3b) 1#32 2#32 == .ok (some ⟨[7#32, 7#32, 8#32], by decide⟩)   -- one array, right
#guard w_jdk_arraycopy_i (some arr3b) 1#32 (some arr3b) 0#32 2147483647#32 == .throw JExn.arrayIndexOutOfBoundsException
#guard w_jdk_arraycopy_i none (-1#32) (some arr3b) 5#32 (-1#32) == .throw JExn.nullPointerException   -- null before every range
#guard w_jdk_arraycopy_i (some arr3b) (-1#32) none 5#32 (-1#32) == .throw JExn.nullPointerException
#guard w_jdk_arraycopy_i (some arr3b) 3#32 (some arr3b) 3#32 0#32 == .ok (some arr3b)                       -- length 0 at the end
#guard w_jdk_arraycopy_i (some arr3b) 4#32 (some arr3b) 0#32 0#32 == .throw JExn.arrayIndexOutOfBoundsException
#guard w_jdk_copyOf_i none (-1#32) == .throw JExn.nullPointerException                                   -- null before the length
#guard w_jdk_copyOf_i (some arr3b) (-1#32) == .throw JExn.negativeArraySizeException
#guard w_jdk_copyOf_z (some ⟨[true], by decide⟩) 3#32 == .ok (some ⟨[true, false, false], by decide⟩)
#guard w_jdk_fill_b none 1#8 == .throw JExn.nullPointerException
#guard w_loopJdk (some ⟨[1#32, 2#32, 3#32, 4#32], by decide⟩) 0#32 == .ok 17#32
-- the 14 models of M6-T2b: fixed points of the pinned JVM and of the pinned kotlin-stdlib 2.4.20 through the compiled code (each value the
-- JVM's, from a call of the row itself on Temurin 21; round 1's set compares every model with the JVM on many more inputs)
#guard w_jdk_integer_divu (-1#32) 2#32 == .ok 2147483647#32
#guard w_jdk_integer_divu (-2147483648#32) (-1#32) == .ok 0#32
#guard w_jdk_integer_divu 7#32 0#32 == .throw JExn.arithmeticException
#guard w_jdk_integer_remu (-1#32) 10#32 == .ok 5#32
#guard w_jdk_integer_remu (-2147483648#32) (-1#32) == .ok (-2147483648#32)
#guard w_jdk_integer_remu 7#32 0#32 == .throw JExn.arithmeticException
#guard w_jdk_integer_cmpu (-1#32) 1#32 == .ok 1#32
#guard w_jdk_integer_cmpu 0#32 (-2147483648#32) == .ok (-1#32)
#guard w_jdk_integer_cmpu 5#32 5#32 == .ok 0#32
#guard w_jdk_integer_tolong (-1#32) == .ok 4294967295#64
#guard w_jdk_integer_tolong (-2147483648#32) == .ok 2147483648#64
#guard w_jdk_long_divu (-1#64) 2#64 == .ok 9223372036854775807#64
#guard w_jdk_long_divu (-9223372036854775808#64) (-1#64) == .ok 0#64
#guard w_jdk_long_divu 7#64 0#64 == .throw JExn.arithmeticException
#guard w_jdk_long_remu (-1#64) 10#64 == .ok 5#64
#guard w_jdk_long_remu 5#64 0#64 == .throw JExn.arithmeticException
#guard w_jdk_long_cmpu (-1#64) 0#64 == .ok 1#32
#guard w_jdk_long_cmpu 9223372036854775807#64 (-9223372036854775808#64) == .ok (-1#32)
#guard w_jdk_kotlin_uint (-1#32) == .ok (-1#32)
#guard w_jdk_kotlin_ulong (-9223372036854775808#64) == .ok (-9223372036854775808#64)
#guard w_jdk_kotlin_ubyte (-128#8) == .ok (-128#8)
#guard w_jdk_kotlin_ushort (-1#16) == .ok (-1#16)
#guard w_jdk_kotlin_compare_i (-1#32) 1#32 == .ok (-1#32)                                              -- signed
#guard w_jdk_kotlin_compare_i 2147483647#32 (-2147483648#32) == .ok 1#32
#guard w_jdk_kotlin_uintCompare (-1#32) 1#32 == .ok 1#32                                               -- unsigned
#guard w_jdk_kotlin_uintCompare 2147483647#32 (-2147483648#32) == .ok (-1#32)
#guard w_jdk_kotlin_ulongCompare (-9223372036854775808#64) 9223372036854775807#64 == .ok 1#32
#guard w_jdk_kotlin_ulongCompare 0#64 (-1#64) == .ok (-1#32)
#guard w_jdk_kotlin_ulongCompare 9#64 9#64 == .ok 0#32
#guard w_loopUnsigned 0#32 0#64 == .ok (-6344960959860003522#64)
#guard w_loopUnsigned 3#32 (-1#64) == .ok 998430276130972284#64
#eval IO.println "M3-D2spike Compiled: guards ok"
