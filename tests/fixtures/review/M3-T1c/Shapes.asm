// achates-fixture
// source: promoted:review-M3-T1c
// feature: Shapes
// compilers: assembler
// milestone: M3
// verdict: REJECT
// evidence: none
// method: arrayResultCycle(I)I
// milestone: M4
// reason: IRREDUCIBLE_CFG
// method: intResultCycle(I)I
// reason: IRREDUCIBLE_CFG
// method: objectStoredCycle(I)I
// reason: UNSUPPORTED_INSN:astore, UNSUPPORTED_INSN:pop, UNKNOWN_EXTERNAL
// method: objectStoredReducible(I)I
// reason: UNKNOWN_EXTERNAL
// method: floatPoppedCycle(I)I
// reason: IRREDUCIBLE_CFG, UNKNOWN_EXTERNAL
// method: rowOfObjectsCycle(I)I
// reason: IRREDUCIBLE_CFG, UNKNOWN_EXTERNAL
// method: nullArgCycle(I)I
// milestone: M4
// reason: IRREDUCIBLE_CFG
// method: arrayArgReducible([II)I
// milestone: M4
// verdict: ACCEPT
// evidence: diff+monitor
// method: doubleResultCycle(I)I
// reason: IRREDUCIBLE_CFG, UNKNOWN_EXTERNAL
// method: objectAtJoin(I)I
// reason: UNSUPPORTED_INSN:iinc, UNSUPPORTED_INSN:iload, UNKNOWN_EXTERNAL
// method: arrayStoredCycle(I)I
// milestone: M4
// reason: IRREDUCIBLE_CFG
// method: floatPopBlockCycle(I)I
// reason: UNSUPPORTED_INSN:pop, UNKNOWN_EXTERNAL

