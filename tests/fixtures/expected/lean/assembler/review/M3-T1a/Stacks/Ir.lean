import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.refused "review.Stacks#aaloadNull(I)I" [{ code := "UNSUPPORTED_INSN", detail := (some "aaload") }])

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.refused "review.Stacks#aastoreMismatch([[J[I)V" [{ code := "UNSUPPORTED_INSN", detail := (some "aastore") }])

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Stacks#deepByte(I)B", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .B, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.load (.local "p0"))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))) false), (.ret (some (.conv "toByte" (.load (.local "t1")))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Stacks#dup2x1Ref(I[II)I", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "p1", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "p2", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "p1")), (.checkIndex (.local "p1") (.load (.local "p2"))), (.store (.elem (.local "p1") (.load (.local "p2"))) (.const .I "5")), (.ret (some (.load (.local "p0"))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Stacks#dup2x2Form3(J[JI)J", params := [{ name := "p0", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "p1", ty := (.arr .J), nullable := false, unsigned := false, kind := .ordinary }, { name := "p2", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "p1")), (.checkIndex (.local "p1") (.load (.local "p2"))), (.store (.elem (.local "p1") (.load (.local "p2"))) (.load (.local "p0"))), (.ret (some (.load (.local "p0"))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Stacks#dup2x2Form4([JIJJ)J", params := [{ name := "p0", ty := (.arr .J), nullable := false, unsigned := false, kind := .ordinary }, { name := "p1", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "p2", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "p3", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.load (.local "p3"))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Stacks#dupx1Ref([I[I)I", params := [{ name := "p0", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "p1", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "t2", ty := (.arr .I) }], body := [(.assign "t1" (.load (.local "p0")) false), (.assign "p0" (.load (.local "p1")) false), (.assign "t2" (.load (.local "p1")) false), (.assign "p1" (.load (.local "t1")) false), (.checkNonnull (.local "p0")), (.checkNonnull (.local "p1")), (.ret (some (.binop "isub" (.alen (.local "p0")) (.alen (.local "p1")))))], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Stacks#swapRefs([I[I)I", params := [{ name := "p0", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "p1", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }], body := [(.assign "t1" (.load (.local "p1")) false), (.assign "p1" (.load (.local "p0")) false), (.assign "p0" (.load (.local "t1")) false), (.checkNonnull (.local "p1")), (.checkNonnull (.local "p0")), (.ret (some (.binop "isub" (.binop "imul" (.alen (.local "p1")) (.const .I "2")) (.alen (.local "p0")))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "c71cedda919489dba6e9077628e7380ed9a4620c2d89494059007436ef5542fc"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("review.Stacks#deepByte(I)B", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.Stacks#dup2x1Ref(I[II)I", [1], [(.nonnull 1), (.unshared 1), .clinitOk, .noStackOverflow, .noOom])]

  , [("review.Stacks#dup2x2Form3(J[JI)J", [1], [(.nonnull 1), (.unshared 1), .clinitOk, .noStackOverflow, .noOom])]

  , [("review.Stacks#dup2x2Form4([JIJJ)J", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("review.Stacks#dupx1Ref([I[I)I", [], [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom])]

  , [("review.Stacks#swapRefs([I[I)I", [], [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
