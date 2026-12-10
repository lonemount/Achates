// achates-fixture
// source: jvm-spec
// feature: NamesPackageWords
// compilers: assembler
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor
// method: plain(II)I
// method: end.fun#f(II)I
// method: _root_.A#f(II)I
// method: _hyg.A#f(II)I
// method: unsafe.sorry#f(II)I
// method: axiom.implemented_by#f(I)I
// method: _.B#f(I)I
// method: p$q.R#f(II)I
// method: spec.Main#f(I)I
// method: Bridge.Entry#f(II)I

; Packages with the names of Lean's words and machinery, which Java cannot write beside a class of `spec`: `end`, `_root_`, `_hyg`,
; the four words (`unsafe`, `sorry`, `axiom`, `implemented_by`) as package and class, a package `_` (a single underscore: the
; JVM allows it, Java does not), `p$q`, and `Bridge` with a class `Entry` (the runtime has `Bridge.Entry`; a class
; `Bridge.Entry` with a method `f` is `Bridge.Entry.f`, another name). Each component is changed by the rules of
; `docs/naming.md`, "Names" (1: the four words; 2: quoting; 4: `_hyg` and `_root_`). A package called `main` or `registry` is
; refused by the emitter as a whole and is not here. The primary class `plain` is in `spec`. `spec/Main` shows that a class
; `Main` in a package is no problem. Each body divides or remainders so that the names meet `Java.idiv`. No branch, no call.
.class spec/NamesPackageWords 52
.method public static plain (II)I
  iload_0
  iload_1
  idiv
  ireturn
.end
.class end/fun 52
.method public static f (II)I
  iload_0
  iload_1
  irem
  ireturn
.end
.class _root_/A 52
.method public static f (II)I
  iload_0
  iload_1
  idiv
  iconst_1
  iadd
  ireturn
.end
.class _hyg/A 52
.method public static f (II)I
  iload_0
  iload_1
  isub
  ireturn
.end
.class unsafe/sorry 52
.method public static f (II)I
  iload_0
  iload_1
  imul
  ireturn
.end
.class axiom/implemented_by 52
.method public static f (I)I
  iload_0
  ineg
  ireturn
.end
.class _/B 52
.method public static f (I)I
  iload_0
  iconst_3
  ishl
  ireturn
.end
.class p$q/R 52
.method public static f (II)I
  iload_0
  iload_1
  iand
  ireturn
.end
.class spec/Main 52
.method public static f (I)I
  iload_0
  iconst_1
  iadd
  ireturn
.end
.class Bridge/Entry 52
.method public static f (II)I
  iload_0
  iload_1
  ior
  ireturn
.end
