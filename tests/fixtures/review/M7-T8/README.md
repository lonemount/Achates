# Review set M7-T8: O7, a JDK class decided by the program's default boot layer

Reviewer set for M7-T8's O7 (`plan/M7-tasks.md`, M7-T8; `docs/reviews/M6-T2d-f1.md`, lines 529 to 534 and 706 to 708). Verdict and
rounds: `docs/reviews/M7-T8.md`.

## The property

No class outside the modules of the program's default boot layer is a JDK class to the lifter (`World.jdkClass`, the origin of
`World.known`, KS4's `LibraryExceptions.modeled`), under any module option the launcher admits (`--limit-modules`, `--add-modules`:
`RendererArguments` admits both for the render; `extract` refuses them at its verifier, L38.4), and every JDK class that the models
name still is one, read from the image. The judge is the JVM: a default JVM with a class-path copy of every name says which names a
module of its boot layer holds.

## Files

| File | What it is |
|---|---|
| `run.sh` | the gate's entry: checks 1 to 6 (see its header); about 20 s wall and 25 CPU s alone |
| `reads` | `cli`, `versions.toml`, `docs/jdk-model-closure.txt` |
| `tools/Probe8.java` | in package `achates.lift` (World is package-private): `names` (one class of every image module, controls, the JDK classes of `JdkModels` and `World.PREDEFINED`, a copy of each), `subject` (jdkClass, known's origin and bytes in a world of the copies, beside the rule O7 replaced), `modeled` (KS4 on a planted pinned-library jar), `shadow` (O7's plant and the absent plant for the CLI's render), `program` (an analysed program for `extract`) |
| `tools/Oracle8.java` | the JVM's verdict: the application loader of a default JVM asked for each name, with a copy of each on the class path |
| `tools/Witness8.java` | the JVM's run of the analysed program's two methods |
| `expected/modeled.txt` | KS4's answers on the planted jar: no subclass of an image class of the layer (java.se, the layer outside java.se, binding only) is modeled; subclasses of `sun/tools/jps/Jps` and `IntVector` copies are (G2, M6-T2d-f1 F1); a subclass of a `jdk/jshell` class that the image lacks is (O1 in the review: the render stops on it) |
| `expected/witness.txt` | `p.Main#e` throws `NoSuchMethodError` (the image's `JShellException` has no public `()V`), `p.Main#f` throws `p.F` |
| `expected/extract.txt` | `extract`'s verdicts: `e` refused (`p.E` is not modeled through the copy), `f` lifted with the copy of `Jps` analysed |

None of these files is judged as a fixture: no `// achates-fixture` marker.
