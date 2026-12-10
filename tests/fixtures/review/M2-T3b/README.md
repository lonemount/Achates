# Review fixtures: M2-T3b (the emitter's control flow)

**Property.** For every valid document, the Lean the emitter writes has the meaning of section 4 of `docs/ir-spec.md`: on
every input, the built program returns, throws or diverges exactly as the IR does (and so as the JVM does for the bytecode
the IR was lifted from). In particular a loop or outlined block hands back, at each of its exits, the current value of every
variable that the code it returns to reads; the caller goes on with the exit that was taken; a join point is run once on
each path to it with the values those paths assigned; no step is moved, merged, dropped or repeated (section 5); and in
fixpoint mode `partial_fixpoint` is on every function of a cycle and nowhere else, so the package passes the check of
M2-T3a with `F` equal to the number of `partial_fixpoint` lines.

**How it is checked.** `run.sh` (the gate runs it; `--deep` for everything at its full size: "In the gate and in the deep
tier" below). `tools/Emit.java`
reaches the trusted code only through `LeanEmitter.emit`; the documents come from javac + Relift2 (the M2-T1a review's
lifter and structurer, written from the spec), from hand-written JSON, from `tools/RandJava.java` (random structured
Java) and from Gen (the M2-T1d review's random bytecode); the oracles are the JVM and Spec2's interpreter of section 4.

| File | What it is |
|---|---|
| `Exits.java` | loops with several exits: breaks and continues across one, two and three loops, a block a loop is the last statement of, a loop only a return leaves, long and boolean parts of the tuple, a switch in the inner loop whose arms leave both loops |
| `Switches.java` | fall-through, keys at `MIN` and `MAX`, a computed selector with a division, a selector the arms assign, nested switches in a loop, a ladder with the default first |
| `Calls.java` | cycles through a loop and through a method, a callee of a cycle outside it, constants that throw or call, boolean callees, a parameter named `fuel`, a dropped call that throws |
| `Joins.java` | joins inside joins, a 36-level nest (outlined), a join that takes nothing, chains of diamonds, a join reached from an inner loop's exit |
| `Names.java`, `FuelPkg.java`, `Jp1Pkg.java`, `P.java` | variables and packages spelled like the emitter's names (`jp1`, `tag1`, `ret1`, `sel1`, `fuel`, `q1`, `r1`, `b1`, `join1`, `loop0`, `outline0`; packages `fuel`, `jp1`, `p` with a parameter `p`) |
| `Tags.java` | a loop with 20 exits through 18 nested labeled blocks, each read by different code |
| `Long.java` | 160 guarded returns in a row, in a loop and outside (the text nests far past the IR's 32 levels); `--deep` only, a 46 s build in each mode |
| `Overloads.java` | overloads with loops calling each other, boolean parameters in loops and switches (since M2-T2c `f(int, int)` raises `r` by at least 1 a round, so the three `f`s end on every input: before, `f(-2, 1)` looped for ever, which `Emit.java` skipped as `diverges` and the differential timed out on) |
| `ir/*.json` | hand-written documents (`tools/mkir.py` writes them): loops nothing leaves (an empty body, a body that only continues, an outline that ends in one), outlines inside loops inside outlines with `continue`/`break` of outer loops and returns, a block broken from an outline, tuples of longs and booleans, zero-parameter methods that loop or outline |
| `tools/Emit.java` | the driver: modes `java`, `ir`, `irpack` (several documents as one), `random`, `randjava`, `plant`, `plants` (several plants on one source in one JVM), `multi` (several commands in one JVM), `text`; `-Dinputs=N` caps the inputs of each method, `-Dsteps=N` the interpreter's step budget |
| `tools/RandJava.java` | the random structured Java generator |
| `tools/bounds.py` | rewrites a `bound: * in lo..hi` shorthand into per-method parts |

Only the `.java` files carry the fixture marker; everything else is the reviewer's own. The fixtures wait for M2-T2c and
M2-T3c (`STATUS.md`, "Waiting fixtures"); `run.sh` judges them now through Relift2.

**In the gate and in the deep tier** (M2-R1, 2026-10-02: a set has 60 CPU-seconds in the gate, decision "M2-S2"; a check moves,
none is dropped). One Lean build of the ten Java fixtures is about 10 CPU-seconds in each mode, so the gate runs each kind of
check on fewer inputs: the Java fixtures (all ten but `Long.java`) in fixpoint mode, D2's first mode, with the fixpoint check
of M2-T3a (`F` = 109); the five documents of `ir/` merged into one package (`Emit irpack`; the classes differ) in fuel mode;
3 RandJava and 4 Gen programs in fuel mode; 16 inputs for each method (`-Dinputs=16`; 60, 300, 60 and 40 by source otherwise),
100,000 steps of Spec2's interpreter before an input counts as diverging and is skipped on both sides (`-Dsteps`; 500,000
otherwise); and two planted errors in the text emitted for `ir/ContOuter.json` (a write lost before the back edge of loop 0 in
fixpoint mode, a live component of loop 1's exit replaced by a dummy in fuel mode), each a 2 s build. The documents of `ir/`,
the random programs and the plants run in one JVM (`Emit multi`). The driver keeps the JIT's defaults (its time goes to the
interpreter, which a C1-only JVM runs slower); the tools are compiled on a C1-only `javac`. `run.sh --deep` runs everything at
its full size: the Java fixtures in both modes, the documents of `ir/` one package each in both modes, `Long.java` in both modes,
160 RandJava and 48 Gen programs in both modes, the two plants above and the six plants in `Exits.java` (an exit tag swapped, a
live component replaced, a write lost, in each mode). Measured alone from the root in the agent container (a quota of two cores),
CPU as user + system seconds of the set's processes (the Gradle daemon's share under 1 s): before, 197.7 CPU s (217.6 s of wall
at host load 9); the gate part now, 52.3 CPU s (50.1 s at load 13, host CPU pressure 60 to 80 %), of which the fixtures' build,
fixpoint check and rows are about 22 and the five small builds of the rest about 17. The margin under the cap is the smallest of
the sets; the next cut is a plant or the Gen programs, not a fixture.

**Since M4-T4b's reviewer step (2026-10-06).** `tools/Emit.java` has the command `objects <mode> <tmp> <doc.ir.json> <Check.lean> <jvm
values> [<bridge lines>]`: a document of M4 emitted by the product (determinism and D7 checked as for the others), its library built with
no warning against `lean/` (no executable), and one check module that runs the given `#eval`s (the generated functions called directly)
and, for each bridge line, the method's entry `«#call»` (respondF and the formats of the structures, what `main` hands an input line to);
the output must be the JVM's lines. `-Dobjects.rejected=allowed` (review/M4-T4b's F2) skips a method the checker rejects. Check 5 (new)
merges review/M4-T4a's documents that have a Java source into one document (`tools/objpack.py`: the gate five, `--deep` ten; LeafKind
waits for M4-T16d), runs their `lean/<stem>.lean` against `java/<stem>/*/Check.java` and twelve bridge lines of `tools/m4/BridgeJvm.java`
(constructors, an object argument with its members out of order, written receivers whole in `post`, narrow fields, a `long` field as a
decimal string, a throw), whose expected lines it computes on the JVM: 17 lines of values and 12 bridge lines equal the JVM's (27 and 12
with `--deep`). Fixpoint mode only: fuel's signatures take `fuel`, which the check modules do not pass (the fuel package builds). The check
adds about 5.5 CPU s (the set 49 CPU s at load 26 to 29).

