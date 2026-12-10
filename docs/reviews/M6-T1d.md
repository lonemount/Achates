status: approved

Diff range: `main...M6-T1d` (builder base `73f28f544`).

Lane-T gate on `c8f257ab6102e56ed74931b3639903c9bd135539` (2026-10-20):
all 134 check rows / 111 review sets passed, 22 rows memoized. One foreground
`make gate`, command exit 2 for CPU budget only: W836.3/1800 s,
C/f2725.4/2400 CPU s, f1.00, Q4/1. No set over cap or limit-ended step.
This counts under CLAUDE.md and the person's continuation brief; no rerun.
Full table and log: `docs/runs/M6.md`, section `M6-T1d — harness gate on lane T`,
and `docs/runs/M6-T1d-gate.log`. Main merged cleanly at `f39928787`;
rule 5's STATUS reading is its own commit `c8f257ab6`. Module acceptance
and the required root Gradle checks passed. The planned reviewer step remains
requested; operator finish next.

Implements `plan/M6-tasks.md`, M6-T1d's nullable, unsigned, written-null and R11
rows, from KN4 and KU4 on main. Governing sections: PLAN 9.2 and 10.3;
`docs/promise/assumptions.md` 2 (`nonnull`), 3 and 5;
`docs/promise/same-behavior.md` 2 (T? and unsigned), 3.1 item 2;
`docs/naming.md`'s KU4 boundary text; `docs/value-format.md` 5, 6, 12–14;
`docs/fixture-format.md` 9.1.

Please check the input domains against the assumptions: nullable roots versus
non-null array rows, nullable fields and hook validation, receiver/constructor
input positions, unsigned edge patterns in signed descriptor carriers, and null
entry references in written post-state. Check flags in worker/differential memo
identities and the complete content pins for methods with no flags. The existing
codec and comparator already implement none/some as null/value; no comparison
rule changed. `jvm-run` takes explicit input lines; its `--ir` uses the same
harness shape, while evidence's differential uses `DiffUnits` and `Diff`.

Implementation and module-test details, base input hashes and validation record:
`docs/notes/m6-t1d-harness.md`. No trusted source, fixture, golden or promise file
changed. No affected deep is required for this untrusted diff.

# M6-T1d — review, round 1 (reviewer, 2026-10-20): approved

**Branch** `M6-T1d` at `3014e32fa`: the request `23b7518d5` (`status: requested`, the implementation commit), main `325f3d9a2` merged at
`f39928787`, rule 5's reading `c8f257ab6`, the gate recorded at `3014e32fa`. **The lane-T gate is recorded green on `c8f257ab6`,**
the head's code (the two commits after it change STATUS.md, `docs/notes/`, `docs/runs/` and this file only): all 134 check rows and
111 review sets ok, exit 2 over the CPU budget alone (W836.3/1800 s, judged 2725.4/2400 CPU s, f1.00), no set over cap, no step ended by
the limit; it counts under CLAUDE.md's rule. Diff range `main...M6-T1d`; untrusted paths only (`frontend/{cli,diff,jvmrun,value,verify}`,
`docs/value-format.md`, `docs/fixture-format.md`, both in the builder's allowlist); no `docs/promise/**`, no golden, no product fixture,
no new `assumes` word, no budget or count. Lane T (cores 0, 2, 4, 6).

