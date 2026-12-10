// achates-fixture
// source: promoted:review-M2-T1e
// feature: Closure
// compilers: assembler
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor
// method: callsH(I)I
// method: callsSelfAndH(I)I
// bound: #0 in -3..40
// method: chain3(I)I
// method: goodCycle(I)I
// bound: #0 in -3..40
// method: callsF(I)I
// verdict: REJECT
// reason: UNKNOWN_EXTERNAL
// evidence: none
// method: callsAbsent(I)I
// verdict: REJECT
// reason: UNKNOWN_EXTERNAL
// evidence: none
// method: callsCycle(I)I
// verdict: REJECT
// reason: UNKNOWN_EXTERNAL
// evidence: none
// method: callsVoid(I)I
// milestone: M4
// verdict: ACCEPT
// evidence: diff+monitor

; Reviewer fixture (M2-T1e): the run set and M* of docs/ir-spec.md 7.1 across classes, with the closure (the fixture pipeline
; extracts a fixture's judged methods with their closure, plan/M2-tasks.md M2-T2c). callsH: a callee in another class gets
; its record and the caller is modeled. callsSelfAndH: direct recursion beside a call into another class. chain3: a chain
; through three classes (Clo -> CloB.b -> CloC.c). goodCycle: a cycle of two methods in another class (CloB.even/odd), all in
; M*. callsF: CloB.f calls CloC.g, which is refused (FLOAT), so f leaves M* and callsF after it (UNKNOWN_EXTERNAL at the call
; of f: the reason names the direct callee). callsAbsent: a class that is on no class path. callsCycle: a cycle (cyc1/cyc2)
; with a member that calls the refused g: the whole cycle is out, and so is its caller. callsVoid: until M4 a callee of return type V
; had no model (UNKNOWN_EXTERNAL alone); M4's L19 takes V, so CloB.nothing is in M* and callsVoid is modeled (M4-T2a step 3).
; Without the closure (`Linked doc ... primary`), every caller of another class is refused with UNKNOWN_EXTERNAL and only
; the primary's methods have records (expected/Closure.primary.ir.json).
.class review/Clo 52
.method public static callsH (I)I
  iload_0
  invokestatic review/CloB h (I)I
  ireturn
.end
.method public static callsF (I)I
  iload_0
  invokestatic review/CloB f (I)I
  ireturn
.end
.method public static callsSelfAndH (I)I
  iload_0
  ifle E
  iload_0
  iconst_1
  isub
  invokestatic review/Clo callsSelfAndH (I)I
  invokestatic review/CloB h (I)I
  ireturn
E:
  iconst_0
  ireturn
.end
.method public static callsAbsent (I)I
  iload_0
  invokestatic review/Nowhere f (I)I
  ireturn
.end
.method public static callsCycle (I)I
  iload_0
  invokestatic review/CloB cyc1 (I)I
  ireturn
.end
.method public static chain3 (I)I
  iload_0
  invokestatic review/CloB b (I)I
  ireturn
.end
.method public static goodCycle (I)I
  iload_0
  invokestatic review/CloB even (I)Z
  ireturn
.end
.method public static callsVoid (I)I
  invokestatic review/CloB nothing ()V
  iload_0
  ireturn
.end
.class review/CloB 52
.method public static h (I)I
  iload_0
  iconst_2
  imul
  ireturn
.end
.method public static f (I)I
  iload_0
  invokestatic review/CloC g (I)I
  ireturn
.end
.method public static b (I)I
  iload_0
  invokestatic review/CloC c (I)I
  iconst_1
  iadd
  ireturn
.end
.method public static cyc1 (I)I
  iload_0
  ifle E
  iload_0
  iconst_1
  isub
  invokestatic review/CloB cyc2 (I)I
  ireturn
E:
  iconst_0
  ireturn
.end
.method public static cyc2 (I)I
  iload_0
  invokestatic review/CloB cyc1 (I)I
  iload_0
  invokestatic review/CloC g (I)I
  iadd
  ireturn
.end
.method public static even (I)Z
  iload_0
  ifgt R
  iconst_1
  ireturn
R:
  iload_0
  iconst_1
  isub
  invokestatic review/CloB odd (I)Z
  ireturn
.end
.method public static odd (I)Z
  iload_0
  ifgt R
  iconst_0
  ireturn
R:
  iload_0
  iconst_1
  isub
  invokestatic review/CloB even (I)Z
  ireturn
.end
.method public static nothing ()V
  return
.end
.class review/CloC 52
.method public static g (I)I
  iload_0
  i2f
  f2i
  ireturn
.end
.method public static c (I)I
  iload_0
  iconst_3
  imul
  ireturn
.end
