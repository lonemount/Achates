# M4-T7b: reporting leaf classes and CHA assumptions

The scan has two questions under `closed_world`: what objects from outside the unit would leave an activation outside A, and whether class files inside the unit contradict the lifter's document. They cannot share the earlier list's meaning: an `--entry` filter selects methods, not analysed classes (promise v2, assumptions section 1; IR 2.6 rule 4).

## APIs inspected

`OwnChecker.check` returns `Checked`, containing the manifest and statement resolutions. `TypeClasses` and its kind and leaf queries are package-private; `Checked` does not expose a separate class-kind table. The report therefore takes accepted methods and the presence of `closed_world` from the actual checker, and collects the named leaf records from their IR activation. It never reproduces the value/owned/open fixed point or decides a verdict. The accepted manifest is the checker's certificate that the entry and all its callees use supported types. The leaf condition itself is independent of field kinds: kind `class`, superclass `Object`, no record naming it as `super`.

`Scan` in `frontend/own` seeds names from class-typed parameters, locals and results, the instance method/constructor owner, and allocations. It follows class-typed fields and calls, including unreachable statements and outline bodies. A class-typed null constant alone is deliberately not a seed. `ClosedWorldAnalysis` follows those specified IR facts for report details; only call nodes explicitly carrying `dispatch: cha` contribute CHA targets. It visits each method once, so recursion terminates.

`ClassPath` searches directories/jars in order with first-hit semantics and reads root entries of multi-release jars. It has no enumeration API. Scanner's unit inventory supplies every cross-check candidate, including classes whose methods were selected. ASM reads those candidates' superclass/interface edges and declared method flags. Read exceptions propagate to a whole-unit failure rather than becoming missing hierarchy edges. The independent class-file tests supply both a complete document and a deliberately incomplete document: the former rejects a non-leaf parameter, the latter is accepted by the checker but produces direct and indirect subclass findings.

## Integration point

At base `bc4f35c0`, `Lifter.liftDocument` still builds `new Ir.Document(methods)` and emits no class records; M4-T2a supplies the object/call lifter and activates the pipeline. M4-T7b is a consumer implementation ahead of that activation, as the milestone's pipeline order prescribes. Its tests use valid hand-written IR checked by `OwnChecker` and real compiled class files. No scan-side object lifting, trusted API change, fixture change or verdict replacement is introduced. End-to-end class-file leaf constraints become populated when M4-T2a supplies the records and calls.

## Format and failures

Schema `achates-scan/0.2` replaces `closed_world`'s old array with `{outside, cross_check}`. Outside constraints are attributed to accepted entries; cross-check pairs are class names for leaf extensions and method ids for overrides. The reader rejects `0.1`, unknown members, unsorted/duplicate lists and outside rows without an accepted entry. Regenerate older reports before passing them to coverage.

Before either an all-method or entry run, every selected unit's class file is parsed through `Lifter.methods`. A corrupt/unsupported file with the class-file magic remains in the unit inventory and stops the unit; unrelated junk without the magic retains the earlier discovery failure behavior. This closes the distinction requested by M4-T16b's finding on `docs/scan.md` section 2. Other pipeline failures retain the class-by-class retry against the same full search path.