; Reviewer fixture (M3-T1c, item 3 of the request: the shape of L19 and 13.2's offset). Each method calls a callee that has no model and
; holds its result across a cycle that two blocks enter, so that IRREDUCIBLE_CFG names the lowest block of the cycle (13.2); the
; same graph with a modelable callee (intResultCycle) gives the same offset without the UNKNOWN_EXTERNAL. The callee's result is an
; array (held as an entry; in arrayStoredCycle a block S of the cycle holds its astore alone, so S is the lowest block of the cycle
; and 13.2 names S's offset), a class (opaque: its astore writes nothing; a block S that held only that astore would be trivial, L19:
; "the blocks that have no statement, which threading drops, are then the ones that the translation would give if the callees had
; models", but a class on the stack at the start of S is the stack-entry row of step 3 (UNSUPPORTED_INSN:astore at S, :pop at the
; other block it enters), so no shape is asked: objectStoredCycle; a float at a block's start likewise: floatPopBlockCycle, :pop),
; a float popped by the next instruction (the call statement stands, the block is not trivial), an
; array of classes read by aaload (three statements over the stand-in), a double (two words, popped by pop2), and a null entry as an
; argument. objectStoredReducible and arrayArgReducible: the same calls in a reducible graph give UNKNOWN_EXTERNAL alone. objectAtJoin:
; a class result held into a join is the stack-entry row (UNSUPPORTED_INSN at the join's first instruction) beside UNKNOWN_EXTERNAL,
; and no IRREDUCIBLE_CFG (the type rows fire first, step 3). From M4 (M4-T2a step 3) L19 takes arr(I)[I and takes([I)I: they are in M*,
; so arrayResultCycle, nullArgCycle and arrayStoredCycle are IRREDUCIBLE_CFG alone, at the offsets the shape gave, and arrayArgReducible
; is modeled (its call passes the parameter's array to a callee that reads nothing).
.class review/Shapes 52
.method public static arr (I)[I
  iload 0
  newarray int
  areturn
.end
.method public static num (I)I
  iload 0
  ireturn
.end
.method public static obj (I)Ljava/lang/Object;
  aconst_null
  areturn
.end
.method public static flt (I)F
  fconst_1
  freturn
.end
.method public static dbl (I)D
  dconst_1
  dreturn
.end
.method public static rows (I)[Ljava/lang/String;
  aconst_null
  areturn
.end
.method public static takes ([I)I
  iconst_0
  ireturn
.end
.method public static arrayResultCycle (I)I
  iload 0
  invokestatic review/Shapes arr (I)[I
  astore 1
  iload 0
  ifeq B
A:
  iinc 0 -1
  iload 0
  ifle E
B:
  iinc 0 -2
  iload 0
  ifgt A
E:
  aload 1
  arraylength
  ireturn
.end
.method public static intResultCycle (I)I
  iload 0
  invokestatic review/Shapes num (I)I
  istore 1
  iload 0
  ifeq B
A:
  iinc 0 -1
  iload 0
  ifle E
B:
  iinc 0 -2
  iload 0
  ifgt A
E:
  iload 1
  ireturn
.end
.method public static objectStoredCycle (I)I
  iload 0
  ifeq B
  iload 0
  invokestatic review/Shapes obj (I)Ljava/lang/Object;
  goto S
S:
  astore 1
  goto A
A:
  iinc 0 -1
  iload 0
  ifle E
B:
  iinc 0 -2
  iload 0
  invokestatic review/Shapes obj (I)Ljava/lang/Object;
  iload 0
  ifgt S
  pop
E:
  iload 0
  ireturn
.end
.method public static arrayStoredCycle (I)I
  iload 0
  ifeq B
  iload 0
  invokestatic review/Shapes arr (I)[I
  goto S
S:
  astore 1
  goto A
A:
  iinc 0 -1
  iload 0
  ifle E
B:
  iinc 0 -2
  iload 0
  invokestatic review/Shapes arr (I)[I
  iload 0
  ifgt S
  pop
E:
  iload 0
  ireturn
.end
.method public static floatPopBlockCycle (I)I
  iload 0
  ifeq B
  iload 0
  invokestatic review/Shapes flt (I)F
  goto S
S:
  pop
  goto A
A:
  iinc 0 -1
  iload 0
  ifle E
B:
  iinc 0 -2
  iload 0
  invokestatic review/Shapes flt (I)F
  iload 0
  ifgt S
  pop
E:
  iload 0
  ireturn
.end
.method public static objectStoredReducible (I)I
  iload 0
  invokestatic review/Shapes obj (I)Ljava/lang/Object;
  astore 1
  iload 0
  ifeq E
  iinc 0 -1
E:
  iload 0
  ireturn
.end
.method public static floatPoppedCycle (I)I
  iload 0
  ifeq B
A:
  iload 0
  invokestatic review/Shapes flt (I)F
  pop
  iinc 0 -1
  iload 0
  ifle E
B:
  iinc 0 -2
  iload 0
  ifgt A
E:
  iload 0
  ireturn
.end
.method public static rowOfObjectsCycle (I)I
  iload 0
  ifeq B
A:
  iload 0
  invokestatic review/Shapes rows (I)[Ljava/lang/String;
  iconst_0
  aaload
  pop
  iinc 0 -1
  iload 0
  ifle E
B:
  iinc 0 -2
  iload 0
  ifgt A
E:
  iload 0
  ireturn
.end
.method public static nullArgCycle (I)I
  iload 0
  ifeq B
A:
  aconst_null
  invokestatic review/Shapes takes ([I)I
  pop
  iinc 0 -1
  iload 0
  ifle E
B:
  iinc 0 -2
  iload 0
  ifgt A
E:
  iload 0
  ireturn
.end
.method public static arrayArgReducible ([II)I
  aload 0
  invokestatic review/Shapes takes ([I)I
  iload 1
  iadd
  ireturn
.end
.method public static doubleResultCycle (I)I
  iload 0
  ifeq B
A:
  iload 0
  invokestatic review/Shapes dbl (I)D
  pop2
  iinc 0 -1
  iload 0
  ifle E
B:
  iinc 0 -2
  iload 0
  ifgt A
E:
  iload 0
  ireturn
.end
.method public static objectAtJoin (I)I
  iload 0
  invokestatic review/Shapes obj (I)Ljava/lang/Object;
  iload 0
  ifeq J
  iinc 0 1
J:
  iload 0
  swap
  pop
  ireturn
.end