**The property** (`docs/promise/assumptions.md` 2, 3 and 5; `same-behavior.md` 2 and 3.1 item 2; `docs/value-format.md` 12 to 14;
`docs/fixture-format.md` 9.1; `plan/M6-tasks.md`, M6-T1d's four rows). Every input the harness builds satisfies the manifest's words as
the IR's flags except them: `null` is among a parameter's inputs exactly when the IR marks it `nullable`, at the root only (no null row,
never `this`, never an unmarked parameter, though Kotlin can deliver one there: R2-N2, R2-N9); a field is null only when its class
record marks it; an `unsigned` slot draws the boundary bit patterns as its signed carrier, changing no operation or comparison; a
written `nullable` parameter that was `null` at entry is `null` in `post` and equals the model's `none` by the `T?` row, a non-null post
a mismatch; the flags are in every memo identity; and every input of a method with no flag stays byte for byte (R11).

**Read against the texts.** The flag positions are input positions: `HarnessShapes.of` counts an instance receiver (which V-FLAG-1
never marks) and omits a constructor's allocated receiver, the same convention as `DiffUnits.shapes`'s `writes` and `MethodId`'s
parameters. `ArrayInputs` keeps the older option (root and rows nullable, for a parameter whose manifest lacks `nonnull(p)`; no caller
sets it, since the word is never absent) apart from the IR flag, which permits the root only and leaves the random draw's stream
untouched without it. `ObjectInputs` alternates a marked field by the parity of root seed plus declaration index and keeps every other
field's seed; `validate` still visits every field after a null, so a subclass later in the record is a fixture error, and a null row in
a marked array field leaves the input outside `nonnull`. `RunShape`'s wire gains a versioned extension only when a flag is set, so a
flag-free shape keeps its bytes and its memo keys, and the extension enters `Diff`'s key (`shape`), the worker's result key and the
worker's builder table. `DiffUnits.shapes` now gives a scalar-only unsigned method a shape, which `Diff` reads only for the flags. The
codec and `Verdict` already read and compare `null` by value, which is the `T?` row's `none`. The two text changes say what the code
does and contradict neither `assumptions.md` 2 and 5 nor `same-behavior.md` 2; `docs/value-format.md` 14 is a reading of the promise,
not a change to it.

**The set** `tests/fixtures/review/M6-T1d/` (`run.sh [--deep]`, about 18 CPU s, `--deep` about 36 more; no wall-clock limit, so not a
timed set). Its README describes the files. Against the branch: **6 of 6 steps ok (14 of 14 with `--deep`), 0 failed**: the flagged
kotlinc document valid and every method ACCEPTED; 154 flag-free recipes byte for byte as main `325f3d9a2`'s generator and builder (R11,
pinned from main's sources compiled against the install); 475 checks of the driver (the generator's domain with flags, the object
builder's marked fields and hooks, the shape's wire and identity, the positions, the real worker and `Diff` with a hand model); 21
`jvm-run --ir` outcomes as derived from the Kotlin source by hand (`touch(null)` → `-1, post [null]`; `fill(null, 5)` → `post [null]`;
`clear` leaving `v: null`; `ub(255 as -1, -1)` → 262; `ul("-1", -1)` → `"65534"`; `Cell(null, 4)` → `{n: 4, v: null}`); and with
`--deep` the emitted model equal to the JVM on those lines and on the harness's generated smoke lines of `fill`, `ub`, `ul` and
`Cell#<init>` (a null root and the unsigned bits among them), monitor quiet.

**Findings.** None. No fixture of the set fails against the branch.

**Tried, no finding** (the set's README, "Tried, no finding", has each): a null root at an unmarked reference beside a marked one, in
smoke and quick, with and without a pin, under `len` and element bounds; null rows inside a marked `[[I`, `[[[J`, `[[B[[S` root and
inside object candidates; the nine unsigned bit patterns for each width alone and beside arrays, inside a bound, and a flag on a `Z` or
`C` slot (refused); the builder's parity rule against the unflagged builder's values for the same seed, a self-referential class at the
depth bound, hooks with a null marked field, a null row, a subclass in a marked field, and a null unmarked field before a subclass;
120 random shapes through the wire, three one-flag shapes, a flag-free shape's old bytes, tampered wires (version, truncation, a
repeated position); the positions of static, instance and constructor methods and `DiffUnits`'s sharing; `touch`, `len`, `drop`,
`count` and the constructor through the worker with a null root and null marked fields, the `T?` comparison both ways, the memo under
the flagged and the plain shape, and a model that writes `some` for an entry null (fails exactly with the flag).

**Read, not a finding.** `jvm-run` adds the Kotlin standard library only for a recognised fixture build directory, so a kotlinc class
that calls `Intrinsics.checkNotNullParameter` on another class path reports `NoClassDefFoundError` as a thrown outcome (pre-existing;
the set passes the library). The worker materializes an object of a class with neither a no-argument constructor nor a hook as an error
(fixture-format 9.1, item 3, pre-existing). `mk(k) = IntArray(k)` at `k` near 2^31 is a resource failure on both sides (`crash`,
`out-of-memory`), outside the comparison, so `--deep` runs `mk` on its explicit lines only.
