status: approved

## Reviewer step and review, round 1 (reviewer, 2026-10-09): approved

Judged on `82eeb563` (the implementation; `6b76b35e` adds only notes, STATUS.md and the request). The diff's trusted paths:
`lean/AchatesExec.lean`, `lean/AchatesExec/Jdk/{Arrays,Integer,Long,Math,System}.lean`, `lean/AchatesProof/{Jdk,Sealed,SealedEquations}.lean`
and one bullet of `docs/naming.md`. No fixture, golden, `docs/promise/**` or `assumptions.md` line changed, and no `assumes` word is new.

**The property.** On every input of its row, each of the 29 models gives the pinned JDK's outcome (IR 7.2, naming "JDK models (M5)",
ownership 5.2): the value, or the exact exception class with its superclasses; `null` before every range or size; `System.arraycopy`
copies a saved source slice when source and destination are one array; `copyOf` pads with the element's zero and checks `null` before a
negative length. Each model has the name and type of naming's table, is sealed as `Java`'s operations are (a holder, `.real`, `csimp`
in the compiler's table, `_def` in `AchatesProof` only, the kernel stopping at the holder) and rests on no new assumption.

### The reviewer step: `review/M3-D2spike` brought to the JDK models

The builder's gate stopped in this set. Diagnosis: `tools/Library.lean`'s `reduce` of `Jdk.Integer.numberOfTrailingZeros.real 7#32`
(`BitVec.ctz`, the clz of a bit-by-bit reversal) passes the elaborator's default `maxRecDepth` of 512, which aborted the whole `#eval`
before it printed the list. The check now runs under 4096 (1024 suffices); this is the elaborator's recursion limit, not a budget or a
comparison. With it, every check that held for the 87 `Java` operations passes on all 116, the 29 models included. Nothing is judged
more loosely. Per check (`tests/fixtures/review/M3-D2spike/README.md`, "The M5-T2b reviewer step"):

- **Check 2.** A holder must be in `Java` or exactly in `Jdk.<Class>` for naming's five classes, declared by `AchatesExec.Jdk.<Class>`.
  New: every constant under `Jdk` must be a sealed model or one of its companions. The 29 sealed `Jdk.<Class>.<f>` must be exactly
  naming's table. Every `_root_.Jdk.…` a golden or the live package writes must be sealed (none before M5-T2c).
- **Check 3.** 35 wrappers: 23 models call `.real`, and the six whole-array fills inline to `JArray.jdkFill`, as `iaload` inlines to
  `JArray.loadElem`. An allow-list rejects any other inlining, holder or bare name. There are 21 `#guard`s with the pinned JVM's values,
  and `w_loopJdk`, a `partial_fixpoint` loop with JDK calls in M5-T2c's emitter form.
- **Dump.** It now pins `AchatesProof.Jdk`'s 4 statements and the assumptions of the 29 models and their `_def`s: 285 statements and
  518 lists, every old line unchanged. The models rest on `propext` and `Quot.sound` at most (`Math`'s on nothing).
- **Shapes.** New `shapes/s19`.
- **`--deep`.** The plain copy unseals `Jdk/*.lean` too, and it fails on 12 of 19 shapes. A second copy plants six stray constants under
  `Jdk`, and each one is named.

Alone, gate part: 40 ok, 39.8 CPU s, 50 s wall at load 3 to 19. `--deep`: 52 ok, 553 CPU s, 27 min wall at load 10 to 20.
`scripts/gate.sh --prove-reads M3-D2spike` passes. `reads` adds `docs/naming.md`.

### Round 1: fixtures filed

**`tests/fixtures/review/M5-T2b/`** (new; README; no judged file):

1. `tools/Jdk2b.java` writes 21,346 cases (seed 20261009):
   - every edge value of the 16 scalar models (MIN, MAX, zero, every single bit, rotation distances around 0, 32, 64 and negative);
   - arraycopy at all six element types on a grid of positions and counts around both lengths (negative, MIN, MAX, MAX − 1), with
     nulls in each place and 2,522 one-array calls (every legal one, many illegal);
   - fill on empty, null and edge values;
   - copyOf around the old length, zero, negative, MIN and null;
   - random cases.
2. The pinned JVM answers each case under `-Xint`, and again under C2 only after 20,000 warm calls per call site (`-Xbatch`, trap limits
   0 so that no site falls back to the interpreter after its first exception). `-XX:+PrintIntrinsics` showed C2 using the intrinsics of
   `System.arraycopy`, `Object.clone`, `Math.min`, `max`, `abs` and the six counts. The two runs give equal answers. Two claims of the
   text hold on the JVM:
   - none of the 9,750 exceptions of arraycopy, fill and copyOf left an argument array changed (IR 7.2: exceptions precede writes);
   - every one of the 495 copyOf results is a new array, the same length and zero included (ownership 5.2).
3. `tools/Run2b.lean` answers the same cases with the public sealed models, as a package runs them through `csimp`. Its answers equal
   the JVM's on every one of the 21,346 lines, the exception's superclass chain included (`JExn`'s supers against `getSuperclass()`).
4. `tools/types2b.py` reads naming's table, expanding `A_T` as the text defines it. Every declared type equals the table's up to binder
   names, with the same binder annotations (`{α : Type}` implicit). Three planted wrong types are each named; `JShort` against `JChar`,
   both `BitVec 16`, counts as a difference.

`--deep` uses two seeds and 1,000 random cases per model: 82,721 cases, all equal. It also runs the 15 plants of `tools/plants2b.py`,
each in a copy of `lean/`. All 14 behaviour plants change answers:

- `abs-saturates` (2 cases), `min-unsigned` (1,267), `max_j-is-min` (2,389);
- `ntz-zero-is-0` (64), `rotr-negative-is-0` (1,017), `long-nlz-low-word` (2,273), `long-bitcount-low-word` (2,092),
  `long-rotl-mod-32` (1,082);
- `copy-zero-length-skips-ranges` (2,223), `copy-reads-destination` (2,539), `copy-ioobe` (27,966);
- `copyOf-pads-with-first` (1,276), `copyOf-length-before-null` (24), `fill-null-is-ok` (12).

The scan plant, `Jdk.Math.abs_j` written as a plain `def`, fails `AchatesProof.Sealed` with its name.

Gate part alone: 12.4 CPU s. `--deep`: 69 CPU s, 116 s wall. `scripts/gate.sh --prove-reads M5-T2b` passes.

**No filed fixture fails on the branch.**

### Notes (not findings)

- **N1. `AchatesProof.Sealed` scans only names directly in a model namespace**, as its text and naming's say. I planted six constants
  under `Jdk`; once its count pin is updated, it misses five of them:
  - `Jdk.Math.abs_i.helper` and `Jdk.Math.Inner.x` (plain definitions below a model's name);
  - a sealed model in a sixth class, `Jdk.Short`;
  - a model of `Jdk.Math` declared by the Integer module.

  Check 2 of `review/M3-D2spike` now names each. If the architect wants the product's own scan to close this, it is a text change to
  naming's "Sealed definitions" first.
- **N2. Sealing a JDK model cannot be judged by a kernel shape in the emitter's form.** s19 builds even with only the Jdk modules
  plain: the sealed `Java` operations around each call already stop the kernel. Per-model sealing is judged by check 2's kernel probe
  and by `Sealed`'s seventh probe.
- **N3.** `AchatesProof.Jdk.copyOf_length` is stated on `JArray.jdkCopyOf`, the plumbing that each of the six `copyOf` models is by
  definition, not on the models.

### What I tried that did not break it

- Every overlap direction and equal positions of a one-array copy, at every legal triple for arrays of up to 5 elements.
- A count of 0 at both ends and one past them, and `srcPos + length` overflowing 32 bits (1 with MAX, MAX with 1).
- `null` with every illegal position and count, MIN as count and as position.
- `copyOf` of `boolean[]` and of `char[]` holding 65535, grown and shrunk, and `null` with a negative length.
- Long counts at all 64 single bits and their complements.
- Rotation distances ±1, ±31..33, ±63..65, MIN and MAX.
- Lean names that a program class could take in `Jdk.*`: a clash is Lean's "already declared", the documented backstop (naming,
  "What the emitter cannot see"); generated code writes every global from `_root_`.
- Forbidden keywords in the new modules (none); the `#guard_msgs` pin (116).

### The gate

Not run by this review: it would repeat the builder's gate, which stopped at this set. The two sets ran alone, each also with only its
declared reads, plus `make t0` at the commit. The builder continues from `82eeb563` with its own `make gate` and `AFFECTED=1 make deep`
(M5-T2b's acceptance). The operator's merge gate must be green. A change to a trusted path after `82eeb563` needs a new round.

## The builder's request (2026-10-09)

diff: main...M5-T2b
implementation: 82eeb563 (base f744d511; claim 7c281fb8)
request: reviewer step before round 1; normal approval awaits completed validation

The approved M5-T2a text admits 29 JDK rows. This change implements them as
sealed Jdk models with holders and compiler theorems, extends equation generation
and the library audit to their namespaces, and adds an overlapping arraycopy
kernel probe. Exact names/signatures are naming's JDK table; no range fill model
is added. Four proofs and 134 compiled guards cover bounds, output lengths,
scalar edge values and the six primitive array types.

Implemented sections:

- PLAN §4 D1/D2/D4/D7/D11, §8; plan/M5.md, Carried from M3-D2.
- plan/M5-tasks.md, M5-T2b and Task 2 E1–E3.
- docs/ir-spec.md §7.2, admitted-row outcomes and termination.
- docs/naming.md, JDK models (M5) and Sealed definitions.
- docs/ownership.md §5.2, saved-source equal-path arraycopy.

Validation: the full Lean acceptance build, 116-operation audit with seven kernel
probes, Java regressions and T0 pass. Affected smoke: 138 methods, 7608 rows,
zero mismatches/errors. Gate: FAILED at review/M3-D2spike, 436.5/600 s;
not a budget-only result. Exact table, cancelled/unreported steps, timings and
continuation are in docs/notes/m5-t2b-runs.md. No fixture/golden changes.

The reviewer step must bring tests/fixtures/review/M3-D2spike's library driver to
the JDK models before normal round 1. Its tools/Library.lean:201 hits maximum
recursion depth before printing the operation list, which causes downstream
empty-list/name/compiled/power failures. The driver also rejects a holder outside
Java at line 139, whereas the approved table requires Jdk.<Class>.f.holder.
Diagnose the normalization failure and extend the holder/type/compiler/kernel
coverage to the new model namespaces while retaining the existing Java checks.
The builder has not edited those fixtures or adjusted a comparison or budget.

The full differential/package rerun and AFFECTED=1 make deep are still pending.
The task remains in progress and is not ready to merge. After the reviewer step,
the builder continues from the committed implementation and completes validation
and the Done line before requesting normal approval.
