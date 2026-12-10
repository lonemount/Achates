#!/usr/bin/env python3
"""Plant documents for the M12-T7f review (the document's evaluation).

  plant_docs.py <base Ir.lean> <out dir> <kind>

`<base Ir.lean>` is the module `bin/achates lean` wrote for inputs/words.ir.json;
it holds `«#method0»` (the array method `first`, with a parameter) and
`«#method1»` (`zero`). This helper copies those record literals verbatim and
assembles a standalone input module `Ir` whose `doc` reaches its value by a
route other than a plain literal. It judges nothing.

Kinds (each writes `<out dir>/Ir.lean`, importing only AchatesExec.Sem):
  reducebool  `doc.methods` is `if Lean.reduceBool trig then [real…] else []`,
              where `trig : Bool` prints a marker. Native reduction of
              `Lean.reduceBool` on the input constant runs the module's
              compiled code during the words audit.
  reducenat   the same through `Lean.reduceNat`.
  sunfold     `doc.methods` is `methods ()`, whose real body is the strong
              records but whose hand-written `methods._sunfold` returns a weak
              twin of `first` with no parameter. Elaborator smart unfolding
              (which `Meta.reduceAll` performs) evaluates the weak twin, so the
              audit's `Sem.expectedWords` is computed from a document that is
              not the kernel value of `doc`.
"""
import re
import sys
from pathlib import Path

base = Path(sys.argv[1]).read_text()
out = Path(sys.argv[2])
kind = sys.argv[3]
out.mkdir(parents=True, exist_ok=True)

m0 = re.search(r'def «#method0».*?\n\n', base, re.S).group(0)
m1 = re.search(r'def «#method1».*?\n\n', base, re.S).group(0)

# A weak twin of method0: the same id, but no parameter and a trivial body, so
# Sem.expectedWords drops nonnull(0)/unshared(0).
weak = m0.replace('«#method0»', '«#weak0»')
weak = re.sub(r'params := \[.*?\], ret', 'params := [], ret', weak, 1)
weak = re.sub(r'locals := \[.*?\], body := \[.*?\], outlines',
              'locals := [], body := [(.ret (some (.const .I "0")))], outlines', weak, 1)

marker = 'M12-T7f-PLANT: input-module compiled code ran during the words audit'
markerN = 'M12-T7f-PLANT-N: input-module compiled code ran during the words audit'

header = 'import AchatesExec.Sem\nset_option maxRecDepth 16384\nnamespace Ir\n\n'

if kind == 'reducebool':
    body = (m0 + m1 +
            f'def trig : Bool := dbgTrace "{marker}" fun _ => true\n\n'
            'def doc : _root_.Sem.Ir.Doc := {\n'
            '  methods := if Lean.reduceBool trig then [«#method0», «#method1»] else []\n'
            '  classes := []\n  constants := []\n}\n')
elif kind == 'reducenat':
    body = (m0 + m1 +
            f'def trigN : Nat := dbgTrace "{markerN}" fun _ => 0\n\n'
            'def doc : _root_.Sem.Ir.Doc := {\n'
            '  methods := if Lean.reduceNat trigN == 0 then [«#method0», «#method1»] else []\n'
            '  classes := []\n  constants := []\n}\n')
elif kind == 'ofreducebool':
    # Native reduction reached through the axiom `Lean.ofReduceBool`, not through a
    # `Lean.reduceBool` named in the closure. `Lean.ofReduceBool trig true` has type
    # `reduceBool trig = true -> trig = true`; the NAME in `doc`'s closure is only
    # `Lean.ofReduceBool` (an Init.Core axiom) and `Ir.trig`, never `Lean.reduceBool`.
    # The latent `reduceBool trig` surfaces only when `Meta.reduceAll` forces the type
    # of that application (via inferType/whnf while reducing the `Eq.rec`/`Quot.mk`
    # endpoints), and `reduceNative?` then runs `trig`'s compiled code. The closure
    # walk `tvCompiledApart?` refuses `reduceBool`/`reduceNat` only; `ofReduceBool` is
    # not on its list, and the complete `inputNativeReduction?` scan runs only AFTER
    # the words audit has already reduced the term.
    body = (m0 + m1 +
            f'def trig : Bool := dbgTrace "{marker}" fun _ => true\n\n'
            'def T : Prop := true = true -> trig = true\n\n'
            'def plain : T := fun _ => rfl\n\n'
            'def G (b : Bool) : Type := match b with | true => T -> Nat | false => Unit\n\n'
            'def f (b : Bool) : G b := match b with | true => fun _ => 0 | false => ()\n\n'
            'def rel (_ _ : Nat) : Prop := True\n\n'
            'def major : Quot.mk rel (f true (Lean.ofReduceBool trig true))'
            ' = Quot.mk rel (f true plain) := Quot.sound True.intro\n\n'
            'def doc : _root_.Sem.Ir.Doc := {\n'
            '  methods := @Eq.rec (Quot rel) (Quot.mk rel (f true (Lean.ofReduceBool trig true)))'
            ' (fun _ _ => List _root_.Sem.Ir.MethodRecord) [«#method0», «#method1»]'
            ' (Quot.mk rel (f true plain)) major\n'
            '  classes := []\n  constants := []\n}\n')
    (out / 'Ir.lean').write_text(
        'import AchatesExec.Sem\nset_option maxRecDepth 16384\n'
        'set_option linter.deprecated false\nnamespace Ir\n\n' + body + 'end Ir\n')
    sys.exit(0)
