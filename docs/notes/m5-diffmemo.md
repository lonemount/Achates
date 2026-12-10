# M5-diffmemo: look up comparisons before generating inputs

Historical round 1 design and measurements. Its claim that object candidates
depend only on the recipe was rejected on F1/F2. The current design is in
`docs/notes/m5-diffmemo-r2.md`; `docs/testing.md` §2.2 describes the current key.

Builder, 2026-10-09; one-off task on `M5-diffmemo`, based on `07eef605`.
The input-generation blocker and the previous 162.087 s fully memoized run
are recorded in M5-t0warm's uncommitted `docs/notes/m5-t0warm.md` and
`docs/runs/M5.md`, read without changing that worktree.

## Dependency key

`Diff.runMethod` previously called the JVM worker for every object candidate,
made all input lines, hashed those lines and only then looked up the comparison.
It now reads/validates pins and hashes the complete deterministic input recipe
before asking for candidates or input lines. The miss path's candidate loop,
`DiffInputs.lines` call, comparison and storage conditions are unchanged.

The recipe contains the method descriptor and receiver/layout/ownership wire
shape, ordered canonical pins, scalar/element bounds, array length bounds,
nullable input indices, profile (all counts) and base seed. Bounds have a length
and a separate indexed entry for each range or absent bound; nullable indices
use `CacheKey.set`, whose encoding sorts and length-prefixes its members.
`Hashes.lines` keeps pin order and repetition. These are precisely the arguments
that `DiffInputs.lines` reads, apart from the object candidate values.

Object candidates depend on the profile's existing candidate count, candidate
seeds 0 through count minus one, the classpath contents (including constructors
and hooks), the wire shape, JVM identity and worker/builder/codec/scalar code.
The fixture-format section 9.1 already requires hooks deterministic in their
seed. This change relies on that requirement; it does not infer hook purity
from bytecode or add a way to reuse nondeterministic hooks. The worker flags
are part of the hashed JVM runner code. `HeapMonitor.codeHash` already reads
the complete worker, value and verification class modules; the result's tool
hash also explicitly includes `InputGenerator`'s module. `Hashes.code` hashes
entire code-source jars/directories, not just the named classes. Thus another
generator build cannot reuse a result whose recipe happens to be equal.

The other dependencies stay: classpath content, written parameter summary,
generated Lean package, whole runtime/Lake hash, comparison/monitor code,
Lean/JDK identities, profile, seed and call timeout. The model startup timeout
is now explicit too. A classpath is hashed once per `Diff` invocation, as before;
each new invocation reads its contents again. Keys use `diff-result/4`, so no
old line-based result is mistaken for a recipe-based one. A missing runtime/key
dependency still disables storage. Errors, timeouts, crashes and incomplete
early-stop failures are still not stored. The JVM outcome cache continues to
key on the actual canonical input lines.

## Checks

All 49 differential module tests pass. The object regression asserts the
miss's complete input list against the unchanged generator and 60 candidate
calls. On the second run it forbids any generation, JVM or model call. Changes
to profile, base seed, runtime, Lean, JDK, both timeouts, generated package,
scalar bounds, length bounds, nullability and ordered pins all miss; invalid
pins still error before generation. Restoring the recipe restores its hit.

The changed-method regression copies the builder-owned `ex.DiffBox` bytecode
to a scratch classpath, passes once, and reads that result with all calls
forbidden. Java 21 then compiles a changed `bump` at the same classpath: it adds
one to the original increment. A new differential run generates all 60
candidates again, calls both sides and finds mismatches against the unchanged
value-level model oracle. Restoring the original class bytes restores the hit.
No product or review fixture is edited.

Full smoke timings, counts and the foreground T0 and single gate tables are
in `docs/runs/M5.md`. Raw logs are ignored under `build/diffmemo/`.
