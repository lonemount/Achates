import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnMaybeNullStale#prev(I)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "p", ty := (.arr .I) }, { name := "s", ty := .I }, { name := "i", ty := .I }, { name := "t1", ty := (.arr .I) }, { name := "t", ty := (.arr .I) }], body := [(.assign "p" (.const (.arr .I) "null") false), (.assign "s" (.const .I "0") false), (.assign "i" (.const .I "0") false), (.loop 0 [(.ite (.cmp "icmpge" (.load (.local "i")) (.load (.local "n"))) [(.brk 0)] []), (.checkNewsize (.const .I "1")), (.assign "t1" (.newarray (.arr .I) (.const .I "1")) false), (.assign "t" (.load (.local "t1")) false), (.ite (.nullcmp "notnull" (.load (.local "p"))) [(.assign "s" (.binop "iadd" (.load (.local "s")) (.const .I "1")) false)] []), (.assign "p" (.load (.local "t")) false), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret (some (.load (.local "s"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnMaybeNullStale#staleTest([[IIZ)I", params := [{ name := "m", ty := (.arr (.arr .I)), nullable := false, unsigned := false, kind := .ordinary }, { name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "c", ty := .Z, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "c_1", ty := .I }, { name := "s0", ty := (.arr .I) }, { name := "t1", ty := (.arr .I) }, { name := "t", ty := (.arr .I) }], body := [(.assign "c_1" (.conv "ofBool" (.load (.local "c"))) false), (.ite (.cmp "icmpeq" (.load (.local "c_1")) (.const .I "0")) [(.assign "s0" (.const (.arr .I) "null") false)] [(.checkNonnull (.local "m")), (.checkIndex (.local "m") (.load (.local "i"))), (.assign "t1" (.load (.elem (.local "m") (.load (.local "i")))) false), (.assign "s0" (.load (.local "t1")) false)]), (.assign "t" (.load (.local "s0")) false), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false), (.ite (.nullcmp "isnull" (.load (.local "t"))) [(.ret (some (.const .I "0")))] []), (.ret (some (.const .I "1")))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "827bd55f57d9f56a7a47d3876e0846754711009db80b93aee9ba21afcdf7068a"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  ]

end Ir
