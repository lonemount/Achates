#!/usr/bin/env python3
"""Derive the modules of the D3 attribute check from ../D3.lean.

Usage: gen.py <package dir>     (the directory gets D3Attr/{Basic,Tactic,Test}.lean)

D3.lean has no `@[jspec]`: an attribute needs an `initialize`, which does not run in the file that
declares it.  The same tactic and proofs are cut into three modules here, the registry part of
section 3 (the scan of this file's theorems) is replaced by a `SimpleScopedEnvExtension` holding a
`DiscrTree` of `@[jspec]` theorems, and the spec lemmas of D3.lean are tagged.  Nothing else changes.
"""
import sys, os

out = sys.argv[1]
src = open(os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', 'D3.lean')).read().split('\n')

def idx(prefix, start=0):
    for i in range(start, len(src)):
        if src[i].startswith(prefix):
            return i
    raise SystemExit(f'gen.py: marker not found in D3.lean: {prefix!r}')

i_sec3 = idx('/-! ## 3. The tactic')
i_sec3_end = idx('section JStepTactic')
i_head = idx('/-- Head normal form of a monadic term')
i_registry = idx('/-! ### The registry')
i_cands = idx('/-- Proofs that may prove a `Spec` of the call `m`')
i_end_tactic = idx('end JStepTactic')
i_sec4 = idx('/-! ## 4. Java operations')
i_end_d3 = max(i for i, l in enumerate(src) if l == 'end D3')
i_parts = idx('/-- `Spec α x P Q` taken apart')

# Basic: sections 1-2 (the header of D3.lean, without its module docstring text), then what the
# attribute needs.
basic = src[:i_sec3]
basic += ['open Lean Meta', '', 'namespace JStep', '']
basic += src[i_parts:i_head]
basic += '''/-- Is `t`, under its leading binders, a `Spec`? -/
def isSpecType (t : Expr) : Bool := t.getForallBody.isAppOfArity ``Spec 4

structure Entry where
  keys : Array DiscrTree.Key
  name : Name
  deriving Inhabited

/-- The spec database: theorems tagged `@[jspec]`, keyed by the computation they speak about. -/
abbrev Ext := SimpleScopedEnvExtension Entry (DiscrTree Name)

initialize ext : Ext ← registerSimpleScopedEnvExtension {
  addEntry := fun d e => d.insertKeyValue e.keys e.name
  initial := {}
}

/-- The discrimination-tree key of the computation `x` in the conclusion `Spec x P Q` of a
theorem; the arguments of the theorem become wildcards. -/
def specKeys (declName : Name) : MetaM (Array DiscrTree.Key) := do
  let info ← getConstInfo declName
  let (_, _, concl) ← forallMetaTelescopeReducing info.type
  let some p := parseSpec? concl
    | throwError "@[jspec]: {declName} does not conclude with `Spec x P Q`"
  DiscrTree.mkPath p.x

initialize registerBuiltinAttribute {
  name := `jspec
  descr := "a spec lemma for `jstep`: its conclusion is `Spec (f args) P Q`"
  add := fun declName _ attrKind => do
    let keys ← (specKeys declName).run'
    ext.add { keys, name := declName } attrKind
}

/-- The declared specs whose key matches the call `m`. -/
def declaredSpecs (m : Expr) : MetaM (Array Name) := do
  (ext.getState (← getEnv)).getMatch m

end JStep
end D3
'''.split('\n')

# Tactic: the rest of section 3, with the registry above left out.
tac = ['import D3Attr.Basic', '', 'namespace D3', 'section JStepTactic', 'open Lean Meta Elab Tactic', '',
       'namespace JStep', '']
tac += src[i_head:i_registry]
tac += src[i_cands:i_end_tactic + 1]
tac += ['end D3', '']

# Test: sections 4-9 with the spec lemmas tagged.
test = ['import D3Attr.Tactic', 'import Std.Tactic.BVDecide', '', 'set_option linter.unusedSimpArgs false', '',
        'universe u', '', 'namespace D3', 'open Lean.Order', '']
text = '\n'.join(src[i_sec4:i_end_d3 + 1])
for name in ['theorem idiv_spec', 'theorem idiv_zero_spec', 'theorem laload_spec', 'theorem lastore_spec',
             "theorem Limbs.norm.loop0_spec'"]:
    if name not in text:
        raise SystemExit(f'gen.py: spec lemma not found in D3.lean: {name!r}')
    text = text.replace(name, '@[jspec] ' + name, 1)
test += text.split('\n')

os.makedirs(os.path.join(out, 'D3Attr'), exist_ok=True)
open(os.path.join(out, 'D3Attr', 'Basic.lean'), 'w').write('\n'.join(basic))
open(os.path.join(out, 'D3Attr', 'Tactic.lean'), 'w').write('\n'.join(tac))
open(os.path.join(out, 'D3Attr', 'Test.lean'), 'w').write('\n'.join(test))
