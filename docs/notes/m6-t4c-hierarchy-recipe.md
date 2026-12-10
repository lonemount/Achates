# M6-T4c: main's m6 hierarchy recipe, repaired on this branch

2026-10-22, builder (lane L1, cores 8 and 10, nproc 2). Raw log of the set: `m6-t4c-hierarchy-recipe/review-m6-t6.log`.

## The defect

On this branch's lifter, `gen.G0000#sealedIf(I)I` and `sealedWhen(I)I` are `AMBIGUOUS_PATH` under kotlinc, javac and ECJ
(`m6-t4c-gate.md`, review/M6-T6 step 9). The recipe joins `Point`, `Pair` and `Empty` in one local, so the local has three
paths (ownership 4, "Join"), and then calls `value()` / `left()` / `right()` on a narrowed copy of it (ownership 4, "Uses": a
call's receiver with two or more paths). Ownership 3.1 keeps that rule for narrowed copies. `main` hides it behind
`UNSUPPORTED_INSN:instanceof`, which this branch removes.

## The shape asked for does not give a live test under kotlinc

The asked shape holds one allocation in each node local: `val a: Shape = Point(k)`, then `if (k > 0 && a is Point) return a.value`.
kotlinc 2.4.20 (K2, the install's compiler) folds the test, because it knows `a` is a `Point` from the initializer.
Measured with `javap -c` on `sealedIf` and `sealedWhen` of G0000 in that shape:

- no `instanceof` at all, so `instanceofCount >= 2` (M6GeneratorTest) fails under kotlinc;
- the call is `aload; checkcast Point; invokevirtual getValue` with no test before it. By the texts that cast is not a
  narrowing: ir-spec L36 keeps the entry across a cast that cannot throw, with the class the analysis gave it, so after
  `new Point` the local's class is `Point` and KS3.2's "P is C, or above C in the tree" applies, with no statement and nothing
  to prove (the reviewer measured it: `achates extract --closure` writes no `narrow` member and `achates check` gives
  `ACCEPTED`; `docs/reviews/M6-T4c/fold/`). The loss is the other one: the class file has no `instanceof` for that local, so
  kotlinc's output inspects the hierarchy by no test, and the task's KS5 forms are gone.

Forms tried on a small program (`Sh`, `Pt`, `Pr`, `Em`) to keep the local at one allocation and the test live, each compiled with
the install's kotlinc and read with `javap -c`:

| form | result |
|---|---|
| `val a: Sh = Pt(k)`, `a is Pt` | test folded, `checkcast Pt` kept |
| `val a: Sh = Pt(k) as Sh`; `val a = Pt(k) as Sh`; `var a: Sh = Pt(k); a = a` | folded |
| `val a: Any = Pt(k); val s = a as Sh` | folded (the type flows through the cast) |
| `val a: Sh = if (k > 0) Pt(k) else Pt(k)` | folded (and two allocations) |
| `Pt(k).run { this }`, `Pt(k).run<Pt, Sh> { this }`, `run<Sh> { Pt(k) }` | folded |
| `Pt(k).also<Sh> { x -> if (x is Pt) ... }`, `with(Pt(k) as Sh) { this is Pt }` | folded (the argument's type reaches the lambda) |
| `val a: Sh = Pt(k)`, `a is Pr` (the other variant) | kept, but the test is false on every execution |
| `var a: Sh = Pt(k); if (k < 0) a = Pr(k, k)`, then `a is Pt` | kept, but it is a join of two allocations again |

So a local that holds one allocation cannot carry a live test under kotlinc, and a live test needs a join of variants, which
ownership 4 forbids a call to go through. (javac and ECJ do not fold; the Java twin could use the asked shape alone.)

## The repair (`M6Programs`, `docs/generator.md` section 14, one test line)

The node stays a join of three allocations; the tests stay on it; no call goes through it or through a narrowed copy of it.
Per ownership 4 ("Join", "Uses", and the reviewer's reading that "the test is no use") the node local then has no use.

- Each arm returns a value of `k` that its variant fixes. The results are `sealedIf`: `k` (Point), `-k` (Pair), 0 (Empty);
  `sealedWhen`: `k` when `k >= 0` and `-k` for a Point, `k + k` (Pair), 0 (Empty), `-1` otherwise.
  Because a `Point` is built only for `k > 0`, a `Pair` only for `k < 0`, an `Empty` only for `k = 0`, the tests are live.
- The narrowings are kept, each after a test of the same variant: the Java twin's pattern bindings (`p`, `q`), and in the Kotlin
  program `val p: P = x` / `val q: Q = x` in the arm (kotlinc writes `aload; checkcast; astore`), each copy left unused. The copy
  of a multi-path binding is allowed (ownership 3.1: "copies the binding, unusable or not").
- Kept: F7's cast form on each arm of the node conditional (`nodes()` is unchanged), KS5's `instanceof` chain with the guarded
  first arm in `sealedWhen`, F8's `@JvmField` `BIAS`, the declared counts (`kotlin:sealed-if-is` 2, `kotlin:sealed-when-no-subject`
  1) and R11.
- `M6GeneratorTest` needs no change (its two substring checks `if (x is G0000Point)` and `when { x is G0000Point` still hold).

## Measured (this head, lane L1)

- `./gradlew -q :generator:test`: rc 0; 80 tests, 0 failures, 0 errors, 0 skipped (both `test` and `gateTest`).
- `bin/achates gen --seed 1 --count 50 --features m6 --lang both --strict`: 50 programs, 2907 methods, no zero bin.
- G0000 under javac, ECJ and kotlinc, then `achates extract --closure` of `gen.G0000#sealedIf(I)I` and
  `gen.G0000#sealedWhen(I)I`, then `achates check`: both entries and the three constructors `ACCEPTED`, no reason, under all
  three compilers. (Before this change, same steps on this head: both `REJECTED [AMBIGUOUS_PATH]`, as `m6-t4c-gate.md` records.)
- `bash tests/fixtures/review/M6-T6/run.sh .` alone, plain: **40 ok, 0 failed, exit 0**, W18.4 s. Step 9: kotlinc 30 m6 methods, 4
  refused, each only for a reason that an activation of section 14 removes (step 4b lists KU1's K rows for four unsigned
  methods), javac 29 and ECJ 29 methods, 0 refused; step 4b: every narrowing proved, no `invokedynamic`;
  step 5: javac's and ECJ's twin = kotlinc's on every input, no `ClassCastException`; step 6: R11 441 requests equal; step 10: the
  24 inherited entries keep their m5 verdicts.
