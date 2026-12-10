import AchatesExec.Sem
open Sem Sem.Ir

/-!
F1 (review of M12-T3, round 1). The extracted constants of `Z`, `B`, `S` and `C` and of arrays of them
(ir-spec 2.7: "Descriptors are `Z B S C I J` or an array of one of them"; a scalar record's `value` is
`"0"`/`"1"` for `Z`, −128…127 for `B`, −32768…32767 for `S`, 0…65535 for `C`) have a slot value in the
semantics (ir-spec section 4, "Statics": "a slot per field triple in `constants`: a scalar value or an
array identity"; design note m12-t1 section 8: "the statics from `constants`"), and `Sem.entry` runs
every method of a document that holds one.

The terms are the goldens' methods, transcribed:
- `tests/fixtures/expected/ir/javac/java/spec/StaticTableScalar.ir.json` (source
  `tests/fixtures/java/spec/StaticTableScalar.java`, ACCEPTED with `extracted_constants`), and
- `tests/fixtures/expected/ir/kotlinc/kotlin/spec/StaticTableByte.ir.json`'s `at(I)I`
  (source `tests/fixtures/kotlin/spec/StaticTableByte.kt`, ACCEPTED with `extracted_constants`).
The JVM's values are the records' (2.7: "the values reflection reads after initialization");
`run.sh` checks the Java class's on the JVM. Every `#guard` must hold; the file must print nothing.
-/

namespace ReviewM12T3.F1

def K : String := "spec.StaticTableScalar"

def narrowRead (name : String) (t : Ty) (op : String) : Method := {
  id := K ++ "#" ++ name.toLower ++ "()" ++ t.descriptor
  ret := ⟨t, false, false⟩
  locals := [⟨"t1", .I⟩]
  body := [.assign "t1" (.load (.static K name t)), .ret (some (.conv op (.load (.local "t1"))))] }

def iM : Method := {
  id := K ++ "#i()I"
  ret := ⟨.I, false, false⟩
  locals := [⟨"t1", .I⟩]
  body := [.assign "t1" (.load (.static K "I" .I)), .ret (some (.load (.local "t1")))] }

def widenedM : Method := {
  id := K ++ "#widened()I"
  ret := ⟨.I, false, false⟩
  locals := [⟨"t1", .I⟩, ⟨"t2", .I⟩]
  body := [.assign "t1" (.load (.static K "B" .B)), .assign "t2" (.load (.static K "S" .S)),
    .ret (some (.binop "iadd" (.binop "imul" (.load (.local "t1")) (.const .I "1000")) (.load (.local "t2"))))] }

def doc : Doc := {
  methods := [.lifted (narrowRead "B" .B "toByte"), .lifted (narrowRead "C" .C "toChar"), .lifted iM,
    .lifted (narrowRead "S" .S "toShort"), .lifted widenedM, .lifted (narrowRead "Z" .Z "toBool")]
  constants := [.scalar K "B" .B "-100", .scalar K "C" .C "65000", .scalar K "I" .I "123456789",
    .scalar K "J" .J "-1099511627779", .scalar K "S" .S "-30000", .scalar K "Z" .Z "1"] }

/-- The slots the JVM holds after `<clinit>` (the records' values, by the descriptor's value kind:
`Sem.readPlace` reads a `B` slot only when it holds a `byte`, ir-spec section 1's table). -/
def jvmSlots : Statics := [
  (⟨K, "B", .B⟩, .byte (BitVec.ofInt 8 (-100))), (⟨K, "C", .C⟩, .char (BitVec.ofNat 16 65000)),
  (⟨K, "I", .I⟩, .int (BitVec.ofInt 32 123456789)), (⟨K, "J", .J⟩, .long (BitVec.ofInt 64 (-1099511627779))),
  (⟨K, "S", .S⟩, .short (BitVec.ofInt 16 (-30000))), (⟨K, "Z", .Z⟩, .bool true)]

def noArgs : String := "{\"v\":\"achates-value/0.1\",\"args\":[]}"

def entryOut (d : Doc) (id line : String) : String :=
  match Sem.entry d id [] line with
  | .ok s => s
  | .error e => "error: " ++ e.detail

def rawOut (d : Doc) (id : String) (args : List Val) (h : Heap) (st : Statics) : Option Val :=
  match run d id args h st with
  | .ok (.fine (_, _, v)) => v
  | _ => none

-- Control: the raw semantics on the JVM's slots gives the JVM's results (this part holds on the branch).
#guard rawOut doc (K ++ "#b()B") [] {} jvmSlots == some (.byte (BitVec.ofInt 8 (-100)))
#guard rawOut doc (K ++ "#c()C") [] {} jvmSlots == some (.char (BitVec.ofNat 16 65000))
#guard rawOut doc (K ++ "#s()S") [] {} jvmSlots == some (.short (BitVec.ofInt 16 (-30000)))
#guard rawOut doc (K ++ "#z()Z") [] {} jvmSlots == some (.bool true)
#guard rawOut doc (K ++ "#i()I") [] {} jvmSlots == some (.int (BitVec.ofInt 32 123456789))
#guard rawOut doc (K ++ "#widened()I") [] {} jvmSlots == some (.int (BitVec.ofInt 32 (-130000)))

-- The library's statics from `constants` are the JVM's slots (design note section 8; this holds the
-- word `extracted_constants` "by construction" there, section 5's reading of the same records).
#guard ((constantSlots doc).run {}).map Prod.fst == some jvmSlots

-- The executable entry runs every method of the document, and gives the JVM's results.
#guard entryOut doc (K ++ "#b()B") noArgs == Bridge.encodeOutcome (.ok (some (.byte (BitVec.ofInt 8 (-100)))) [])
#guard entryOut doc (K ++ "#c()C") noArgs == Bridge.encodeOutcome (.ok (some (.char (BitVec.ofNat 16 65000))) [])
#guard entryOut doc (K ++ "#s()S") noArgs == Bridge.encodeOutcome (.ok (some (.short (BitVec.ofInt 16 (-30000)))) [])
#guard entryOut doc (K ++ "#z()Z") noArgs == Bridge.encodeOutcome (.ok (some (.bool true)) [])
#guard entryOut doc (K ++ "#i()I") noArgs == Bridge.encodeOutcome (.ok (some (.int (BitVec.ofInt 32 123456789))) [])
#guard entryOut doc (K ++ "#widened()I") noArgs == Bridge.encodeOutcome (.ok (some (.int (BitVec.ofInt 32 (-130000)))) [])

/-! The Kotlin byte table: an array record of a `[B` field. -/

def T : String := "spec.StaticTableByteKt"

def atM : Method := {
  id := T ++ "#at(I)I"
  params := [⟨"i", .I, false, false, .ordinary⟩]
  ret := ⟨.I, false, false⟩
  locals := [⟨"t1", .arr .B⟩, ⟨"t2", .I⟩]
  body := [.assign "t1" (.load (.static T "TABLE" (.arr .B))),
    .checkNonnull (.local "t1"),
    .checkIndex (.local "t1") (.load (.local "i")),
    .assign "t2" (.load (.elem (.local "t1") (.load (.local "i")))),
    .ret (some (.load (.local "t2")))] }

def docT : Doc := {
  methods := [.lifted atM]
  constants := [.array T "TABLE" (.arr .B) 0
    [⟨0, .arr .B, [.scalar "-128", .scalar "127", .scalar "-1", .scalar "0", .scalar "100", .scalar "-56"]⟩]] }

def table : Heap := ⟨1, [(0, .arr .B (.b ⟨[BitVec.ofInt 8 (-128), 127, BitVec.ofInt 8 (-1), 0, 100, BitVec.ofInt 8 (-56)], by decide⟩))]⟩

def arg (i : Int) : String := "{\"v\":\"achates-value/0.1\",\"args\":[" ++ toString i ++ "]}"

-- Control: the raw semantics on the JVM's table.
#guard rawOut docT (T ++ "#at(I)I") [.int 0] table [(⟨T, "TABLE", .arr .B⟩, .ref (some 0))] == some (.int (BitVec.ofInt 32 (-128)))
#guard rawOut docT (T ++ "#at(I)I") [.int 5] table [(⟨T, "TABLE", .arr .B⟩, .ref (some 0))] == some (.int (BitVec.ofInt 32 (-56)))

-- The executable entry allocates the table and gives the JVM's results.
#guard ((constantSlots docT).run {}).isSome
#guard entryOut docT (T ++ "#at(I)I") (arg 0) == Bridge.encodeOutcome (.ok (some (.int (BitVec.ofInt 32 (-128)))) [])
#guard entryOut docT (T ++ "#at(I)I") (arg 5) == Bridge.encodeOutcome (.ok (some (.int (BitVec.ofInt 32 (-56)))) [])
#guard entryOut docT (T ++ "#at(I)I") (arg 6) == Bridge.encodeOutcome (.throw "java.lang.ArrayIndexOutOfBoundsException")

end ReviewM12T3.F1
