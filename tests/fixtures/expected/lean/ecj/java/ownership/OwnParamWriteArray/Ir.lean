import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnParamWriteArray#fill([II)V", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "v", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "i", ty := .I }], body := [(.assign "i" (.const .I "0") false), (.loop 0 [(.checkNonnull (.local "a")), (.ite (.cmp "icmpge" (.load (.local "i")) (.alen (.local "a"))) [(.brk 0)] []), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.load (.local "i"))), (.store (.elem (.local "a") (.load (.local "i"))) (.binop "iadd" (.load (.local "v")) (.load (.local "i")))), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret none)], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnParamWriteArray#increment([II)V", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "a")), (.checkIndex (.local "a") (.load (.local "i"))), (.assign "t1" (.load (.elem (.local "a") (.load (.local "i")))) false), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.load (.local "i"))), (.store (.elem (.local "a") (.load (.local "i"))) (.binop "iadd" (.load (.local "t1")) (.const .I "1"))), (.ret none)], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnParamWriteArray#write([III)V", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "a")), (.checkIndex (.local "a") (.load (.local "i"))), (.store (.elem (.local "a") (.load (.local "i"))) (.load (.local "x"))), (.ret none)], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnParamWriteArray#writeLong([JIJ)V", params := [{ name := "a", ty := (.arr .J), nullable := false, unsigned := false, kind := .ordinary }, { name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "x", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "a")), (.checkIndex (.local "a") (.load (.local "i"))), (.store (.elem (.local "a") (.load (.local "i"))) (.load (.local "x"))), (.ret none)], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "11df41113eee212bcf6899df755266953b4a5cb3ceb436f23d1f3c99eb49fc1c"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("ownership.OwnParamWriteArray#fill([II)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("ownership.OwnParamWriteArray#increment([II)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("ownership.OwnParamWriteArray#write([III)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("ownership.OwnParamWriteArray#writeLong([JIJ)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
