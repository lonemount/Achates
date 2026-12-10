// achates-fixture
// source: promoted:review-M6-T4c
// feature: ParamJoin
// compilers: assembler
// milestone: M6
// verdict: ACCEPT
// evidence: diff+monitor
// method: ifStore(Lreview/PJV1;I)I
// bound: #1 in -3..6
// method: loopStore(Lreview/PJV1;I)I
// bound: #1 in -3..6
// method: PJV1#thisStore(I)I
// bound: #0 in -3..6
// method: ifStoreCopied(Lreview/PJV1;I)I
// bound: #1 in -3..6

; Reviewer fixture (M6-T4c, round 2, F2): a parameter's slot (`this` included) that holds the argument, a variant, on one path
; and another variant that an astore wrote on another path. At the join the slot is the node (docs/ir-spec.md 6.1, L30's join),
; and the value that reaches it on the entry path is the argument: L1 "the parameter slots start with the arguments", and the join
; "causes ordinary flows to use the injection of ownership 3.1". Round 1's repair writes the injection at each astore; no rule
; of the translator writes it at the entry, so the node's local is not assigned on the entry path and the lifter's own validator
; stops the run: "the lifted document is invalid (a bug of the lifter): V-USE-2 ... is not assigned on every path that reaches
; this use", exit 2, no document for any entry of the run. 7.3's stops are CF and Nest only. The tests read the tag alone, so the
; texts give a lifted method and an accepted model equal to the JVM (with the entry's injection, `tools/f2-prototype.patch`).
;
; javac, ECJ and kotlinc never store another class into a parameter's slot (javac's and ECJ's `N x = p` is an astore into a new
; slot, which round 1's repair covers: no stop); bytecode that reuses a dead parameter's slot for a later local does, such as a
; local-variable allocator that coalesces `N x = p` into p's slot. The JVM verifies all four methods.
;
; ifStore: `if (k > 0) p = new PJV2(k); return p instanceof PJV1 ? 1 : 0;` with p's own slot.
; loopStore: `s = 0; for (i = 0; i < k; i++) { if (p instanceof PJV1) s++; p = new PJV2(i); } return s;` (the header joins the
;   argument and the back edge's PJV2).
; PJV1#thisStore: ifStore on `this`, slot 0 of an instance method of the variant (the verifier lets a method that is not a
;   constructor store into slot 0).
; ifStoreCopied: the control, ifStore with the argument first copied to slot 2: an astore of PJV1, so every flow into the node is
;   a store, and round 1's repair lifts it (extracted alone on the branch; it passes with the unit when the others do).
;
; PermittedSubclasses has no directive, so the node PJN is a raw block (section 7.1). The assembler computes frames from the
; listing's ordinary blocks alone, so it cannot merge PJV1 and PJV2; the classes that hold the merges are therefore at version 49,
; which has no frames: HotSpot's type-inferring verifier merges them at PJN. A version-65 twin with frames written by hand
; (ASM, docs/reviews/M6-T4c.md, round 2) stops in the same way.
.class final review/ParamJoin 49
.method private <init> ()V
  aload_0
  invokespecial java/lang/Object <init> ()V
  return
.end
.method public static ifStore (Lreview/PJV1;I)I
  iload_1
  ifle L
  new review/PJV2
  dup
  iload_1
  invokespecial review/PJV2 <init> (I)V
  astore_0
L:
  aload_0
  instanceof review/PJV1
  ireturn
.end
.method public static loopStore (Lreview/PJV1;I)I
  iconst_0
  istore_2
  iconst_0
  istore_3
H:
  iload_3
  iload_1
  if_icmpge D
  aload_0
  instanceof review/PJV1
  ifeq S
  iinc 2 1
S:
  new review/PJV2
  dup
  iload_3
  invokespecial review/PJV2 <init> (I)V
  astore_0
  iinc 3 1
  goto H
D:
  iload_2
  ireturn
.end
.method public static ifStoreCopied (Lreview/PJV1;I)I
  aload_0
  astore_2
  iload_1
  ifle L
  new review/PJV2
  dup
  iload_1
  invokespecial review/PJV2 <init> (I)V
  astore_2
L:
  aload_2
  instanceof review/PJV1
  ireturn
.end

.class final review/PJV1 49
.super review/PJN
.field public final a I
.method public <init> (I)V
  aload_0
  invokespecial review/PJN <init> ()V
  aload_0
  iload_1
  putfield review/PJV1 a I
  return
.end
.method public thisStore (I)I
  iload_1
  ifle L
  new review/PJV2
  dup
  iload_1
  invokespecial review/PJV2 <init> (I)V
  astore_0
L:
  aload_0
  instanceof review/PJV1
  ireturn
.end
.method static gen (I)Lreview/PJV1;
  new review/PJV1
  dup
  iload_0
  invokespecial review/PJV1 <init> (I)V
  areturn
.end

.class final review/PJV2 65
.super review/PJN
.field public final b I
.method public <init> (I)V
  aload_0
  invokespecial review/PJN <init> ()V
  aload_0
  iload_1
  putfield review/PJV2 b I
  return
.end

; the node: public abstract, PermittedSubclasses PJV1, PJV2; its constructor is a delegation (6.1, KS2.5)
.rawclass review/PJN
  version 0 65
  pool
    n utf8 "review/PJN"
    self class n
    o utf8 "java/lang/Object"
    sup class o
    init utf8 "<init>"
    vd utf8 "()V"
    nat nameAndType init vd
    oinit methodref sup nat
    code utf8 "Code"
    ps utf8 "PermittedSubclasses"
    v1n utf8 "review/PJV1"
    v1 class v1n
    v2n utf8 "review/PJV2"
    v2 class v2n
  access 0x0421
  this self
  super sup
  method 0x0001 init vd
    attribute code {
      u2 1
      u2 1
      u4 5
      bytes 2ab70008b1
      u2 0
      attributes {
      }
    }
  attributes {
    attribute ps {
      u2 2
      ref v1
      ref v2
    }
  }
.endclass
