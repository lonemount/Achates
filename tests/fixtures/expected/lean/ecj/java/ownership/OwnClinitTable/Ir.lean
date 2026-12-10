import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnClinitTable#fib(I)I", params := [{ name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "t2", ty := .I }], body := [(.assign "t1" (.load (.static "ownership.OwnClinitTable" "T" (.arr .I))) false), (.checkNonnull (.local "t1")), (.checkIndex (.local "t1") (.load (.local "i"))), (.assign "t2" (.load (.elem (.local "t1") (.load (.local "i")))) false), (.ret (some (.load (.local "t2"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnClinitTable#last()I", params := [], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "t2", ty := (.arr .I) }, { name := "t3", ty := .I }], body := [(.assign "t1" (.load (.static "ownership.OwnClinitTable" "T" (.arr .I))) false), (.assign "t2" (.load (.static "ownership.OwnClinitTable" "T" (.arr .I))) false), (.checkNonnull (.local "t2")), (.checkNonnull (.local "t1")), (.checkIndex (.local "t1") (.binop "isub" (.alen (.local "t2")) (.const .I "1"))), (.assign "t3" (.load (.elem (.local "t1") (.binop "isub" (.alen (.local "t2")) (.const .I "1")))) false), (.ret (some (.load (.local "t3"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnClinitTable#wide(I)J", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .J) }, { name := "t2", ty := .J }], body := [(.assign "t1" (.load (.static "ownership.OwnClinitTable" "W" (.arr .J))) false), (.checkNonnull (.local "t1")), (.checkIndex (.local "t1") (.const .I "2")), (.assign "t2" (.load (.elem (.local "t1") (.const .I "2"))) false), (.ret (some (.binop "ladd" (.load (.local "t2")) (.conv "i2l" (.load (.local "x"))))))], outlines := [] })

def «#constant425834a64ca9b55b294a6c02859836daf9052459e62032388fcc87ca957f0b05node0» : _root_.Sem.Ir.ConstantArray :=
  { id := 0, ty := (.arr .I), elements := [(.scalar "1"), (.scalar "1"), (.scalar "2"), (.scalar "3"), (.scalar "5"), (.scalar "8"), (.scalar "13"), (.scalar "21")] }

def «#constant425834a64ca9b55b294a6c02859836daf9052459e62032388fcc87ca957f0b05» : _root_.Sem.Ir.Constant :=
  (.array "ownership.OwnClinitTable" "T" (.arr .I) 0 [«#constant425834a64ca9b55b294a6c02859836daf9052459e62032388fcc87ca957f0b05node0»])

def «#constant9f6457e9ab0990e9a4f962168681d740f26114c20e97f315bba20327f7fa239cnode0» : _root_.Sem.Ir.ConstantArray :=
  { id := 0, ty := (.arr .J), elements := [(.scalar "8589934592"), (.scalar "-7"), (.scalar "8589934585")] }

def «#constant9f6457e9ab0990e9a4f962168681d740f26114c20e97f315bba20327f7fa239c» : _root_.Sem.Ir.Constant :=
  (.array "ownership.OwnClinitTable" "W" (.arr .J) 0 [«#constant9f6457e9ab0990e9a4f962168681d740f26114c20e97f315bba20327f7fa239cnode0»])

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2»]
  classes := []
  constants := [«#constant425834a64ca9b55b294a6c02859836daf9052459e62032388fcc87ca957f0b05», «#constant9f6457e9ab0990e9a4f962168681d740f26114c20e97f315bba20327f7fa239c»]
}

def sha256 : _root_.String := "f5c1beba928e5557b4ff7daafe15c823688b62cc176dff2c8201f69c057a12f4"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("ownership.OwnClinitTable#fib(I)I", [], [.clinitOk, .extractedConstants, .noStackOverflow, .noOom])]

  , [("ownership.OwnClinitTable#last()I", [], [.clinitOk, .extractedConstants, .noStackOverflow, .noOom])]

  , [("ownership.OwnClinitTable#wide(I)J", [], [.clinitOk, .extractedConstants, .noStackOverflow, .noOom])]

  ]

end Ir
