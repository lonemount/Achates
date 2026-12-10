# How deep an expression Lean elaborates, and how deep committed IR is

Written by the architect on 2026-09-30 (branch `M1-decide-depth`) to choose N for decision "IR expression depth" in `docs/decisions.md`. Lean v4.34.1 (D0) in the agent image. The probe ran in a scratch copy of `lean/` under `/tmp`, not kept; the generator is below, so the numbers can be reproduced.

## What was run

A file that imports `AchatesExec` and defines one method in the shape the emitter writes (`docs/naming.md` "Generated code" on branch `M1-T6`): a `do` block whose only step is `.ok (e)`, where `e` is a chain of `d` nested applications. Timed with `lake env lean t.lean` (one process per file, about 0.28 s of it is start-up and the import).

```python
# probe: python3 gen.py <depth> left|right|neg default|<maxRecDepth>
import sys
d, shape, rec = int(sys.argv[1]), sys.argv[2], sys.argv[3]
e = "x"
for i in range(d):
    op = "iadd" if i % 2 == 0 else "ixor"
    r = "y" if i % 3 == 0 else f"{i % 1000}#32"
    if shape == "left":  e = f"Java.{op} ({e}) {r}" if i else f"Java.{op} x {r}"
    if shape == "right": e = f"Java.{op} {r} ({e})" if i else f"Java.{op} {r} x"
    if shape == "neg":   e = f"Java.ineg ({e})" if i else "Java.ineg x"
print("import AchatesExec")
if rec != "default": print(f"set_option maxRecDepth {rec}")
print(f"def f (x : JInt) (y : JInt) : JResult JInt := do\n  .ok ({e})")
```

## Results

| `maxRecDepth` | Shape | Depth | Result |
|---|---|---|---|
| default (512) | left | 16 to 248 | builds, 0.29 to 0.37 s |
| default | left | 252 | `failed to synthesize` (instance search hits the limit) |
| default | left | 254, 255, 256 | `maximum recursion depth has been reached` |
| default | right | 224 | builds |
| default | neg (`ineg` chain) | 224 / 256 | builds / `maximum recursion depth` |
| 16384 (the emitter's option) | left | 64, 128, 256, 512, 900 | builds: 0.29, 0.41, 0.44, 0.53, 0.73 s |
| 16384 | left | 1,500, 3,000, 5,000, 8,000 | builds: 0.86, 1.41, 1.99, 2.97 s |
| 16384 | left | 8,300 | `maximum recursion depth` |
| 65536 | left | 20,000, 32,000 | builds: 7.0, 11.4 s |

- The limit on a nested application is about `maxRecDepth / 2` levels. Time grows about linearly, so a pure expression is not what limits the emitter. Its limit is the number of steps in one `do` block (about 16,000 at `maxRecDepth 16384`, `docs/notes/emitter.md` on branch `M1-T6`) and nested `else` (about 65 levels at the default, D2).
- Proof tactics on such a term at default options: `simp only [f, Java.iadd, Java.ixor]` on `f x y = f x y`, and `simp [f]` on `∃ v, f x y = .ok v`, both close up to 160 levels, the largest tried, in 0.33 s. This is weak evidence: it shows that simp's traversal does not fail at these depths. It does not show what a real proof costs.

## Depth of the IR documents in the repository

This counted every JSON file that names `achates-ir/0.1` on `main` (79 files), `M1-T2` (80) and `M1-T6` (79). It took the depth of each statement's `value` or `divisor` (a `const` or `load` is 1, `unop`/`conv` 1 plus the operand, `binop` 1 plus the deeper operand). The deepest expression is 14, in `tests/fixtures/review/M1-T1a/expected/Consts.ir.json`, and that document nests 20 levels of JSON, which is the expression depth plus 6. Nothing in the tree is deeper than 64. The test programs that build deeper IR in memory are:
- `frontend/emit` `ScaleTest` (branch `M1-T6`, deep tier): an expression 900 deep, and a chain of 600 divisions;
- `frontend/lift` `DeepTest` (branch `M1-T2`): trees of up to 30,000 terms;
- `tests/fixtures/review/M1-T2/Deep.java`, 500 and 1,000 terms;
- `CopyBound.java`, 128 and 129 levels.
