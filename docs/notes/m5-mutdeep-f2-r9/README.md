# M5-mutdeep-f2, after round 8: the builder's two questions (architect's probes)

Decision "M5-mutdeep-f2, the builder's two questions" (2026-10-11). Both probes ran once, in the foreground, on this
branch's install (the code of `b759dfc0`, `main`'s `dd54dd5c`), in seconds each. They write nothing to `ACHATES_CACHE`
and run no Gradle.

- **P23, `LayeredProbe.java`, record `p23.out`.** An overlay `java.nio.file` file system in a class outside every hashed
  module, under the install's own `MemoCache` and `CompileCache`, unchanged. A key kept below is read through `diff/` and
  `extract/` made by `resolve`, and another sub-store's key is a miss. Writes go above only, `put` and `getOrCompute` of a
  key kept below write and compute nothing, and below's listing is unchanged. Then the shape of MC4's `Sides` decorator
  (all seven methods, the default ones included) and the public `Harness.runOperation` and `runVectors`.
  `java --class-path 'frontend/cli/build/install/achates/lib/*' docs/notes/m5-mutdeep-f2-r9/LayeredProbe.java <new empty dir>`
- **P24, `KeyCode.java`, record `p24.out`.** Check K (a) and (c): two installs agree on every byte that a result key
  hashes as code. The jars are every jar but the CLI's, by entry name and bytes. In the CLI's jar, the class files are those
  of every class whose nest a key hashes, found by rule from the CLI's sources. It is run on the install against itself
  (exit 0) and against copies with one byte added: to verify's `MemoCache.class` (exit 1), to the CLI's `DiffCommand.class`
  (exit 0, no key hashes it) and to `GoldenIr.class` (exit 1). Then K (b), the path allowlist, on this branch: nothing.
  `java docs/notes/m5-mutdeep-f2-r9/KeyCode.java <A lib> <B lib> <B's checkout>`

The prototype in P23 is not the builder's code; it shows that the route exists. The builder writes the CLI's class, with
its tests (the decision, items 4 and 8).
