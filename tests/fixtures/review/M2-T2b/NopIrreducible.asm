// achates-fixture
// source: promoted:review-M2-T2b
// feature: NopIrreducible
// compilers: assembler
// milestone: M2
// verdict: REJECT
// reason: IRREDUCIBLE_CFG
// evidence: none
// method: nopHeadsTheNamedBlock(I)I
// method: throughNopTrivialBlocks(I)I

; Reviewer fixture (M2-T2b): IRREDUCIBLE_CFG when a nop starts the block that 13.2 names (L21: a block's `at` is the offset
; of its first instruction, the nop when it starts with one). nopHeadsTheNamedBlock: blocks A (offset 4) and B (offset 12)
; form a cycle entered at both from the branch of block 0; A is the lowest-numbered target of a retreating edge that is no
; back edge, and its first instruction is the nop: `at` 4, not the iinc at 5. throughNopTrivialBlocks: the two entries go
; through `nop; goto` blocks (trivial, threaded away): the named block is A at offset 12, its first instruction the iinc.
.class review/NopIrreducible 52
.method public static nopHeadsTheNamedBlock (I)I
  iload_0
  ifeq B
A:
  nop
  iinc 0 -1
  iload_0
  ifle E
B:
  nop
  iinc 0 -2
  iload_0
  ifgt A
E:
  iload_0
  ireturn
.end
.method public static throughNopTrivialBlocks (I)I
  iload_0
  ifeq T2
T1:
  nop
  goto A
T2:
  nop
  goto B
A:
  iinc 0 -1
  iload_0
  ifle E
B:
  iinc 0 -2
  iload_0
  ifgt A
E:
  iload_0
  ireturn
.end
