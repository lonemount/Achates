# M6-T4e, the builder step: the value format's class and the input builder

2026-10-23, builder, lane S1 (cores 12–15). Base: `29f8492c1` (builder-trusted's text and code). The texts read:
`docs/ownership.md` 3.1 and "The boundary", `docs/naming.md` "Node boundaries" and its literal `Fmt.node` template,
`docs/value-format.md`, `docs/fixture-format.md` 9.1, the Lean reader `Bridge.readVal` for `Ty.node`
(`lean/AchatesExec/Bridge/Json.lean`, `.node` arms and `readNodeVariant`), and `docs/notes/m6-t4e-boundary.md`.

## What a node's value is

`null`, or one object with one member: the binary name of the final variant, whose value is that variant's object
(`{"p.A":{"x":7}}`). The Lean reader fixes the error ids; the Java reader has the same order: not an object →
`type-mismatch`; no member → `missing-member`; more than one → `unknown-member`; a name that is no variant of **that**
node → `unknown-member` (before the payload is looked at); a payload that is no object, `null` included →
`type-mismatch`; then the ordinary object reader. Written in `docs/value-format.md` section 15 (the version stays
`achates-value/0.1`: a reader without nodes finds an abstract class that is not codable and refuses the signature with
`unsupported-type`, as for objects at M4).

## Choices

- **The class is on `Datum.Obj`, not in a new `Datum` subtype.** `Datum` is sealed, and `ImmutableRoutesTest`
  (`frontend/jvmrun`, tagged `gate`) compiles the historical `jvmrun` sources of `baselines/cdf3e972.tar.gz` against the
  current `achates.value` classes. Its `WorkerMain.toJava` has an exhaustive `switch` over `Datum`; a fifth permitted
  subtype failed that compile ("the switch expression does not cover all possible input values", first try of this step).
  `Datum.Obj` is now `Obj(members, variant)`, `variant` the binary name or `null`; the one-argument constructor stays, so
  every caller and the baseline compile. Record equality gives the promise's row: two variants with equal fields, or two
  empty variants, are unequal data.
- **`ClassTable.Layout` gains `sealed` and `permitted`** (the three-argument constructor stays). A node is codable by the
  rules written in section 15; `variants(node)` is the depth-first order of `docs/naming.md`, the order the builder takes.
- **`RunShape.wire()`** writes a second optional block (version int 2: mark and permitted list of each layout) only for a
  world with a node. A world with none has the bytes it had (R11; `NodeValuesTest` pins them with an independent
  writer). The reader accepts the flag block and the node block in either presence.
- **The builder (`ObjectInputs`):** the node's own `static N gen(int)` hook first (rule 1), else the seed picks the
  variant, `seed mod n`, and the variant is built by its own hook or default rule; a node-typed field takes its variant from
  its field seed (so root seed plus declaration index); nullable fields alternate as before. An object is accepted only
  when it is of exactly one variant of the declared node (never the node, a subclass of a variant or a hidden class); the
  statics check is against the class that built the root (the node for a node hook, the variant otherwise).
- **`ObjectValues`** reads a node-typed object back as the tagged value of the class it has, and builds the class a tagged
  value names; a plain value against a node type, a tagged value against a non-node type and a class outside the node are
  `JvmRunException`s before any call.
- **`HarnessShapes`** passes each record's mark and permitted list; nothing else in `frontend/cli` changes.

## Needs from the trusted side

None found. The model side already writes and reads exactly this spelling (scratch run below, and `BridgeM6`). The m6
vectors are the Java codec's, as the m4 file was until the bridge read objects; the gate's `conformance --vectors` reads
only the M1 file. If the trusted builder wants the bridge to read them, the node entries of the class table
(`sealed`, `permitted`) are the only new member.

## Evidence

- Module tests: `NodeCodecTest` (14: each variant's class, equal fields unequal, null, every error id and their order,
  untagged variant boundary, codability, depth), `VectorTest` over `tests/values/achates-value-0.1-m6.ndjson` (57 lines,
  every variant, every error id of section 15), `NodeInputsTest` (8: each variant in turn, intermediate nodes, node
  fields, nullable field, node hook, exact-class errors, depth skip) and `NodeValuesTest` (10: class kept both ways, equal
  fields unequal, null, node field, refusals, seed-rebuilt hook, wire bytes). Counts of the whole run are in STATUS.
- `ImmutableRoutesTest` and the other `jvmrun` `gateTest` tests pass (4 + 4).
- A scratch fixture outside the tree (`/tmp/t4e-root`, `--root`; not committed, fixtures are not this role's): a sealed
  node with two variants of equal fields, an intermediate node, an owned variant, a holder with a node field. Through
  `bin/achates diff --profile smoke` on javac: `tag`, `fieldA`, `make` (node result), `nullable`, `holder` (node field),
  `w0` and `bump` (an owned variant, written) all pass with 0 mismatches; `same`/`pass` were refused by the checker
  (`AMBIGUOUS_PATH`), which is its verdict and not the format's.
- `bin/achates fixtures build --no-cache`: 2,125 built, 0 errors. `fixtures golden --no-cache`: 2,038 IR, 2,038
  manifests, 10,485 Lean modules, all equal: **no golden changes** (this step changes no lifter, checker or emitter code).
- The differential smoke on the goldens that hold a node (`tests/fixtures/review/M6-T4c` and `review/M4/KRejects.kt`),
  fresh cache: 20 methods in 8 units, 20 pass, 706 rows, 0 mismatches, 0 timeouts, 0 crashes (3.9 s).
