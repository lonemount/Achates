// achates-fixture
// source: promoted:review-M2-T1a
// feature: EcjLoop
// compilers: assembler
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor
// method: ecjWhile(I)I
// bound: #0 in -5..100
// method: headerFirst(I)I
// bound: #0 in -5..100
// method: zHeader(ZI)Z
// bound: #1 in -5..100
// method: bottomTest(I)I
// bound: #0 in -5..100
// method: twoBackEdges(I)I
// bound: #0 in -5..100

; Reviewer fixture (M2-T1a): loop layouts of other compilers and of no compiler (docs/ir-spec.md L14, 13.2, place 2 of the
; author's list). ecjWhile: ECJ's layout, `goto test; body; test: if (i < n) goto body`: the header is the test block and
; the IR is javac's `loop { if !c break; body }`. headerFirst: the first instruction is a back-edge target and the method
; has no Z parameter: block 0 is a loop header, and the body starts with the loop. zHeader: the first instruction is a
; back-edge target and the method has a Z parameter: the entry block holds the copy, which runs once (L14), and the loop
; follows it; the parameter is read as its copy and the return narrows with toBool. bottomTest: a do/while whose test is at
; the bottom with a second exit in the middle. twoBackEdges: two back edges into one header from a conditional and from
; a goto, with the loop's exit between them.
.class review/EcjLoop 52
.method public static ecjWhile (I)I
  iconst_0
  istore_1
  iconst_0
  istore_2
  goto T
B:
  iload_1
  iload_2
  iadd
  istore_1
  iinc 2 1
T:
  iload_2
  iload_0
  if_icmplt B
  iload_1
  ireturn
.end
.method public static headerFirst (I)I
L:
  iinc 0 -1
  iload_0
  ifgt L
  iload_0
  ireturn
.end
.method public static zHeader (ZI)Z
L:
  iload_0
  iconst_1
  ixor
  istore_0
  iinc 1 -1
  iload_1
  ifgt L
  iload_0
  ireturn
.end
.method public static bottomTest (I)I
  iconst_0
  istore_1
L:
  iinc 1 1
  iload_1
  bipush 7
  if_icmpeq X
  iload_1
  iload_0
  if_icmplt L
X:
  iload_1
  ireturn
.end
.method public static twoBackEdges (I)I
  iconst_0
  istore_1
L:
  iload_0
  ifle X
  iinc 0 -1
  iload_0
  iconst_2
  irem
  ifne L
  iinc 1 1
  goto L
X:
  iload_1
  ireturn
.end
