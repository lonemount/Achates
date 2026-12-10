// Reviewer fixture of review/M2-T2b, filed unmarked by the C1-S2-f4 reviewer step, round 2 (the set's own; no golden of the product)
// claim: nullEntryNopBlock(II)[I outside
// claim: nullEntryRefusedWithout(II)I outside
// claim: typeRowNamesNop(II)I outside
// claim: exceptionEntryAtNopBlock(I)I outside
// claim: nullStoreReadsNopFrame(I)I outside
// claim: lvtLocalAfterNop(I)I outside
// claim: lvtParamAfterNop(I)I outside
// claim: handlerRangeWithNop(II)I outside
// claim: refAwayFromNops(I)I outside
// claim: floatAtNopBlock(II)I outside
// claim: g()F outside
// claim: lvtLocalNamedTemp(I)I outside
// claim: selfCallOnce(I)I outside

; L21's fourth sub-bullet, "Elsewhere the record can differ, and both forms are sound" (C1-S2-f4, round 2): one method for each
; difference the text names outside the class (i) to (iii); round 3 adds two that round 2's (iii) read inside (refAwayFromNops,
; floatAtNopBlock and its callee g); round 4 adds two that only a round-4 clause leaves out (lvtLocalNamedTemp by (ii), selfCallOnce
; by (iv)), which round 3's class read inside. `// claim:` is what the reviewer read from the text for each method;
; tools/Klass.java must read the same from the class with its nops. No equality is asked of the two forms: each is judged whole,
; expected/NopOutside.ir.json the document with the nops and expected/NopOutside.bare.ir.json the one without (Nop.stripped), each
; derived by hand from the texts (README, "NopOutside"), and the product must equal both byte for byte.
; `;@line`, `;@var` and `;@catch` are the set's debug directives (tools/Nop.java `debug`): a LineNumberTable entry on the next
; instruction, a LocalVariableTable entry between two labels, an exception-table entry. Offsets below are those with the nops.
.class review/NopOutside 52

