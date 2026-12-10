// achates-fixture
// source: jvm-spec
// feature: NamesPackageCapture
// compilers: assembler
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor
// method: add(II)I
// method: spec.spec.NamesPackageCapture#add(II)I
// method: spec.spec.spec.NamesPackageCapture#add(II)I
// method: spec.spec.NamesPackageCapture#twice(I)I

; One Java file has one package, so this is a listing. Three classes of one name in nested packages: `spec/NamesPackageCapture`,
; `spec/spec/NamesPackageCapture` and `spec/spec/spec/NamesPackageCapture`, each with a static `add(II)I`. In Lean the registry
; entry `spec.NamesPackageCapture.add.«#call»` is declared in the namespace `spec.NamesPackageCapture.add`; a call written
; `spec.NamesPackageCapture.add` is looked up in the open namespaces first and would be `spec.spec.NamesPackageCapture.add`,
; another class's method (`docs/naming.md`, "Generated code": every global is written from the root; the finding of
; M1-T6, the reviewer's case `bridge-capture`). The three `add` differ (sum, difference, product) and so does `twice`, which
; lives only in the middle class. No branch, no call.
.class spec/NamesPackageCapture 52
.method public static add (II)I
  iload_0
  iload_1
  iadd
  ireturn
.end
.class spec/spec/NamesPackageCapture 52
.method public static add (II)I
  iload_0
  iload_1
  isub
  ireturn
.end
.method public static twice (I)I
  iload_0
  iconst_2
  imul
  ireturn
.end
.class spec/spec/spec/NamesPackageCapture 52
.method public static add (II)I
  iload_0
  iload_1
  imul
  ireturn
.end
