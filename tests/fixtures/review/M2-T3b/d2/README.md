# For M2-S3 (D2): a package `partial_fixpoint` does not build

The eight random programs of `tools/RandJava.java` with seed 10, numbers 120 to 127 (`run.sh --deep`, one document of 16
methods). In fixpoint mode `lake build` of its `Funs` ran 391 s and Lean was killed (exit 137, memory); in fuel mode the same
document built in 8.6 s and every row of its 16 methods equals the JVM and the interpreter. The shape is the one
`docs/notes/emitter-m2.md` item 3 describes (constants `2147483647` and `-2147483648` in divisions and remainders inside
functions of a cycle); the failure is loud, never a wrong model. `tools/Emit.java` counts such a package as "the kernel gave
up" and judges it with fuel instead, so the deep tier stays a check of the model's meaning. These files carry no fixture marker.