; F1 (round 1), outside (iii): a block of nops alone (N, 22) entered with a null entry to which K's frame gives [I. With the nop N
; flushes `s0 := null` at the nop's line 15; without it the two predecessors that push null flush it each (lines 12 and 13).
.method public static nullEntryNopBlock (II)[I
;@line 10
  iload_0
  ifeq A
;@line 11
  iload_1
  ifeq P2
;@line 12
  aconst_null
  goto N
P2:
;@line 13
  aconst_null
  goto N
A:
;@line 14
  iconst_1
  newarray int
  goto K
N:
;@line 15
  nop
K:
;@line 16
  areturn
.end

; F1d (round 1), outside (iii): P (7..10) ends with a null, its successors N (a nop, null) and J ([J). With the nop P flushes
; for [J and N for [I: lifted. Without it P's successors give [I and [J: refused, UNSUPPORTED_INSN:iflt (L15's exit row).
.method public static nullEntryRefusedWithout (II)I
  iload_0
  ifeq A
  iload_1
  ifeq B
  aconst_null
  iload_1
  iflt N
J:
  astore_3
  iload_0
  ireturn
B:
  iconst_1
  newarray long
  goto J
A:
  iconst_1
  newarray int
  goto K
N:
  nop
K:
  astore_2
  iload_1
  ireturn
.end

; F2 (round 1), outside (iii): [I and [J join at M, which starts with a nop: L15's entry row names the nop with it, the pop without.
.method public static typeRowNamesNop (II)I
  iload_0
  ifeq A
  iconst_1
  newarray int
  goto M
A:
  iconst_1
  newarray long
M:
  nop
  pop
  iload_1
  ireturn
.end

; F2b (round 1), outside (iii): two exception entries on the stack at the end of block 0 and at the start and end of the nop blocks
; (L35's row): with the nops ifeq, nop, nop and athrow; without them ifeq, invokespecial and athrow.
.method public static exceptionEntryAtNopBlock (I)I
  new java/lang/IllegalStateException
  dup
  iload_0
  ifeq M
  nop
M:
  nop
  invokespecial java/lang/IllegalStateException <init> ()V
  athrow
.end

; The note's section 13, L22's store of null, outside (iii): slot 1 holds [I at the nop that ends its block (9), [J at the goto
; (18), and the type of neither at L. With the nop the store of null at L finds two array types (refused, UNSUPPORTED_INSN:astore);
; without it only [J: `l1_1 := null`.
.method public static nullStoreReadsNopFrame (I)I
  iload_0
  ifeq A
  iconst_1
  newarray int
  astore_1
  nop
L:
  aconst_null
  astore_1
  iload_0
  ireturn
A:
  iconst_1
  newarray long
  astore_1
  goto L
.end

; The note's section 13, 2.5's local, outside (ii): the entry x of slot 1 starts after the nop that follows the store at 1. With
; the nop the local is l1, without it x.
.method public static lvtLocalAfterNop (I)I
;@var 1 x I S E
  iconst_5
  istore_1
  nop
S:
  iload_1
  iload_0
  iadd
  ireturn
E:
.end

; The note's section 13, 2.5's parameter, outside (ii): the entry a of slot 0 starts after the nop that opens the code. With the
; nop the parameter is p0, without it a. The line at offset 0 (30, which both forms give the return) puts a label there: the M2-T1a
; review's Relift2 reads "the entry that starts at offset 0" as the entry at the first label of ASM's list (README, NopOutside).
.method public static lvtParamAfterNop (I)I
;@var 0 a I S E
;@line 30
  nop
S:
  iload_0
  ireturn
E:
.end

; A handler whose range holds a nop among other instructions, outside (i): refused EXCEPTION_HANDLER either way, at its handler_pc
; (5 with the nop, 4 without), and no other reason (step 1 finds nothing else; steps 2 and 3 do not run).
.method public static handlerRangeWithNop (II)I
;@catch java/lang/ArithmeticException S E H
S:
  iload_0
  nop
  iload_1
  idiv
E:
  ireturn
H:
  pop
  iconst_0
  ireturn
.end

; Round 3, outside (iii): a [I on the stack at the arraylength (7), away from the nop at A (9), which starts a block whose frame
; holds an int alone. Round 2's (iii) (references at the nops of a block's edge only) read it inside. Both forms are lifted alike.
.method public static refAwayFromNops (I)I
  iload_0
  ifeq A
  iconst_2
  newarray int
  arraylength
  istore_0
A:
  nop
  iload_0
  ireturn
.end

; Round 3, outside (iii): F4's shape (the round-2 review), a float at a nop that starts a block (M, 13), the result of g, which has
; no model (FLOAT:F). The method is asked step 3 on L19's form: L15's entry row names the nop with it, the pop without.
.method public static floatAtNopBlock (II)I
  iload_0
  ifeq A
  invokestatic review/NopOutside g ()F
  goto M
A:
  invokestatic review/NopOutside g ()F
M:
  nop
  pop
  iload_1
  ireturn
.end

; Round 3, outside (iii) (a float on the stack at the freturn; round 2's (iii) read it inside, having no nop): refused both ways.
.method public static g ()F
  fconst_0
  freturn
.end

; Round 4, outside only by (ii)'s second clause: the LocalVariableTable names slot 1 t1, a temporary's form (2.5). With the nop the
; call is case 3's `assign(t1, call)`, so the local, needed at the istore_1 and named t1 by the entry that starts at S, is t1_1
; (2.5's Unique step; the C1-S2-f4 review's F7); without it the call is the statement `call` and the local is t1. Its callee
; (lvtLocalAfterNop) is lifted both ways.
.method public static lvtLocalNamedTemp (I)I
;@var 1 t1 I S E
  iload_0
  invokestatic review/NopOutside lvtLocalAfterNop (I)I
  nop
  pop
  iconst_5
  istore_1
S:
  iload_1
  ireturn
E:
.end

; Round 4, outside only by (iv)'s first clause: the call reaches the method itself. No case changes its verdict, so both forms are
; the same lifted record: `if (p0 >= 0) { return p0 }` (13.5, row 4: the taken arm is not larger), then `t1 := selfCallOnce(p0 >>> 1)`
; and `return t1` (the call's next instruction is the nop, or the ireturn: not a pop either way). It ends on every input: p0 >>> 1
; is not negative.
.method public static selfCallOnce (I)I
  iload_0
  ifge P
  iload_0
  iconst_1
  iushr
  invokestatic review/NopOutside selfCallOnce (I)I
  nop
  ireturn
P:
  iload_0
  ireturn
.end