**Since M4-T2a's A15 (2026-10-08).** The fifth activation's affected deep tier read the gate part at 127.8 CPU s (factor 1.22, OVER
CAP); triage's alone reading, 291.6, built `lean/` and the four jars cold in a scratch copy. Measured once alone on the scratch
activation as the gate runs it (the jars and `lean/` built and the Gradle daemon warm, as the gate's `gradle build` and lake steps
leave them; `short_jvm`'s `JAVA_OPTS`, `ACHATES_NO_REBUILD=1`, `bash run.sh .`, user + sys from bash `times` as `cpu_record`
reads it): **75.2 CPU s**, 40.1 s wall, load 1.8, 324 throttled periods: over the cap. The same pieces one after another sum to
51 (the fixtures 18.1, the documents of `ir/` 6.5, RandJava 6.1, Gen 4.8, each plant 3.5 and 3.4, check 5 5.4, the rest 3.4):
the two driver JVMs at once (fixtures beside `Emit multi`) account half as much again in the container (two cores' quota,
throttled). The gate part now starts the fixtures' JVM and then `Emit multi`, one at a time, and two checks of decision "M2-plan2"
item 5's list move to `--deep`, which already ran both at full size: the Gen programs (48 in both modes there) and the fuel-mode
plant of `ir/ContOuter.json` (both of its plants there, with the six of `Exits.java`). The gate keeps the fixpoint-mode plant of
`ContOuter.json` (a write lost before loop 0's back edge, caught: some row differs), and section 4 counts the plants it ran as
well as the ones caught (one in the gate, two in `--deep`). Measured once again the same way: **39.0 CPU s**, 24.6 s wall, load
0.6 to 1.2, 99 throttled periods; every check ok. The cap is not raised; no check is dropped.


**M12-T5a (reviewer, 2026-10-31): sets before the gate, theorems in Tv.lean.** M12-T5a writes, after each `tv-covered: yes` record of
`Tv.lean`, the method's theorem (`docs/notes/m12-t1.md` section 7: `<lean>.tv : Sem.tv Ir.doc "<id>" <lean> [writes] [words] := by
achates_tv`). `tools/Emit.java`'s two D7 text checks are one helper, `d7`: every module holds none of `partial def`, `axiom`, `unsafe`,
`@[implemented_by]`, `sorry`; an executable module holds no theorem; `Tv.lean` holds, after each covered record, one theorem of section 7's
form whose id is the record's and whose name is repeated as the function, followed by `  achates_tv`, and as many theorems as covered records.
Alone on `b62cef529`: 0 failed, 20.7 s wall.

**M12-T4 (reviewer, 2026-10-30): sets before the gate, the seven-module package.** M12-T4 changed every generated package from five modules to seven (docs/naming.md "The package": `Ir` and `Tv` new; `Main` imports `Ir` and has the `--sem print` and `--sem run` arms of "The IR semantics"). `tools/Emit.java`: the executable package's lakefile has naming.md's roots, and the fixpoint check covers the six modules the target `main` builds (no executable imports `Tv`, so it is not built). The library build of the object documents (no Main) is as before. Run alone on the branch: exit 0.
