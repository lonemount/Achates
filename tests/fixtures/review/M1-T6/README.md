# Reviewer fixtures for M1-T6 (the Lean emitter, `Java.checkDivisor`, `Bridge.serve`)

`run.sh [<repo root>]` runs everything (about 20 s warm; the gate runs it). No file here carries the
`// achates-fixture` marker: the inputs are IR documents, not Java sources, and the driver is the
reviewer's own.

**The property.** For every valid document, each function the emitter writes, called on any
arguments of its descriptor, gives the outcome of the IR method (`docs/ir-spec.md` section 4: the
value, or `java.lang.ArithmeticException`), or the emitter refuses the document with an
`EmitException`. It never writes a model that builds and answers differently. The text holds none
of the four words of D7 and none of the four letters of decision M1-T6 item 5.

**How a case is checked** (`tools/Driver.java`). Each directory under `cases/` holds `doc.ir.json`
(read with `IrReader`, so it is valid), `expect` (`build`: must be emitted and agree; `refuse-ok`:
a refusal is fine too; `refuse`: must be refused), `calls.tsv` (`<id> TAB <args> TAB ok <value> |
throw`: the outcome the JVM gives, computed by hand and checked against a JDK program of the same
methods), and optionally `protocol` (one call used to drive the executable's edges). The driver
emits, checks the text (the four words; U+017F, U+0131, U+0130, U+212A; imports), writes the
package with the lakefile of `docs/naming.md`, runs `lake build` (no warning allowed), compares
`--list` with the lifted ids, runs each id's calls in one process and compares every output line.

| Case | What it holds | On the branch under review |
|---|---|---|
| `good` | 30 methods: the order of steps (a division in the divisor of a check, a dropped division, the same division twice, one check for several divisions across statements, `late`, a `long` divisor that is zero in its low 32 bits), shadowing (`x++ + x`, two assignments in a row, `x := x / x`), constants at the ends of both ranges (`MIN / -1`, `MIN % -1`, `MAX + 1`, a zero constant divisor, 2^32 as a `long` divisor), every operation with masked shift counts, booleans, eight parameters and `(IJZ)J`, a constant method, overloads with a refused sibling, names (`end`, `fun`, `this`, `Type`, `_`, `Java`, `JInt`, `Bool`, `JResult`, `Unit`, `Bridge`, `q1`, `r1`, `unsafe` next to `un_safe`, `sorry`, `axiom`, `implemented_by`, `_root_`, `_x`; classes `Bridge`, `Java`, `sorry`, `end.fun`, `p.Outer$In`, `p.Ünïcödé`), and the protocol edges | passes, 41 checks (round 2: the two methods on classes `registry` and `main` moved to `registry-reserved`) |
| `bridge-capture` | `p.A#add(II)I` and `p.p.A#add(II)I` | **wrong model**: the entry of `p.A#add` calls `p.p.A.add` |
| `java-capture` | `a.Java#idiv(II)I`, `a.Java#lrem(JJ)J`, and `z`, `zz` that divide | **wrong model**: `Java.idiv` inside `def a.Java.z` is the class's `idiv` |
| `hyg` | a method named `_hyg`, a parameter named `_hyg` | build fails (a Lean panic, `unreachable @ extractMainModule`; `Unknown identifier ✝`), not refused |
| `reserved` | class `n` with `f(I)I`, class `n.f` with `eq_1(I)I` | build fails (`n.f.eq_1 is a reserved name`), not refused |
| `fold` | refused methods whose ids hold U+017F and U+0131 | `Funs.lean` holds both letters in the refused-methods comment |
| `clash`, `clash2` | `unsafe` next to `un_safe`; `f(I)I`, `f(J)J` next to `f_I_I(I)I` | refused, as promised |

Round 2 (after the builder's changes, which every case above passes):

| Case | What it holds | On the branch under review |
|---|---|---|
| `names2` | a package `Java` with a class `Java` and a method `idiv` (`a - b`) next to a method that divides; a class `_root_`; a package `p._hyg` and a class `p._hyg`; a package `p._root_`; the overloads `n#f(I)I`, `n#f(J)J` next to a class `n.f` with a method `eq_1` (`n.f` is not a function, so it is not a prefix); eight parameters named `_hyg`, `_hyg_`, `_root_`, `_root__`, `_private`, `_inaccessible`, `_uniq`, `_at` with distinct weights | passes, 12 checks |
| `private` | a class `_private` and a package `_private`: Lean takes a name under `_private` for a private declaration (`#print` says `private def`) | builds and answers (4 checks); a refusal is allowed |
| `registry-reserved` | classes `registry` and `main` in the default package with a method `eq_1`, and with the plain methods `registry` and `main` that `good` held in round 1 | **not refused, does not build**: `failed to declare registry because registry.eq_1 has already been declared` |

**Why `registry-reserved`.** `registry` and `main` are the two functions the emitter writes under names of its own (`Main.lean`). Lean checks, when it declares a definition `f`, that `f.eq_1`, `f.eq_def`, `f.eq_unfold`, `f.induct` and `f.mutual_induct` do not exist yet (`Lean.ensureReservedNameAvailable`, from `Lean.Meta.Eqns` and `Lean.Elab.PreDefinition`). A class `registry` with a method `eq_1` puts `registry.eq_1` into `Funs.lean`, and `Main.lean` cannot declare `registry`. The rule "functions under functions" (round 2) refuses this shape for the document's own functions and leaves out these two, which the emitter also knows. The plain methods are in this case, and no longer in `good`, so that a cure that refuses every function under `registry` or `main` passes as well as one that refuses only Lean's suffixes.

**Why the two wrong models.** Lean elaborates `def p.A.f …` as `namespace p.A  def f …  end p.A`.
Inside, a global identifier is looked up in the open namespaces first, innermost to outermost, and
the root is consulted only when none of them has a match (`Lean.ResolveName.resolveUsingNamespace`).
So inside `def p.A.add.«#call»` the name `p.A.add` is `p.p.A.add` when that constant exists, and
inside `def a.Java.z` the name `Java.idiv` is `a.Java.idiv`. Both have the type the emitted text
expects (`JInt → JInt → JResult JInt` is exactly what a lifted `(II)I` method has), so the package
builds with no warning and the model computes another method. The pure operations (`Java.iadd`) and
`Java.checkDivisor` cannot be captured silently: a lifted method returns `JResult`, which is a type
error where a `JInt` or a `JResult Unit` is expected. The naming document's "Names that cannot
clash" covers the `#` binders only.

Round 3 (after the builder's rule that refuses every function whose first component is `registry` or `main`; all fifteen cases pass, none edited):

| Case | What it holds | On the branch under review |
|---|---|---|
| `own-names` | look-alikes of the two names the emitter writes itself: `Main#main`, `Registry#registry`, `registry2#eq_1`, `p.main#eq_1`, `p.registry#eq_def`, `mainx`, `MAIN`, `REGISTRY`, `Main#eq_1`, `Main#registry`, `Main#div` (a division); the module names `Funs`, `Types`, `Consts`, `Main`, the `lean_lib` `Gen`, the package `gen`, the required package `Achates` and the runtime's root `AchatesExec` as classes; three refused methods on classes `registry` and `main` (`registry#eq_1`, `main#eq_1`, `main#main`), for which no function is written | passes, 21 checks: emitted, builds with no warning, all 19 functions listed and answering |
| `main-alone` | plain methods `main#f(I)I` and `registry#g(I)I`, nothing reserved under either name | refused (allowed): the message names the id, the Lean name and `Main.lean` |
| `all-refused` | four refused methods and no lifted one (two on classes `registry` and `main`) | passes: `Funs` holds comments only, the registry is `[]`, the package builds, `--list` prints nothing |
| `punct` | every punctuation character the id grammar (`docs/ir-spec.md` 2.2) allows, inside guillemets: `--` (a comment opener) inside, first and last, `-`, `'`, a backquote, `,`, `:`, `|`, `{}`, `=`, `!?@%^~&*+=`, `$`, in method names and in class names; two of them divide; one refused method whose id and detail hold `--`, `/- -/`, `"` and `\` and reach a line comment | passes, 27 checks: emitted, builds with no warning, `--list` exact, every call as the JVM |

**Why these.** The round-3 rule compares the first written component with the bare words `registry` and `main`. `own-names` pins its boundary from the outside (names that must still be emitted, and refused methods under the two names, which write no function and must not refuse the document); `main-alone` pins the refusal and its message. `all-refused` is the empty registry, which no other case reaches. `punct` is Lean's quoting of every character the grammar lets through, which earlier rounds covered only for `$`: a `--` inside `«…»` is not a comment, and the id literal in `Main.lean` keeps it.


**M12-T5a (reviewer, 2026-10-31): sets before the gate, theorems in Tv.lean.** M12-T5a writes, after each `tv-covered: yes` record of
`Tv.lean`, the method's theorem (`docs/notes/m12-t1.md` section 7: `<lean>.tv : Sem.tv Ir.doc "<id>" <lean> [writes] [words] := by
achates_tv`). This set's import table stays `docs/naming.md` "The package" (the row Tv: `AchatesProof`, `Ir`, `Funs`; D7: "the separate Tv
product may import AchatesProof"); the message now names the table. On the branch at `b62cef529` eight cases fail because every Tv.lean with
a covered method imports `AchatesProof.Tv.Tactic`, a module the table does not list: finding F1 of M12-T5a (owner builder-trusted; the
repair, `lean/AchatesProof.lean` importing the tactic's module and the emitter writing the three imports, makes this set pass unchanged).

**M12-T4 (reviewer, 2026-10-30): sets before the gate, the seven-module package.** M12-T4 changed every generated package from five modules to seven (docs/naming.md "The package": `Ir` and `Tv` new; `Main` imports `Ir` and has the `--sem print` and `--sem run` arms of "The IR semantics"). `tools/Driver.java` judges each module's imports by naming.md's column (`IMPORTS`: Ir `AchatesExec.Sem`; Tv `AchatesProof`, `Ir`, `Funs`; Main `AchatesExec`, `Bridge`, `Ir`; Funs also `AchatesExec.Jdk.*`), where it had one flat list of the five; its lakefile's roots are naming.md's. Run alone on the branch: exit 0.
