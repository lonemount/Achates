#!/usr/bin/env python3
"""Writes the minimal examples of docs/notes/emitter-m2.md, item 3 (one file each): a recursive function over two ints whose
body is `<step>; f p y`, built with `partial_fixpoint`. Run it in this directory; build each file with run_cases.py files."""
rows = {
    # name: (step, what the notes measured with the transparent runtime)
    "r01-checkDivisor-iadd-100":        ("Java.checkDivisor (Java.iadd p 100#32)", "0.4 s"),
    "r02-checkDivisor-iadd-10000":      ("Java.checkDivisor (Java.iadd p 10000#32)", "0.9 s"),
    "r03-checkDivisor-iadd-65536":      ("Java.checkDivisor (Java.iadd p 65536#32)", "4.4 s"),
    "r04-checkDivisor-iadd-1000000":    ("Java.checkDivisor (Java.iadd p 1000000#32)", "excessive memory after 14 s"),
    "r05-checkDivisor-iadd-const-first": ("Java.checkDivisor (Java.iadd 1000000#32 p)", "0.4 s"),
    "r06-checkDivisor-iand":            ("Java.checkDivisor (Java.iand p 1000000#32)", "0.4 s"),
    "r07a-checkDivisor-isub-neg":       ("Java.checkDivisor (Java.isub (-5#32) p)", "fails"),
    "r07b-checkDivisor-lshr-neg":       ("Java.checkDivisor (Java.lshr (-5#64) p)", "fails"),
    "r07c-idiv-iadd-minus-one":         ("let r ← Java.idiv 7#32 (Java.iadd p (-1#32))", "fails"),
    "r08a-checkDivisor-isub-const-first": ("Java.checkDivisor (Java.isub 5#32 p)", "0.4 s"),
    "r08b-idiv-isub-one":               ("let r ← Java.idiv 7#32 (Java.isub p 1#32)", "0.4 s"),
    "r08c-irem-hash-constant":          ("let r ← Java.irem p 1000000007#32", "0.4 s"),
}
for name, (step, _) in rows.items():
    rest = "f p r" if step.startswith("let r") else "f p y"
    open(name + ".lean", "w").write(f"""import AchatesExec

set_option linter.unusedVariables false

def f (p y : JInt) : JResult JInt := do
  {step}
  {rest}
partial_fixpoint
""")
# no bind: a let, the condition of an if, the argument of the recursive call
extra = {
    "r09a-let-no-bind":  "  let q := Java.iadd p 1000000#32\n  f q y",
    "r09b-in-condition": "  if Java.icmpeq (Java.iadd p 1000000#32) 0#32 then .ok y else f p y",
    "r09c-as-argument":  "  f (Java.iadd p 1000000#32) y",
}
for name, body in extra.items():
    open(name + ".lean", "w").write(f"""import AchatesExec

set_option linter.unusedVariables false

def f (p y : JInt) : JResult JInt := do
{body}
partial_fixpoint
""")

# a call of a function of the package that tests its argument (docs/notes/emitter-m2.md, item 3): a callee that is not in a cycle
callee = {
    "r10a-callee-tests-argument": ("def g (x : JInt) : JResult JInt :=\n  if Java.icmpeq x 0#32 then .ok 1#32 else .ok x\n", "g (Java.iadd p 1000000#32)"),
    "r10b-callee-checks-divisor": ("def g (x : JInt) : JResult JInt := do\n  Java.checkDivisor x\n  .ok x\n", "g (Java.iadd p 1000000#32)"),
    "r10c-callee-divides":        ("def g (x : JInt) : JResult JInt := Java.idiv 7#32 x\n", "g (Java.iadd p (-1#32))"),
}
for name, (g, call) in callee.items():
    open(name + ".lean", "w").write(f"""import AchatesExec

set_option linter.unusedVariables false

{g}
def f (p y : JInt) : JResult JInt := do
  let r ← {call}
  f p r
partial_fixpoint
""")
