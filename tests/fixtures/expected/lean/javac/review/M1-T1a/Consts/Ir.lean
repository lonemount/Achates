import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Consts#ints(I)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "iadd" (.binop "iadd" (.binop "iadd" (.binop "iadd" (.binop "iadd" (.binop "iadd" (.binop "iadd" (.binop "iadd" (.binop "iadd" (.binop "iadd" (.binop "iadd" (.binop "iadd" (.binop "iadd" (.load (.local "a")) (.const .I "-1")) (.const .I "5")) (.const .I "6")) (.const .I "-128")) (.const .I "127")) (.const .I "-129")) (.const .I "128")) (.const .I "-32768")) (.const .I "32767")) (.const .I "-32769")) (.const .I "32768")) (.const .I "2147483647")) (.const .I "-2147483648"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Consts#longs(J)J", params := [{ name := "a", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "ladd" (.binop "ladd" (.binop "ladd" (.binop "ladd" (.binop "ladd" (.binop "ladd" (.binop "ladd" (.load (.local "a")) (.const .J "0")) (.const .J "1")) (.const .J "2")) (.const .J "-1")) (.const .J "9223372036854775807")) (.const .J "-9223372036854775808")) (.const .J "4294967296"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "9bd0dfb317300dd5edbca75a743ea2e38c8163f57e631747631f657a4524331a"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("review.Consts#ints(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.Consts#longs(J)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