elif kind == 'ofreducenat':
    # The same latent-trigger route through the axiom `Lean.ofReduceNat`.
    body = (m0 + m1 +
            f'def trigN : Nat := dbgTrace "{markerN}" fun _ => 0\n\n'
            'def TN : Prop := (0 = 0) -> trigN = 0\n\n'
            'def plainN : TN := fun _ => rfl\n\n'
            'def GN (b : Bool) : Type := match b with | true => TN -> Nat | false => Unit\n\n'
            'def fN (b : Bool) : GN b := match b with | true => fun _ => 0 | false => ()\n\n'
            'def relN (_ _ : Nat) : Prop := True\n\n'
            'def majorN : Quot.mk relN (fN true (Lean.ofReduceNat trigN 0))'
            ' = Quot.mk relN (fN true plainN) := Quot.sound True.intro\n\n'
            'def doc : _root_.Sem.Ir.Doc := {\n'
            '  methods := @Eq.rec (Quot relN) (Quot.mk relN (fN true (Lean.ofReduceNat trigN 0)))'
            ' (fun _ _ => List _root_.Sem.Ir.MethodRecord) [«#method0», «#method1»]'
            ' (Quot.mk relN (fN true plainN)) majorN\n'
            '  classes := []\n  constants := []\n}\n')
    (out / 'Ir.lean').write_text(
        'import AchatesExec.Sem\nset_option maxRecDepth 16384\n'
        'set_option linter.deprecated false\nnamespace Ir\n\n' + body + 'end Ir\n')
    sys.exit(0)
elif kind == 'sunfold':
    body = (m0 + m1 + weak +
            'def methods (_ : Unit) : List _root_.Sem.Ir.MethodRecord := [«#method0», «#method1»]\n\n'
            'def methods._sunfold (_ : Unit) : List _root_.Sem.Ir.MethodRecord := [«#weak0», «#method1»]\n\n'
            'def doc : _root_.Sem.Ir.Doc := {\n'
            '  methods := methods ()\n'
            '  classes := []\n  constants := []\n}\n')
elif kind == 'helper':
    # Native reduction, but the `Lean.reduceBool` application lives in a SECOND
    # input module (`Helper`) that is not the one holding `doc`. The audit's
    # closure walk only descends into the suite module, so it never sees the
    # native-reduction call -- yet `Meta.reduceAll` unfolds `Helper.pick` and
    # runs `Helper.trig`'s compiled code.
    (out / 'Helper.lean').write_text(
        f'def Helper.trig : Bool := dbgTrace "{marker}" fun _ => true\n\n'
        'def Helper.pick : Bool := Lean.reduceBool Helper.trig\n')
    body = ('import Helper\n' + header + m0 + m1 +
            'def doc : _root_.Sem.Ir.Doc := {\n'
            '  methods := if Helper.pick then [«#method0», «#method1»] else []\n'
            '  classes := []\n  constants := []\n}\n')
    (out / 'Ir.lean').write_text(body + 'end Ir\n')
    sys.exit(0)
elif kind == 'fieldtype':
    # Native reduction reached through a TYPE rather than a value: the field type
    # of a structure `W` names `Lean.reduceBool trig`. The audit's closure walk
    # inspects only `.value.getUsedConstants`, so the native-reduction call in the
    # type is never seen -- yet `Meta.reduceAll`'s `inferType`/`whnf` of the
    # projection and constructor forces that type and runs `trig`'s compiled code.
    body = (m0 + m1 +
            f'def trig : Bool := dbgTrace "{marker}" fun _ => true\n\n'
            'structure S where\n  x : Nat\n\n'
            'def G (b : Bool) : Type := match b with | true => S | false => S\n\n'
            'structure W where\n  g : G (Lean.reduceBool trig)\n\n'
            'def doc : _root_.Sem.Ir.Doc := {\n'
            '  methods := S.casesOn (motive := fun (_ : S) => List _root_.Sem.Ir.MethodRecord)'
            ' (W.g (W.mk (S.mk 0))) (fun _ => [«#method0», «#method1»])\n'
            '  classes := []\n  constants := []\n}\n')
    (out / 'Ir.lean').write_text(header + body + 'end Ir\n')
    sys.exit(0)
else:
    sys.exit(f'unknown kind {kind}')

(out / 'Ir.lean').write_text(header + body + 'end Ir\n')
